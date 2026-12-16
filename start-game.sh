#!/usr/bin/env sh
cd "$(dirname "$0")" || exit 1

echo "The game is available at http://127.0.0.1:3000/"
python3 -m http.server 3000 --bind 127.0.0.1 --directory dist
