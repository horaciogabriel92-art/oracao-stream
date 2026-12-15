#!/bin/sh
# Stream 24/7: descarga el loop una vez (con reintentos) y lo emite en bucle por RTMP.
set -e
i=1
while [ $i -le 5 ]; do
  echo "[stream] descargando video (intento $i)..."
  if wget -q -O /tmp/loop.mp4 "$VIDEO_SRC" && [ -s /tmp/loop.mp4 ]; then
    break
  fi
  i=$((i+1))
  sleep 10
done
echo "[stream] iniciando emision en bucle..."
exec ffmpeg -re -stream_loop -1 -i /tmp/loop.mp4 -c copy -f flv "$RTMP_URL"
