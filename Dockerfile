# (c) Copyright 2019-2022, JRCS Ltd ... see LICENSE for details
# Alternative license arrangements are possible, contact me for more information

FROM alpine:3.24
RUN apk update
RUN apk upgrade

RUN rm -fr /run /tmp
RUN ln -s /dev/shm /run
RUN ln -s /dev/shm /tmp

RUN apk add dnsdist
RUN apk add yq

COPY bin /usr/local/bin/
COPY inittab /etc/inittab

COPY build.txt /usr/local/etc/build.txt
CMD [ "/usr/local/bin/run_init" ]
