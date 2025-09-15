#!/usr/bin/env bash
set -e

echo "Waiting for PostgreSQL..."
until nc -z -v -w30 $POSTGRES_HOST $POSTGRES_PORT
do
  echo "Postgres is unavailable - sleeping"
  sleep 1
done

python manage.py migrate --noinput

echo "Starting Gunicorn..."
exec gunicorn mysite.wsgi:application \
  --bind 0.0.0.0:8000 \
  --workers ${GUNICORN_WORKERS:-3} \
  --timeout ${GUNICORN_TIMEOUT:-60}