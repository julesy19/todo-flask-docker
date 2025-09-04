#!/bin/sh
set -e

host="$1"
port="$2"
shift 2

echo "En attente de la DB ($host:$port)..."

until nc -z "$host" "$port"; do
  sleep 1
done

echo "DB prête ✅ — lancement de l'application Flask..."
exec "$@"
