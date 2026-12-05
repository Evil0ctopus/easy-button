# Easy Button

Isolated remote browsers you control from any device. Each service runs in its own Docker container on a host you own ([Neko](https://github.com/m1k1o/neko), Chrome, WebRTC). Your viewing device only receives video and audio and sends keyboard and mouse input, so nothing runs or is stored on it.

| Service | Port | Browser profile |
|---------|------|-----------------|
| Launcher page | 8080 | none |
| YouTube | 8081 | persistent volume `youtube-profile` |
| Netflix | 8082 | persistent volume `netflix-profile` |

## Run

Needs Docker with Compose on the host.

```
cp .env.example .env     # set HOST_IP, passwords, BIND
docker compose up -d
```

Open `http://<host>:8080/`, pick a service, and log in as `neko` with `USER_PASSWORD`. Sign in to YouTube or Netflix once; the profile persists across restarts.

## Remote access

Do not expose these ports to the open internet: the Neko login is the only protection, and each session is a full browser.

- **Tailscale (recommended):** set `HOST_IP` and `BIND` to the host's Tailscale IP and use the same address from your devices.
- **LAN only:** set both to the host's LAN IP.
- WebRTC media uses UDP ports 52000-52050 (YouTube) and 52100-52150 (Netflix). Tunnels that proxy only HTTP (for example Cloudflare Tunnel) carry the control page but not this media. Use Tailscale or a TURN server for those.

## Notes

- Netflix needs Widevine. The Chrome image provides software Widevine, which Netflix limits to lower resolutions than a hardware-DRM device.
- Streaming services' terms apply to your use. This project only runs a normal browser.
- Planned: a "Home PC" entry using Neko's Remmina (RDP/VNC) image.
- Not yet tested on a live host.
