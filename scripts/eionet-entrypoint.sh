#!/bin/bash
# eea.ldapadmin crashes at startup when LDAP_DISK_STORAGE is missing
set -e
[ -n "$LDAP_DISK_STORAGE" ] && mkdir -p "$LDAP_DISK_STORAGE"
exec /app/docker-entrypoint.sh "$@"
