# VBB-REST lokal

Diese App betreibt [vbb-rest](https://github.com/derhuerst/vbb-rest)
(Version **6.0.7**, Lizenz ISC) – dasselbe Programm, das hinter
`https://v6.vbb.transport.rest` läuft – direkt auf deinem Home Assistant.
Deine Abfahrtsanzeige ist dann nicht mehr vom öffentlichen Server abhängig.

## Datenfluss

- Die App fragt **ausschließlich** die VBB/BVG-Fahrplanauskunft (HAFAS) ab,
  so wie es die BVG/VBB-Apps tun. Andere Dritte bekommen keine Daten.
- vbb-rest nutzt dafür die inoffizielle HAFAS-Schnittstelle, die auch die
  BVG/VBB-Apps verwenden. Nutzung auf eigene Verantwortung, bitte nur in
  maßvollem Umfang (eine Abfrage pro Minute ist unkritisch).
- Die HTML-Dokumentationsseiten von vbb-rest werden absichtlich nicht
  mitgebaut, weil sie ein Zählskript (GoatCounter) einbinden würden.

## Optionen

| Option      | Bedeutung |
|-------------|-----------|
| `redis_url` | Optional. URL eines Redis-Servers (z. B. `redis://<REDIS_HOST>:6379`) als Cache. Leer lassen = kein Cache (für eine Anzeige völlig ausreichend). |
| `log_hafas` | Nur zur Fehlersuche: protokolliert HAFAS-Anfragen/-Antworten im Container. Normalerweise aus. |
| `locations_station_as_stop` | Standard an. Die Haltestellensuche (`/locations`) meldet VBB-Stationen mit `type: "stop"` statt `"station"`. Nötig für Integrationen, die nur `stop` übernehmen (z. B. vas3k/home-assistant-berlin-transport). Abfahrten sind davon nicht betroffen. |

**Port:** Im Container immer 3000. Den Port im Heimnetz änderst du unter
*Netzwerk* auf der Konfigurationsseite der App. Feld leeren = Port nicht
freigeben.

Gib diesen Port **nicht** im Router nach außen frei. Die API hat keine Anmeldung.

## Test

Nach dem Start im Browser (im Heimnetz):

```
http://<HA_HOST>:3000/stops/900093201/departures?duration=10&results=1&language=de
```

Erwartet: JSON mit `departures`. Bei ausfallenden Fahrten ist `"cancelled": true` gesetzt.
Weitere Endpunkte: `/locations?query=Hermsdorf`, `/health`.

## Hinweis zu HTTPS (Mixed Content)

Wird das Dashboard über `https://` geöffnet (z. B. per Fernzugriff), blockiert
der Browser Abrufe von `http://<HA_HOST>:3000`. Dann greift die Karte auf
ihre Rückfall-Sensoren zurück. Im Heimnetz mit `http://<HA_HOST>:8123`
klappt der direkte Abruf.
