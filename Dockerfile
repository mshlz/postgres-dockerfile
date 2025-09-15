FROM postgres:16.6 AS builder

RUN apt update && apt install -y postgresql-server-dev-16 postgresql-16-wal2json libtinfo5 build-essential pkg-config cmake git python3

ENV PLV8_TAG=v3.2.3

RUN git clone -b $PLV8_TAG --single-branch --depth 1 https://github.com/plv8/plv8.git && cd plv8 && make && make install

FROM postgres:16.6

ENV PG_MAJOR=16
ENV PLV8_VERSION=3.2.3

COPY --from=builder /usr/share/postgresql/${PG_MAJOR}/extension/ /usr/share/postgresql/${PG_MAJOR}/extension/
COPY --from=builder /usr/lib/postgresql/${PG_MAJOR}/lib/plv8-${PLV8_VERSION}.so /usr/lib/postgresql/${PG_MAJOR}/lib/plv8-${PLV8_VERSION}.so
COPY --from=builder /usr/lib/postgresql/${PG_MAJOR}/lib/wal2json.so /usr/lib/postgresql/${PG_MAJOR}/lib/wal2json.so