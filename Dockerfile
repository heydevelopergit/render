FROM alpine:latest

RUN apt update && apt install openssh-server -y
RUN useradd -D use && echo "use:use1111" | chpasswd

ENTRYPOINT ["/.init"]
