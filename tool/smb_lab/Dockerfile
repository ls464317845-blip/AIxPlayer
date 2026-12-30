ARG ALPINE=3.19
FROM alpine:${ALPINE}
RUN apk add --no-cache samba samba-common-tools tzdata
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 445
ENTRYPOINT ["/entrypoint.sh"]
