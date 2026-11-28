#!/bin/sh
# Re-apply local pi-web patches after an upgrade overwrites dist/client/index.html.
# Both apply scripts are idempotent (polyfill no-ops when the marker is
# present, theme replaces the injected block), so run them unconditionally:
# this picks up theme changes too, not just missing markers.
# restore.sh is the full version (also checks the language pack, config and
# restarts pi-web); this one only re-applies the two index.html patches.
set -e
python3 /root/pi-web-polyfill/apply.py
python3 /root/pi-web-theme/apply.py
