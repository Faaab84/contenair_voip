FROM scratch

ADD alpine-minirootfs-3.23.3-x86_64.tar.gz /

LABEL maintainer="fabien.balaramane@edf.fr"
LABEL description="conteneur voip pour projet alert EDF"

COPY apk-packages/ /tmp/apk-packages/

RUN apk add --no-network --no-cache --allow-untrusted \
        /tmp/apk-packages/*.apk && \
    rm -rf /tmp/apk-packages /var/cache/apk/*

COPY config/ari.conf.template /etc/asterisk/templates/
COPY config/http.conf.template /etc/asterisk/templates/
COPY config/pjsip.conf.template /etc/asterisk/templates/
COPY config/extensions.conf.template /etc/asterisk/templates/
COPY config/asterisk.conf.template /etc/asterisk/templates/
COPY config/logger.conf.template /etc/asterisk/templates/
COPY config/rtp.conf.template /etc/asterisk/templates/
COPY config/entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh && \
    chown asterisk:asterisk /entrypoint.sh && \
    chown -R asterisk:asterisk \
        /etc/asterisk \
        /var/lib/asterisk \
        /var/log/asterisk \
        /var/spool/asterisk && \
    find /etc/asterisk -type f -exec chmod 640 {} + && \
    find /etc/asterisk -type d -exec chmod 750 {} + && \
    chmod 750 /var/lib/asterisk /var/spool/asterisk /var/log/asterisk

USER asterisk

EXPOSE 5061/udp 20000-20100/udp 8088/tcp

ENTRYPOINT ["/entrypoint.sh"]
CMD ["asterisk", "-f", "-vv"]