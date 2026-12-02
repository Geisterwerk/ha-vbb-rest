// Kompatibilitaets-Patch fuer vbb-rest api.js (zur Build-Zeit angewendet).
// hafas-client kennzeichnet VBB-Hauptstationen in /locations als
// type "station". Manche Clients (z. B. vas3k/home-assistant-berlin-transport)
// uebernehmen nur type "stop". Ist LOCATIONS_STATION_AS_STOP=true gesetzt,
// werden in /locations-Antworten "station" zu "stop" umgeschrieben.
// Andere Endpunkte (z. B. Abfahrten) bleiben unveraendert.
import {readFileSync, writeFileSync} from 'node:fs'

const file = process.argv[2]
const anchor = 'const modifyRoutes = (routes) => ({'
const src = readFileSync(file, 'utf8')
if (!src.includes(anchor)) {
	console.error('patch-locations: Ankerstelle in api.js nicht gefunden')
	process.exit(1)
}
const patch = `if (process.env.LOCATIONS_STATION_AS_STOP === 'true') {
	const origLocations = hafas.locations
	// Object.create: erbt alle (auch nicht aufzaehlbaren) Eigenschaften wie profile
	const wrapped = Object.create(hafas)
	wrapped.locations = async (...args) => {
		const res = await origLocations(...args)
		return Array.isArray(res)
			? res.map(l => (l && l.type === 'station') ? {...l, type: 'stop'} : l)
			: res
	}
	hafas = wrapped
}

`
writeFileSync(file, src.replace(anchor, patch + anchor))
console.log('patch-locations: angewendet')
