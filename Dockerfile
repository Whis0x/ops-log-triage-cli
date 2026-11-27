FROM alpine:3.20
RUN apk add --no-cache bash grep coreutils
WORKDIR /app
COPY bin/triage.sh /usr/local/bin/triage
RUN chmod +x /usr/local/bin/triage
ENTRYPOINT ["triage"]
