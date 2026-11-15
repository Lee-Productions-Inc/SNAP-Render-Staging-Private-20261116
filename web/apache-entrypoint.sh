#!/bin/sh
set -eu

: "${STAGING_BASIC_AUTH_USER:?STAGING_BASIC_AUTH_USER is required}"
: "${STAGING_BASIC_AUTH_PASSWORD:?STAGING_BASIC_AUTH_PASSWORD is required}"

newline='
'
carriage_return=$(printf '\r')

case "$STAGING_BASIC_AUTH_USER" in
    *:*|*"$newline"*|*"$carriage_return"*)
        echo "STAGING_BASIC_AUTH_USER contains unsupported characters." >&2
        exit 1
        ;;
esac

case "$STAGING_BASIC_AUTH_PASSWORD" in
    *"$newline"*|*"$carriage_return"*)
        echo "STAGING_BASIC_AUTH_PASSWORD must not contain line breaks." >&2
        exit 1
        ;;
esac

password_length=$(printf '%s' "$STAGING_BASIC_AUTH_PASSWORD" | wc -c | tr -d '[:space:]')
if [ "$password_length" -lt 16 ] || [ "$password_length" -gt 72 ]; then
    echo "STAGING_BASIC_AUTH_PASSWORD must be between 16 and 72 bytes." >&2
    exit 1
fi

auth_file=/run/snap-auth/.htpasswd
umask 077
mkdir -p "$(dirname "$auth_file")"
printf '%s\n' "$STAGING_BASIC_AUTH_PASSWORD" |
    htpasswd -ciB "$auth_file" "$STAGING_BASIC_AUTH_USER"

chown root:www-data "$(dirname "$auth_file")" "$auth_file"
chmod 0750 "$(dirname "$auth_file")"
chmod 0640 "$auth_file"

unset STAGING_BASIC_AUTH_USER
unset STAGING_BASIC_AUTH_PASSWORD

exec apache2-foreground
