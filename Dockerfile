FROM alpine:3.20
RUN apk add --no-cache ffmpeg python3 py3-pip wget \
    && pip3 install --no-cache-dir --break-system-packages yt-dlp
COPY start.sh /start.sh
RUN chmod +x /start.sh
ENTRYPOINT ["/start.sh"]
