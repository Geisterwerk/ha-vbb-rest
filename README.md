# Home-Assistant-App-Repository: VBB-REST lokal

Enthält die App **VBB-REST lokal** (`vbb_rest`). Sie betreibt
[derhuerst/vbb-rest](https://github.com/derhuerst/vbb-rest) 6.0.7 auf Home Assistant OS
(aarch64, amd64).

## Installation

1. Home Assistant: **Einstellungen → Apps → App-Store**, oben rechts **⋮ → Repositories**.
2. URL dieses Repositorys eintragen: `https://github.com/Geisterwerk/ha-vbb-rest` → **Hinzufügen**.
3. App **VBB-REST lokal** öffnen → **Installieren**. Der Pi baut das Image dabei selbst, das dauert einige Minuten.
4. **Starten**, auf *Protokoll* prüfen, ob `istening on 3000` erscheint.
5. Test im Browser: `http://<HA_HOST>:3000/stops/900093201/departures?duration=10&results=1&language=de`

Details: [vbb_rest/DOCS.md](vbb_rest/DOCS.md)

## Lockfile neu erzeugen (bei Versionswechsel)

```sh
docker run --rm -v "$PWD/vbb_rest:/out" node:22-alpine sh -c '
  apk add -q curl git && mkdir /w && cd /w &&
  curl -fsSL https://codeload.github.com/derhuerst/vbb-rest/tar.gz/refs/tags/<VERSION> | tar -xz --strip-components=1 &&
  npm install --package-lock-only --ignore-scripts && cp package-lock.json /out/'
# danach: git+ssh://git@github.com/ in package-lock.json durch git+https://github.com/ ersetzen
```

## Lizenz

vbb-rest: ISC, © Jannis R und Mitwirkende. Die Fahrplandaten stammen von der VBB/BVG-Fahrplanauskunft.
