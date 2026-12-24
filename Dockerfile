FROM alpine:latest

RUN id && whoami

ENTRYPOINT ["id"]
