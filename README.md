# Easy Button

A remote Chrome you open from any device. Log in, and you're in a full browser with YouTube and Netflix tabs ready: search, watch, done. It runs in Docker on a host you own ([Neko](https://github.com/m1k1o/neko), WebRTC), so your viewing device only receives video and audio and sends keyboard and mouse input. Nothing runs or is stored on it.

## Run

On the host (needs Docker with Compose):

```
./start.sh
```

It asks for a password once, finds the host's address (Tailscale if present, otherwise LAN), and starts the browser. Then, from any device:

1. Open the address it prints (`http://<host>:8080`).
2. Log in as `neko` with your password.
3. Click the video to take control. Search YouTube or Netflix.

Sign in to YouTube and Netflix once; the profile is kept across restarts.

## Remote access

If the home machine is down, see [CLOUD.md](CLOUD.md) for a free Oracle Cloud backup.

Don't expose port 8080 or UDP 52000-52100 to the open internet: the login is the only protection and each session is a full browser. Use Tailscale (recommended) or stay on your LAN. HTTP-only tunnels such as Cloudflare Tunnel carry the page but not the WebRTC media.

## Notes

- Netflix needs Widevine. The Chrome image provides software Widevine, which Netflix limits to lower resolutions than hardware DRM.
- Streaming services' terms apply to your use. This project only runs a normal browser.
- Planned: a "Home PC" option using Neko's Remmina (RDP/VNC) image.
- Not yet tested on a live host.
