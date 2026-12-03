#!/bin/sh
set -eu

# Hostless injects PORT at runtime; ZeroClaw's CLI accepts an explicit port.
port="${PORT:-42617}"
case "$port" in
  ''|*[!0-9]*)
    echo "PORT must be a numeric TCP port, got: $port" >&2
    exit 64
    ;;
esac
if [ "$port" -lt 1 ] || [ "$port" -gt 65535 ]; then
  echo "PORT must be between 1 and 65535, got: $port" >&2
  exit 64
fi

exec /usr/local/bin/zeroclaw daemon --host 0.0.0.0 --port "$port"
