FROM alpine:3.20
RUN apk add --no-cache ffmpeg curl wget ca-certificates
COPY start.sh /start.sh
RUN chmod +x /start.sh
ENTRYPOINT ["/start.sh"]
