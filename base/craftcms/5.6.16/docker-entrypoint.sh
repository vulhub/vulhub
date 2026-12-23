#!/bin/sh
set -eu

ENV_FILE="/var/www/html/.env"

update_env_var() {
    key="$1"
    value="$2"
    tmp="$(mktemp)"
    KEY="$key" VALUE="$value" awk '
        BEGIN {
            FS = OFS = "="
            found = 0
        }
        $1 == ENVIRON["KEY"] {
            print ENVIRON["KEY"] "=" ENVIRON["VALUE"]
            found = 1
            next
        }
        {
            print
        }
        END {
            if (!found) {
                print ENVIRON["KEY"] "=" ENVIRON["VALUE"]
            }
        }
    ' "$ENV_FILE" > "$tmp"
    cat "$tmp" > "$ENV_FILE"
    rm -f "$tmp"
}

if [ ! -f "$ENV_FILE" ]; then
    touch "$ENV_FILE"
    chown www-data:www-data "$ENV_FILE"
fi

# CraftCMS loads .env with Dotenv::createUnsafeMutable(), so values in .env
# take precedence over process environment variables. Sync runtime CRAFT_DB_*
# environment variables into .env before starting Apache.
if [ "${CRAFT_DB_SERVER+x}" = "x" ]; then
    update_env_var CRAFT_DB_SERVER "$CRAFT_DB_SERVER"
fi
if [ "${CRAFT_DB_DATABASE+x}" = "x" ]; then
    update_env_var CRAFT_DB_DATABASE "$CRAFT_DB_DATABASE"
fi
if [ "${CRAFT_DB_USER+x}" = "x" ]; then
    update_env_var CRAFT_DB_USER "$CRAFT_DB_USER"
fi
if [ "${CRAFT_DB_PASSWORD+x}" = "x" ]; then
    update_env_var CRAFT_DB_PASSWORD "$CRAFT_DB_PASSWORD"
fi

exec docker-php-entrypoint "$@"
