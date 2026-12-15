#!/bin/sh
# Stream 24/7: descarga el loop desde YouTube (yt-dlp) y lo emite en bucle por RTMP.
set -e
echo "[stream] descargando video con yt-dlp..."
yt-dlp --no-playlist -f "bv*+ba/b" -o /tmp/loop.mp4 "$VIDEO_SRC"
echo "[stream] iniciando emision en bucle..."
exec ffmpeg -re -stream_loop -1 -i /tmp/loop.mp4 -c copy -f flv "$RTMP_URL"
