#!/bin/sh
set -e
/nakama/nakama migrate up --database.address "$DATABASE_URL"
exec /nakama/nakama \
  --name nakama1 \
  --database.address "$DATABASE_URL" \
  --logger.level INFO \
  --session.token_expiry_sec 7200 \
  --socket.server_key "defaultkey" \
  --console.port 7351
