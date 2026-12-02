# Offizielles Node-Image (Multi-Arch: arm64 + amd64). Das vom Supervisor
# uebergebene BUILD_FROM wird bewusst nicht genutzt, vbb-rest braucht nur Node.
FROM node:22-alpine

ARG VBB_REST_VERSION=6.0.7

WORKDIR /app

# Fest eingefrorene Abhaengigkeiten (in diesem Repo erzeugt, siehe DOCS.md).
COPY package-lock.json /tmp/package-lock.json
COPY patch-locations.mjs /tmp/patch-locations.mjs

# vbb-rest in fester Version (Git-Tag) holen und Abhaengigkeiten installieren.
# git wird nur waehrend des Builds gebraucht (vbb-hafas bezieht
# vbb-change-positions direkt von GitHub, auf einen Commit festgelegt).
# --omit=optional: localaddress-agent (nativ, netlink) wird nicht gebraucht.
RUN apk add --no-cache --virtual .fetch curl git \
 && curl -fsSL "https://codeload.github.com/derhuerst/vbb-rest/tar.gz/refs/tags/${VBB_REST_VERSION}" \
    | tar -xz --strip-components=1 -C /app \
 && mv /tmp/package-lock.json /app/package-lock.json \
 && node /tmp/patch-locations.mjs /app/api.js \
 && npm ci --omit=dev --omit=optional --ignore-scripts --no-audit --no-fund \
 && npm cache clean --force \
 && apk del .fetch

# Die Dokumentationsseiten (docs/*.html) werden absichtlich NICHT gebaut:
# sie wuerden ein Zaehlskript (GoatCounter) eines Drittanbieters einbinden.

COPY run.sh /run.sh
RUN chmod +x /run.sh

ENV PORT=3000 \
    HOSTNAME=localhost \
    NODE_ENV=production

EXPOSE 3000
CMD ["/run.sh"]
