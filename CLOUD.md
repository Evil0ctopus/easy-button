# Free cloud backup (Oracle Cloud Always Free)

Use this when the home machine is unreachable. It runs the same Easy Button on a free Oracle Cloud ARM VM.

## Limits to know first

- Netflix often blocks or lowers quality from datacenter IPs, and Chrome on ARM may only get low-quality Widevine. YouTube may ask for bot verification. Treat Netflix here as best effort.
- Oracle needs a free account in your name with a card for verification. Free-tier ARM capacity can be unavailable in some regions; try again later or pick another home region.
- Stay inside the Always Free limits (up to 4 OCPU / 24 GB RAM for Ampere A1) so you are never billed.

## Steps

1. Create an Oracle Cloud account, then create an **Ampere A1** instance (Ubuntu 24.04, 2 OCPU / 12 GB is plenty) with a public IP. Add your SSH key.
2. SSH in and install Docker:
   ```
   curl -fsSL https://get.docker.com | sh
   sudo usermod -aG docker $USER && newgrp docker
   ```
3. **Safest: use Tailscale, no public ports.** Install it on the VM and on your viewing device (free), then run `sudo tailscale up`. `./start.sh` picks up the Tailscale address automatically.
4. **Or use the public IP** (only with a long, unique password):
   - In the Oracle console, open the VM's subnet security list and allow ingress TCP 8080 and UDP 52000-52100.
   - On the VM, allow them in the firewall: `sudo iptables -I INPUT -p tcp --dport 8080 -j ACCEPT && sudo iptables -I INPUT -p udp --dport 52000:52100 -j ACCEPT`
   - Start with `./start.sh --public`.
5. Run it:
   ```
   git clone https://github.com/Evil0ctopus/easy-button && cd easy-button
   ./start.sh          # add --public for step 4
   ```
6. Open the printed address from any device and log in as `neko`.

Stop it when not in use with `docker compose down`; the profile volume keeps your logins.
