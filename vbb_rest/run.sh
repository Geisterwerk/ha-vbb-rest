#!/bin/sh
set -e

OPTIONS=/data/options.json

# Optionen ohne Zusatzwerkzeuge mit Node auslesen
opt() {
  [ -f "$OPTIONS" ] || { echo ""; return; }
  node -e 'const o=require(process.argv[1]); const v=o[process.argv[2]]; process.stdout.write(v===undefined||v===null?"":String(v))' "$OPTIONS" "$1"
}

REDIS_URL_OPT="$(opt redis_url)"
if [ -n "$REDIS_URL_OPT" ]; then
  export REDIS_URL="$REDIS_URL_OPT"
  echo "[vbb_rest] Redis-Cache aktiv."
else
  unset REDIS_URL
  echo "[vbb_rest] Kein Redis konfiguriert – Anfragen gehen direkt an die VBB-Fahrplanauskunft."
fi

if [ "$(opt log_hafas)" = "true" ]; then
  export HAFAS_REQ_RES_LOG_FILE=/tmp/hafas.log
  echo "[vbb_rest] HAFAS-Protokoll aktiv (/tmp/hafas.log, nur Fehlersuche)."
fi

if [ "$(opt locations_station_as_stop)" = "false" ]; then
  unset LOCATIONS_STATION_AS_STOP
else
  export LOCATIONS_STATION_AS_STOP=true
  echo "[vbb_rest] /locations: Stationen werden als type stop gemeldet (Kompatibilitaet)."
fi

export PORT=3000
echo "[vbb_rest] Starte vbb-rest $(node -p 'require("/app/package.json").version') auf Port ${PORT} ..."
cd /app
exec node index.js
