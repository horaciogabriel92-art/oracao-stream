FROM jrottenberg/ffmpeg:6.1-alpine
RUN apk add --no-cache wget
COPY start.sh /start.sh
RUN chmod +x /start.sh
ENTRYPOINT ["/start.sh"]
