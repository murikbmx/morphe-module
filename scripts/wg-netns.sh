#!/usr/bin/env bash
# WireGuard tunnel in its own network namespace, for the APKMirror requests of the build only
# (APKMirror answers 403 to GitHub runners). Everything else in the build keeps the normal network.
#
#   scripts/wg-netns.sh up <wg-quick config file> [namespace]   -> prints the namespace if APKMirror answers
#   scripts/wg-netns.sh down [namespace]
#
# The UDP socket of the tunnel stays in the main namespace (the interface is created there and then moved),
# so the namespace has no other way out than the tunnel. Needs root (sudo) and wireguard-tools.
# Exit code 1 means the tunnel is not usable: the build then goes on without APKMirror.
set -uo pipefail

NS_DEFAULT=apkm
TEST_URL="https://www.apkmirror.com/"

down() {
	local ns=$1
	sudo ip netns del "$ns" 2>/dev/null
	sudo rm -rf "/etc/netns/$ns"
	return 0
}

up() {
	local conf=$1 ns=$2 addr dns stripped code
	if [ ! -s "$conf" ]; then
		echo "wg: no config" >&2
		return 1
	fi
	addr=$(sed -n 's/^[[:space:]]*Address[[:space:]]*=[[:space:]]*//p' "$conf" | tr ',' '\n' | grep -m1 '\.' | tr -d ' ')
	if [ -z "$addr" ]; then
		echo "wg: no IPv4 Address in the config" >&2
		return 1
	fi
	dns=$(sed -n 's/^[[:space:]]*DNS[[:space:]]*=[[:space:]]*//p' "$conf" | tr ',' '\n' | grep -m1 '\.' | tr -d ' ')
	dns=${dns:-1.1.1.1}

	down "$ns"
	stripped=$(mktemp)
	chmod 600 "$stripped"
	# keep only what 'wg setconf' knows (no Address, DNS, MTU...)
	grep -viE '^[[:space:]]*(Address|DNS|MTU|Table|PreUp|PostUp|PreDown|PostDown|SaveConfig)[[:space:]]*=' "$conf" >"$stripped"

	# Ubuntu's AppArmor profile for wg lets it open neither files nor a pipe of another user
	# ('fopen: Permission denied'): root's own cat feeds it through root's own pipe
	if ! sudo ip netns add "$ns" ||
		! sudo ip link add wg-"$ns" type wireguard ||
		! sudo sh -c 'cat | wg setconf "$1" /dev/stdin' sh wg-"$ns" <"$stripped" ||
		! sudo ip link set wg-"$ns" netns "$ns"; then
		rm -f "$stripped"
		sudo ip link del wg-"$ns" 2>/dev/null
		down "$ns"
		echo "wg: could not set up the tunnel" >&2
		return 1
	fi
	rm -f "$stripped"
	sudo ip -n "$ns" link set lo up
	sudo ip -n "$ns" addr add "$addr" dev wg-"$ns"
	sudo ip -n "$ns" link set wg-"$ns" mtu 1420 up
	sudo ip -n "$ns" route add default dev wg-"$ns"
	sudo mkdir -p "/etc/netns/$ns"
	echo "nameserver $dns" | sudo tee "/etc/netns/$ns/resolv.conf" >/dev/null

	# the server answers within a few seconds if it is up; don't hold the build longer than that
	code=$(sudo ip netns exec "$ns" curl -s -o /dev/null -w '%{http_code}' --connect-timeout 15 -m 30 \
		-A "Mozilla/5.0 (X11; Linux x86_64; rv:108.0) Gecko/20100101 Firefox/108.0" "$TEST_URL")
	if [ "$code" != 200 ]; then
		echo "wg: APKMirror through the tunnel answered '${code:-nothing}', not using it" >&2
		down "$ns"
		return 1
	fi
	echo "$ns"
}

case "${1-}" in
up) up "${2-}" "${3:-$NS_DEFAULT}" ;;
down) down "${2:-$NS_DEFAULT}" ;;
*)
	echo "usage: $0 up <config> [namespace] | down [namespace]" >&2
	exit 2
	;;
esac
