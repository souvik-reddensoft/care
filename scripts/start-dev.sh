#!/usr/bin/env bash
printf "api" > /tmp/container-role

set -euo pipefail

# Ensure Django settings module is set
export DJANGO_SETTINGS_MODULE="${DJANGO_SETTINGS_MODULE:-config.settings.local}"

./scripts/wait_for_db.sh
./scripts/wait_for_redis.sh

echo "running collectstatic..."
python manage.py collectstatic --noinput

echo "compiling messages..."
python manage.py compilemessages -v 0

echo "starting server..."
if [[ "${ATTACH_DEBUGGER}" == "true" ]]; then
  echo "waiting for debugger..."
  python -m debugpy --wait-for-client --listen 0.0.0.0:9876 manage.py runserver_plus 0.0.0.0:9000 --print-sql
else
  python manage.py runserver_plus 0.0.0.0:9000 --print-sql
fi
