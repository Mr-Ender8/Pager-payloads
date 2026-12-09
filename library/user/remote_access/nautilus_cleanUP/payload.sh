#!/bin/bash

# Nautilus Cleanup - removes Nautilus files and runtime state for a clean reinstall.
# Run as root on the WiFi Pineapple Pager.

set -u

INIT_SCRIPT="/etc/init.d/nautilus"
NAUTILUS_DIRS="/root/payloads/user/remote_access/nautilus /mmc/root/payloads/user/remote_access/nautilus"

if [ "$(id -u)" -ne 0 ]; then
    echo "This script must be run as root." >&2
    exit 1
fi

stop_nautilus_processes() {
    if [ -x "$INIT_SCRIPT" ]; then
        echo "Stopping Nautilus service..."
        "$INIT_SCRIPT" stop >/dev/null 2>&1 || true
        "$INIT_SCRIPT" disable >/dev/null 2>&1 || true
    fi

    for pidfile in /tmp/nautilus_payload.pid /tmp/nautilus_proxy.pid /tmp/nautilus.pid; do
        if [ -f "$pidfile" ]; then
            pid=$(cat "$pidfile" 2>/dev/null || true)
            case "$pid" in
                ''|*[!0-9]*) ;;
                *) kill "$pid" >/dev/null 2>&1 || true ;;
            esac
        fi
    done
}

echo "Stopping Nautilus processes..."
stop_nautilus_processes

rm -f "$INIT_SCRIPT"
rm -f \
    /tmp/nautilus_payload.pid \
    /tmp/nautilus_proxy.pid \
    /tmp/nautilus.pid \
    /tmp/nautilus_response \
    /tmp/nautilus_output.log \
    /tmp/nautilus_cache.json \
    /tmp/nautilus_auth_session
rm -f /tmp/nautilus_wrapper_*.sh
rm -f /tmp/nautilus_fifo_* 

for dir in $NAUTILUS_DIRS; do
    if [ -d "$dir" ]; then
        echo "Removing $dir"
        rm -rf "$dir"
    fi
done

echo "Nautilus cleanup complete. A fresh Nautilus installation can now be copied to the Pager."
