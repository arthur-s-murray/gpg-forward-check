#!/bin/sh
set -eu
rc=0
while IFS=: read -r k v; do
  [ "$k" = "expires" ] || continue
  if [ "${v# }" -lt "$(date -u +%s)" ]; then
    printf 'expired key timestamp: %s\n' "${v# }" >&2
    rc=1
  fi
done < "$1"
exit "$rc"