FROM jrottenberg/ffmpeg:6.1-alpine
RUN apk add --no-cache python3 py3-pip \
    && pip3 install --no-cache-dir --break-system-packages yt-dlp
COPY start.sh /start.sh
RUN chmod +x /start.sh
ENTRYPOINT ["/start.sh"]
