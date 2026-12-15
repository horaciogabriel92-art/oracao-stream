#!/bin/sh
# Stream 24/7: descarga resumible + bucle infinito con reconexion automatica.
EXPECTED=198206640
i=1
while [ $i -le 8 ]; do
  echo "[stream] descargando (intento $i)..."
  curl -L --retry 5 --retry-all-errors -C - -o /tmp/loop.mp4 "$VIDEO_SRC" || true
  SIZE=$(stat -c %s /tmp/loop.mp4 2>/dev/null || echo 0)
  echo "[stream] descargado: $SIZE bytes"
  [ "$SIZE" = "$EXPECTED" ] && break
  i=$((i+1))
  sleep 10
done
echo "[stream] iniciando emision (con reconexion automatica)..."
while true; do
  ffmpeg -re -stream_loop -1 -i /tmp/loop.mp4 -c copy -f flv "$RTMP_URL" || true
  echo "[stream] conexion caida, reconectando en 5s..."
  sleep 5
done
