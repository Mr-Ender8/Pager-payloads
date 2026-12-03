# Tunnel Rat 
***(By: ThE_H@kEr8)***


Clean version of Tunnel Rat for the Hak5 WiFi Pineapple Pager.

Discord has been completely removed.

This payload joins a target WiFi network and creates a reverse SSH tunnel back to your VPS so you can remotely control the Pager from anywhere.

---

## What You Need

- Hak5 WiFi Pineapple Pager
- A VPS with a public IP address and root access
- Basic knowledge of using the terminal

---

## 1. Set Up Your VPS

### Step 1: Get a VPS

Use any VPS provider (DigitalOcean, Vultr, Linode, Contabo, Hetzner, [Oracle Cloud Free Tier](https://www.oracle.com/cloud/free/) [Recommended] , etc.).

After creating it you will receive:

- A public IP address
- A root password

### Step 2: Login to your VPS

```bash
ssh root@YOUR.VPS.IP
```

### Step 3: Configure SSH (Very Important)

```bash
nano /etc/ssh/sshd_config
```

Make sure these two lines exist (remove the `#` if needed):

```text
AllowTcpForwarding yes
PasswordAuthentication yes
```

Save (`Ctrl + O`, Enter) and exit (`Ctrl + X`), then run:

```bash
systemctl restart ssh
```

---

## 2. Prepare the Pager

```bash
opkg update
opkg install -d mmc sshpass
```

---

## 3. Configure the Payload

```bash
nano /root/payloads/user/remote_access/Tunnel_Rat/payload.sh
```

Paste the code from `payload.sh` and change these lines:

```bash
MAPSSID="PagerMgmt"
MAPPASS="YourPassword123"
VPSIP="123.45.67.89"
SSHPW="YourVPSRootPassword"
```

---

## 4. Run & Connect

1. Launch Tunnel Rat on the Pager.
2. Enter target WiFi name and password.
3. Wait for the tunnel to establish.

### From your computer:

```bash
ssh root@YOUR.VPS.IP
```

### Then inside the VPS:

```bash
ssh -p 2222 root@127.0.0.1
```
