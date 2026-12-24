FROM debian:latest

COPY .init /.init

RUN apt update && apt install curl openssh-server -y
RUN useradd -m -s /bin/sh use && echo "use:use1111" | chpasswd
RUN chmod +x /.init

ENTRYPOINT ["/.init"]
