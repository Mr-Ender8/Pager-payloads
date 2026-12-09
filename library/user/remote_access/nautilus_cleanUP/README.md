# Nautilus Clean-Up Payload

A payload that removes the Nautilus service, temporary runtime files, and Nautilus installation folders so Nautilus can be reinstalled cleanly.

## What It Removes

- `/etc/init.d/nautilus`
- `/root/payloads/user/remote_access/nautilus`
- `/mmc/root/payloads/user/remote_access/nautilus`
- Nautilus PID, proxy, cache, response, output, wrapper, FIFO, and auth-session files in `/tmp`

## What It Leaves Alone

- Other payloads
- Nautilus saved configuration, if stored outside the Nautilus folders
- Shared packages such as `uhttpd`, `ttyd`, and Python
- Other `/tmp` files

## Usage

1. Copy or sync this payload to the Pager.
2. Navigate to `Remote Access → Nautilus Clean-Up`.
3. Run the payload as root.
4. Reinstall Nautilus normally after the cleanup completes.

## Location

```text
library/user/remote_access/nautilus_cleanUP/payload.sh
```
