#!/bin/sh
set -e

echo "==> Generation de la configuration du serveur pbx"

envsubst < /etc/asterisk/templates/ari.conf.template   > /etc/asterisk/ari.conf
envsubst < /etc/asterisk/templates/pjsip.conf.template > /etc/asterisk/pjsip.conf
envsubst < /etc/asterisk/templates/asterisk.conf.template   > /etc/asterisk/asterisk.conf
envsubst < /etc/asterisk/templates/extensions.conf.template > /etc/asterisk/extensions.conf
envsubst < /etc/asterisk/templates/http.conf.template   > /etc/asterisk/http.conf
envsubst < /etc/asterisk/templates/logger.conf.template > /etc/asterisk/logger.conf
envsubst < /etc/asterisk/templates/rtp.conf.template   > /etc/asterisk/rtp.conf

echo "==> Configuration OK"
exec asterisk -f
