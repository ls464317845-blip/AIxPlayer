FROM alpine:3.19
RUN apk add --no-cache rpcbind unfs3
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 111 2048 2049
ENTRYPOINT ["/entrypoint.sh"]
