#!/bin/bash
set -euo pipefail
umask 077
export XDG_DATA_HOME=/data/sm-v2
export XDG_CONFIG_HOME=/data/sm-v2-config
mkdir -p "$XDG_DATA_HOME" "$XDG_CONFIG_HOME"
chmod 700 "$XDG_DATA_HOME" "$XDG_CONFIG_HOME"
TOKEN_DIR=$(mktemp -d /tmp/sm-v2-token.XXXXXX)
TOKEN_FILE="$TOKEN_DIR/token"
caddy_pid=""
tunnel_pid=""
cleanup() {
    trap - EXIT TERM INT
    if [[ -n "$tunnel_pid" ]]; then kill -TERM "$tunnel_pid" 2>/dev/null || true; fi
    if [[ -n "$caddy_pid" ]]; then kill -TERM "$caddy_pid" 2>/dev/null || true; fi
    wait 2>/dev/null || true
    rm -rf "$TOKEN_DIR"
}
trap cleanup EXIT
trap 'exit 0' TERM INT
if ! jq -erj '.tunnel_token | select(type == "string" and length > 0 and test("^[A-Za-z0-9_+/=-]+$"))' /data/options.json > "$TOKEN_FILE" 2>/dev/null; then
    echo "SisteMatich V2 LAB: test tunel aktivasyonu gerekli."
    exit 1
fi
chmod 600 "$TOKEN_FILE"
if ! SM_HOSTNAME=$(jq -er '.hostname | select(type == "string" and test("^sm-[a-z0-9][a-z0-9-]{0,58}[a-z0-9]\\.sistematich\\.com$"))' /data/options.json 2>/dev/null); then
    echo "SisteMatich V2 LAB: gecerli musteri alan adi gerekli."
    exit 1
fi
export SM_HOSTNAME
# Tunnel recovery is independent of the local HTTPS server. A WAN outage
# must not kill the local service or delete an existing certificate.
tunnel_loop() {
    local child=""
    trap 'if [[ -n "$child" ]]; then kill -TERM "$child" 2>/dev/null || true; wait "$child" 2>/dev/null || true; fi; exit 0' TERM INT
    while true; do
        /usr/local/bin/cloudflared tunnel --no-autoupdate run --token-file "$TOKEN_FILE" &
        child=$!
        wait "$child" || true
        child=""
        echo "SisteMatich V2 LAB: tunnel reconnect in 10 seconds."
        sleep 10 &
        child=$!
        wait "$child" || true
        child=""
    done
}
echo "===== SISTEMATICH CONNECTOR V2 LAB ====="
echo "HTTPS: $SM_HOSTNAME:8443"
caddy validate --config /etc/sm-connector/Caddyfile --adapter caddyfile
tunnel_loop &
tunnel_pid=$!
caddy run --config /etc/sm-connector/Caddyfile --adapter caddyfile &
caddy_pid=$!
wait "$caddy_pid"
