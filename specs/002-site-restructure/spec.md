# Feature Specification: Herstructurering — Playground Amsterdam

**Date**: 2026-11-30 | **Status**: In uitvoering | **Bouwt voort op**: `001-style-redesign`

## Probleem

De site beschrijft Playground nog als NFT/Web3-plek (KeyPass, DAO, PLG-token, Walenweeshuis). De aangescherpte visie: Playground is een omgeving om dingen waar te maken — *the art of making things happen* — op drie niveaus (Personal, Organizational, Collective), vanuit één werkwijze (Hoofd, Hart & Hara), met een commerciële onderneming en een community die elkaar versterken.

## Analyse bestaande site

| Onderdeel | Oordeel | Actie |
|---|---|---|
| Design system (001) | Goed | Hergebruiken: `intent-card`, `btn-*`, `section-label`, doodles, `hand` |
| Intent-keuze Explore/Create/Connect/Contribute | Goed | Behouden; Stimulus-controller; keuze leidt naar een passende route |
| E-mailveld onder intent-keuze | Doet niets, belooft wél "we'll send a link" | Verwijderen (geen backend) |
| Values Freedom…Meaning | Goed | Behouden op home, uitwerken op About |
| Community Voices (anonieme quotes) | Feitelijk fictieve testimonials | Verwijderen |
| Stories & Podcasts-kaarten | Placeholder, linken naar `/now` | Vervangen door echt verhaal (Walenweeshuis) |
| `/now`, `/explore` | Placeholder-kaarten, dode knoppen | Redirect → `/projects` (inhoud verplaatst) |
| `/get-involved` | Knoppen linken naar zichzelf | Redirect → `/community` |
| `/start-a-project` | "Start a projectro" | Redirect → `/what-we-do` |
| `/what-we-do` | Essay "Playing the future" (alleen EN) | Wordt de drie Playgrounds; essay → `/playing-the-future` |
| `/members`, `/governance`, `/token` | KeyPass/DAO/PLG: suggereert collectief eigendom | Route behouden, gemarkeerd als archief, uit navigatie |
| `/stories`, `/vision`, `/who-we-are`, `/communities`, `/events` | Echte inhoud | Behouden als verdiepingspagina's |
| Auth, walls, subdomeinen, `/maisonscript`, Luma-redirects | Functioneel | Ongewijzigd |
| SEO | Eén titel voor alle pagina's, geen description | Per-pagina title/description, Open Graph, hreflang |

## Nieuwe sitemap

| Menu | Route | Inhoud |
|---|---|---|
| Home | `/` | Intro, "What wants to come to life?", intent-keuze, filosofie (kort), drie Playgrounds, Hoofd·Hart·Hara, voorbeelden, community/membership, values |
| What we do | `/what-we-do` | Personal · Organizational · Collective (ankers `#personal` `#organizational` `#collective`), werken met Playground, partners |
| How we work | `/how-we-work` | The art of making things happen, Hoofd Hart & Hara (integraal), contact & afstemming, experimenteren → essay |
| The Community | `/community` | Wat, waarom membership, commitment, geven & krijgen, wederkerigheid/community fund, deelnemen; geschiedenis (KeyPass) |
| Projects & Stories | `/projects` | Uitgelicht verhaal, voorbeeldprojecten, netwerken, gatherings, essay |
| About | `/about` | Visie, initiatiefnemer & partners, principes/values; links naar `/vision`, `/who-we-are` |

## Bewuste keuzes

- **Geen nieuwe backend**: membership-vormen worden uit `pages.community.membership_forms` (YAML-lijst) gerenderd; leeg = "wordt samen vormgegeven". Contactadres via `config.x.contact_email`; zolang leeg verwijst contact naar de gatherings op Luma.
- **Geen verzonnen feiten**: geen prijzen, percentages, ledenaantallen, partners of quotes. Initiatiefnemer: Bart Bloemers (bio aangeleverd).
- **Commercieel vs. community**: de onderneming is van de initiatiefnemer; partners sluiten per project aan; waarde kán terugvloeien naar de community — als intentie, niet als toezegging.

## Open punten (aan te leveren)

1. ~~Naam + korte bio initiatiefnemer~~ — aangeleverd (Bart Bloemers, `pages.about.initiator_*`).
2. Contact-e-mailadres (`config.x.contact_email`).
3. Eerste membership-vormen zodra vastgesteld (`pages.community.membership_forms`).
4. NL-vertaling van het essay "Playing the future" (nu alleen EN).
