# ADR-0007: Design system: font en accentkleur

- **Status:** voorgesteld
- **Datum:** 2026-12-01 (font-opties herzien op 2026-12-01 na de vraag van de PO om een font dicht bij Univers, issue #25)
- **Betrokken:** UX designer (opsteller), PM, frontend, QA, product owner

## Context
**Base Web** (Uber) is de referentie voor grid, spacing, componentpatronen en toegankelijkheid. Het is geen dependency. Deze ADR beslist alleen over de twee dingen die we zelf invullen: het **font** en de **accentkleur**. De rest van het systeem staat in `docs/design/design-system.md` en `docs/design/tokens.json`.

**Eisen aan het font:**
- Open licentie en zelf te hosten. Geen externe CDN.
- Klein laadgewicht. ADR-0006: **hooguit 2 lettertypebestanden, samen ≤ 100 KB** (WOFF2), LCP < 2,5 s.
- **Tabular figures** (`tnum`), want cijfers en vergelijkingen staan centraal.
- Tekens voor **NL, DE, ES en PL**.
- **Wens van de PO:** zo dicht mogelijk bij **Univers** (Adrian Frutiger, neo-grotesk). Kenmerken:
  - horizontale, rechte afsnijdingen;
  - rationele, iets vierkante vormen;
  - grote x-hoogte;
  - een rustige, neutrale uitstraling;
  - meerdere gewichten, en liefst ook breedtes.
- Univers zelf is commercieel en valt daarom af.

**Eisen aan de accentkleur:**
- Contrast ≥ 4,5:1 als tekstkleur in licht én donker (WCAG 2.2 AA).
- Geen verwarring met de statuskleuren (groen, amber, rood).
- Rustig en data-gericht.

## Opties

### Font
Het volledige onderzoek, met gewichten, features en bron-URL's, staat in `docs/design/fonts/vergelijking.md`. De PO kan kiezen via de mock `docs/design/mockups/fonts.html`: elk font in hetzelfde blok, licht en donker naast elkaar.

**Hoe gemeten:**
- **Gewicht:** het werkelijke WOFF2-gewicht van de subsets latin en latin-ext, alleen de as `wght`, rechtop, uit `@fontsource-variable/*@5.3.0`.
- **`tnum`, Pools en Spaans:** gecontroleerd op de Fontsource-pagina, die is gegenereerd uit de Google Fonts-build.

| | Font | Licentie | Univers-gelijkenis | `tnum` | PL / ES | Variabel | latin + latin-ext |
|---|---|---|---|---|---|---|---|
| 1 | **Archivo** | OFL 1.1 | **Hoog.** Horizontaal afgesneden uiteinden, iets rechthoekige vormen, ruime x-hoogte. Familie met breedtes (62–125), net als Univers. Wordt door open-metric-fonts gebruikt als basis voor een Univers-vervanger. Wijkt af: steviger in vette gewichten (Amerikaanse gothic-wortels) | Ja | Ja / Ja | `wght` 100–900, `wdth` 62–125 | 65,9 KiB (past). Met breedte-as 172 KiB (past niet) |
| 2 | **Geist** | OFL 1.1 | **Middel tot hoog.** De ontwerpers noemen Univers als inspiratie. Zeer rustig, grote x-hoogte. Wijkt af: rondere, iets geometrische vormen, geen breedtes | Ja | Ja / Ja | `wght` 100–900 | **44,8 KiB** (lichtst) |
| 3 | **Instrument Sans** | OFL 1.1 | **Middel tot hoog.** Neo-grotesk, horizontale afsnijdingen, compact. Smalle breedtes (75–100) die binnen het budget passen. Wijkt af: details (R, Q) met meer eigen karakter, alleen 400–700 | Ja | Ja / Ja | `wght` 400–700, `wdth` 75–100 | 40,3 KiB. Met breedte-as 74,4 KiB (past) |
| 4 | **Schibsted Grotesk** | OFL 1.1 | **Middel.** Grotesk voor interfaces, grote x-hoogte, scherp afgesneden. Wijkt af: krantengrotesk van begin 20e eeuw, vette gewichten met meer karakter, geen breedtes | Ja | Ja / Ja | `wght` 400–900 | 66,1 KiB |
| 5 | **Mona Sans** | OFL 1.1 | **Middel.** De grootste familie, met gewicht 200–900 en breedte 75–125, zoals het systeem van Univers. Wijkt af: in Regular breder en technischer, meer persoonlijkheid. De breedte-as past niet in het budget | Ja | Ja / Ja | `wght` 200–900, `wdth` 75–125 | 54,0 KiB. Met breedte-as 127,9 KiB (past niet) |
| ref | **Inter** (eerdere aanbeveling) | OFL 1.1 | **Laag tot middel.** Neutraal en ronder, met weinig horizontale afsnijdingen. Wel zeer duidelijke cijfers | Ja | Ja / Ja | `wght` 100–900, `opsz` 14–32 | **130,2 KiB: boven budget**, tenzij frontend een eigen, kleinere latin-ext maakt |

**Onderzocht en afgevallen:**
- **Hanken Grotesk:** geen `tnum` in de Google Fonts-build.
- **Host Grotesk:** gebaseerd op Poppins (geometrisch), geen `tnum`.
- **Albert Sans:** geometrisch, geen `tnum` in de Google Fonts-build.
- **FreeUniversal:** een Univers-navolging, maar zonder Pools.
- **IBM Plex Sans** (eerdere optie): breder en verder van Univers.
- **Systeemfont** (eerdere optie): 0 KB, maar de cijferbreedte en de uitstraling verschillen per apparaat. Het blijft de fallback.

### Accentkleur
Contrast gemeten tegen `#FFFFFF` (licht) en `#121212` (donker).

| | Optie | Licht | Donker | Contrast licht / donker | Voordelen | Nadelen |
|---|---|---|---|---|---|---|
| A | **Kobaltblauw** | `#1E5BD6` | `#6EA1FF` | 6,0:1 / 7,3:1 | Blauw is de sterkste conventie voor "klikbaar". Botst met geen enkele statuskleur. Rustig | Weinig onderscheidend; dicht bij Base Web |
| B | Baanoranje | `#C2410C` | `#FF8A4C` | 5,2:1 / 8,0:1 | Onderscheidend en sportief (de kleur van de atletiekbaan) | Lijkt op waarschuwing of fout. Een oranje bereik leest als "let op" |
| C | Indigo | `#5B3FD6` | `#A596FF` | 6,7:1 / 7,5:1 | Onderscheidend, botst niet met statuskleuren | Paars betekent op het web "bezochte link": minder duidelijk klikbaar |

## Beslissing
**Advies van UX (ter keuze door de PO): Archivo en kobaltblauw (A).**

**Font: Archivo.**
- De PO vraagt een font dicht bij Univers. Archivo heeft de herkenbare kenmerken: horizontale afsnijdingen, rationele vormen, een ruime x-hoogte en een familie met breedtes.
- Het is de enige kandidaat waarvoor een externe bron de koppeling met Univers legt (open-metric-fonts).
- Het heeft `tnum`, ondersteunt Pools en Spaans, en past met 65,9 KiB in het budget.
- Wij gebruiken alleen 400, 500 en 600. Daarin valt het stevigere karakter van de vette gewichten weinig op.
- **Tweede keus: Geist.** Het rustigst en het lichtst (44,8 KiB), en Univers is expliciet als inspiratie genoemd. Kies Geist als rust en laadgewicht zwaarder wegen dan de gelijkenis met Univers.
- **Inter valt terug van aanbeveling naar referentie.** Het lijkt minder op Univers en haalt met de standaardsubsets het lettertypebudget niet (130 KiB).

**Accent: kobaltblauw (A).**
- Het accent heeft een functie: het markeert wat je kunt bedienen (links, focus, selectie) en toont waarden (de bereikbalk).
- Blauw doet dat zonder uitleg en is niet te verwarren met groen ("op voorraad") of een waarschuwing.
- Het karakter komt uit de typografie en de rust, niet uit kleur.

## Gevolgen
- **Frontend:**
  - Host het gekozen font zelf als variabel WOFF2, alleen de as `wght`, alleen rechtop. Gebruik 2 bestanden:
    - **latin**: altijd, met preload;
    - **latin-ext**: via `unicode-range`, alleen geladen als de pagina zulke tekens bevat, zoals Poolse citaten.
  - Maak de subsets zelf, bijvoorbeeld met `pyftsubset`. Voeg aan latin de tekens **≈ (U+2248)** en − (U+2212) toe, want de standaard Google-subset bevat ≈ niet. Behoud `tnum`, `lnum`, `case`, `kern`, `liga` en `calt`.
  - Gebruik `font-display: swap` met een fallback op basis van Arial, met maten aangepast aan het gekozen font.
  - Lever de tokens als CSS custom properties, met licht en donker via `prefers-color-scheme`.
  - Geen font- of CSS-CDN.
- **UX:**
  - Controleer na de keuze of het font ≈ bevat. Zo niet, dan wordt het label "ca. 295 g".
  - Werk in `tokens.json` alleen `font.family` bij, en in `design-system.md` de fontsectie.
- **QA:**
  - Meet het contrast in beide thema's (axe en Lighthouse).
  - Bewaak het lettertypebudget (≤ 2 bestanden, ≤ 100 KB) in Lighthouse CI.
  - Controleer dat Poolse tekens (ą ć ę ł ń ó ś ź ż), Spaanse tekens (¿ ñ) en ≈ in het gekozen font worden getoond en niet in het systeemfont.
- **Licentie:** het OFL-licentiebestand van het gekozen font komt naast de fontbestanden in de repo.
- **Uitgesloten:**
  - Google Fonts of een andere externe CDN op de site (alleen de mock `fonts.html` laadt van jsDelivr);
  - de breedte-as in de MVP (past niet in het budget, behalve bij Instrument Sans);
  - een tweede accentkleur;
  - kleur als enige drager van betekenis.
- **Kiest de PO een ander font of een andere accentkleur:** alleen `font.family` en `color.*.accent` in `tokens.json` veranderen. De rest van het systeem blijft gelijk.

## Bronnen (gecontroleerd op 1 december 2026)
- Overzicht en alle bron-URL's per font: `docs/design/fonts/vergelijking.md`
- Bestandsgroottes: `https://data.jsdelivr.com/v1/packages/npm/@fontsource-variable/<font>@5.3.0?structure=flat`
- Assen en subsets: `https://api.fontsource.org/v1/variable/<font>` en `https://api.fontsource.org/v1/fonts/<font>`
- Features en talen: `https://fontsource.org/fonts/<font>/about`
- Univers als inspiratie voor Geist: https://github.com/vercel/geist-font
- Archivo als basis voor een Univers-vervanger: https://github.com/open-metric-fonts/open-metric-fonts
