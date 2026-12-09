#!/usr/bin/env python3
"""Patch Nautilus auth to verify supported OpenWrt shadow hash formats.

Run on the Pager with Python 3. The original API script is backed up before
it is changed. No password or shadow hash is read by this helper.
"""

from pathlib import Path
import re
import shutil
import sys
from datetime import datetime

API = Path("/root/payloads/user/remote_access/nautilus/www/cgi-bin/api.sh")
AUTH_BLOCK = re.compile(
    r"(?ms)^    local shadow_entry=.*?^    if \[ \"\$test_hash\" = \"\$shadow_hash\" \]; then\n"
)
REPLACEMENT = '''    local shadow_entry=$(grep '^root:' /etc/shadow 2>/dev/null)
    local shadow_hash=$(printf '%s' "$shadow_entry" | cut -d: -f2)
    local hash_type=$(printf '%s' "$shadow_hash" | cut -d'$' -f2)
    local salt=""

    case "$hash_type" in
        1)
            salt=$(printf '%s' "$shadow_hash" | cut -d'$' -f3)
            ;;
        5|6)
            local salt_fields=$(printf '%s' "$shadow_hash" | cut -d'$' -f3-4)
            case "$salt_fields" in
                rounds=*) salt="$salt_fields" ;;
                *) salt=$(printf '%s' "$shadow_hash" | cut -d'$' -f3) ;;
            esac
            ;;
        *)
            hash_type=""
            ;;
    esac

    local test_hash=""
    if [ -n "$hash_type" ] && [ -n "$salt" ]; then
        test_hash=$(openssl passwd "-$hash_type" -salt "$salt" "$password" 2>/dev/null)
    fi

    if [ -n "$test_hash" ] && [ "$test_hash" = "$shadow_hash" ]; then
'''


def main() -> int:
    if not API.is_file():
        print(f"Nautilus API script not found: {API}", file=sys.stderr)
        return 1

    source = API.read_text(encoding="utf-8")
    updated, count = AUTH_BLOCK.subn(REPLACEMENT, source, count=1)
    if count != 1:
        print(
            "Expected the original Nautilus shadow-password check exactly once; "
            "no file was changed. Check whether this version already has the fix.",
            file=sys.stderr,
        )
        return 1

    backup = API.with_name(f"api.sh.bak.{datetime.now():%Y%m%d%H%M%S}")
    shutil.copy2(API, backup)
    temporary = API.with_suffix(".sh.tmp")
    temporary.write_text(updated, encoding="utf-8")
    temporary.chmod(API.stat().st_mode)
    temporary.replace(API)
    print(f"Authentication hash support updated. Backup saved as {backup}")
    print("Supported root shadow formats: $1$ (MD5), $5$ (SHA-256), and $6$ (SHA-512).")
    print("Restart Nautilus and reload its web page to test the login.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
