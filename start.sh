#!/bin/sh
# Stream 24/7 + cron de publicacion (cada 15 min) en el mismo contenedor.
EXPECTED=198206640

# scheduler: publica Meta cada 15 min, responde comentarios cada 30 min y programa YT cada 4h
if [ -n "$JOB_SECRET" ]; then
  (
    tick=0
    while true; do
      curl -s -X POST -H "Authorization: Bearer $JOB_SECRET" "https://ouvir.minhaoracaodamanha.com/api/jobs/publicar" || true
      if [ $((tick % 2)) -eq 0 ]; then
        curl -s -X POST -H "Authorization: Bearer $JOB_SECRET" "https://ouvir.minhaoracaodamanha.com/api/jobs/responder-comentarios" || true
      fi
      if [ $((tick % 16)) -eq 0 ]; then
        curl -s -X POST -H "Authorization: Bearer $JOB_SECRET" "https://ouvir.minhaoracaodamanha.com/api/jobs/youtube" || true
      fi
      tick=$((tick + 1))
      sleep 900
    done
  ) &
fi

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
