#!/bin/sh
# Stream 24/7: descarga el loop una vez y lo emite en bucle infinito por RTMP.
set -e
echo "[stream] descargando video..."
wget -q -O /tmp/loop.mp4 "$VIDEO_URL"
echo "[stream] iniciando emision en bucle..."
exec ffmpeg -re -stream_loop -1 -i /tmp/loop.mp4 -c copy -f flv "$RTMP_URL"
