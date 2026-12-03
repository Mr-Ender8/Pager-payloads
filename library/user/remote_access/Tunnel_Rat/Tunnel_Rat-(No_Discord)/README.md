# Tunnel Rat (No Discord Version)

Clean and fully documented version of the original Tunnel Rat payload for the Hak5 WiFi Pineapple Pager.

Discord has been completely removed.

---

## What This Payload Does

1. Asks you for a target WiFi network
2. Finds the network and captures a handshake if needed
3. Connects the Pager to that network
4. Creates a **reverse SSH tunnel** back to your VPS
5. Lets you remotely access the Pager from anywhere in the world

---

## Requirements

- Hak5 WiFi Pineapple Pager
- A VPS with a public IP address and root access
- `sshpass` installed on the Pager

---

## How to Create This Repository on GitHub

1. Go to [https://github.com/new](https://github.com/new)
2. Repository name example: `tunnel-rat-pager`
3. Set it to **Private** (recommended)
4. Click **Create repository**
5. Click **creating a new file**
6. Create two files:
   - `payload.sh` (paste the payload code)
   - `README.md` (paste this README)

---

## Setup Instructions

### 1. Prepare Your VPS

SSH into your VPS and run:

```bash
nano /etc/ssh/sshd_config
