FROM alpine:3.25.0

ENV PGB_VER="1.26.2"

RUN addgroup psql && \
    adduser -H -D -u 1000 -S -G psql psql

RUN apk add -U --virtual deps \
        gcc g++ make libevent-dev \
        openssl-dev c-ares-dev pandoc-cli python3 && \
    apk add libevent c-ares libssl3 && \
    cd ~ && \
    wget https://pgbouncer.github.io/downloads/files/$PGB_VER/pgbouncer-$PGB_VER.tar.gz && \
    tar xf pgbouncer-$PGB_VER.tar.gz && \
    cd ~/pgbouncer-$PGB_VER/ && \
    ./configure --prefix=/opt/pgbouncer && \
    make -j$(nproc) && \
    make install && \
    rm -rf ~/* && \
    apk del --purge deps && \
    mkdir /opt/pgbouncer/etc/

CMD /opt/pgbouncer/bin/pgbouncer --user=psql /opt/pgbouncer/etc/pgbouncer.ini
