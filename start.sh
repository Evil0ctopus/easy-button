#!/usr/bin/env bash
# One-step setup: asks for a password once, finds this host's address, starts the browser.
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -f .env ]; then
  if command -v tailscale >/dev/null 2>&1 && tailscale ip -4 >/dev/null 2>&1; then
    host_ip="$(tailscale ip -4 | head -n1)"
  elif [ "${1:-}" = "--public" ]; then
    # Cloud VM without Tailscale: use the public address. Pick a long password.
    host_ip="$(curl -fsS https://api.ipify.org)"
  else
    host_ip="$(hostname -I | awk '{print $1}')"
  fi
  read -rsp "Choose a password for Easy Button: " password
  echo
  printf 'HOST_IP=%s\nPASSWORD=%s\n' "$host_ip" "$password" > .env
  chmod 600 .env
fi

docker compose up -d
host_ip="$(grep '^HOST_IP=' .env | cut -d= -f2)"
echo
echo "Open http://${host_ip}:8080 and log in as 'neko' (or 'admin') with your password."
echo "Click the video once to take control, then search YouTube or Netflix."
