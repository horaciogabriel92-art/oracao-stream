#!/bin/sh
# Stream 24/7: descarga resumible con wget (presente en la imagen) + reconexion.
EXPECTED=198206640
i=1
while [ $i -le 10 ]; do
  echo "[stream] wget intento $i..."
  wget -c -O /tmp/loop.mp4 "$VIDEO_SRC"
  RC=$?
  SIZE=$(stat -c %s /tmp/loop.mp4 2>/dev/null || echo 0)
  echo "[stream] wget rc=$RC size=$SIZE"
  [ "$SIZE" = "$EXPECTED" ] && break
  i=$((i+1))
  sleep 8
done
echo "[stream] iniciando emision con reconexion..."
while true; do
  ffmpeg -re -stream_loop -1 -i /tmp/loop.mp4 -c copy -f flv "$RTMP_URL" || true
  echo "[stream] reconectando en 5s..."
  sleep 5
done
