FROM alpine:3.25 AS builder

LABEL maintainer="Cycloctane <Cycloctane@octane.top>"

WORKDIR /root/

RUN apk add --no-cache build-base linux-headers openssl-dev zlib-dev

ADD https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/portable/openssh-10.6p1.tar.gz /root/

RUN tar xzf openssh-10.6p1.tar.gz && \
    cd openssh-10.6p1 && \
    ./configure --prefix=/usr --sysconfdir=/etc/ssh --libexecdir=/usr/lib/ssh --with-pid-dir=/run --with-privsep-path=/var/empty --without-pam && \
    make && \
    make DESTDIR=./build install-nokeys

FROM alpine:3.25

LABEL maintainer="Cycloctane <Cycloctane@octane.top>"

COPY --from=builder /root/openssh-10.6p1/build/ /

RUN ssh-keygen -A

RUN sed -i 's/^#*PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/^#*PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config

RUN adduser -D vulhub && echo "vulhub:vulhub" | chpasswd

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
