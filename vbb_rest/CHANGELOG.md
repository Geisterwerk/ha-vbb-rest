# Änderungen

## 6.0.7-2
- Neue Option `locations_station_as_stop` (Standard an): `/locations` meldet Stationen als `type: "stop"`, damit z. B. vas3k/home-assistant-berlin-transport die Haltestellensuche nutzen kann (die Integration verwirft `station`).

## 6.0.7-1
- Erste Version: vbb-rest 6.0.7 auf node:22-alpine, Abhängigkeiten per package-lock.json eingefroren.
- Optionen: `redis_url` (optional), `log_hafas`.
- Ohne Dokumentationsseiten (kein GoatCounter-Zählskript).
