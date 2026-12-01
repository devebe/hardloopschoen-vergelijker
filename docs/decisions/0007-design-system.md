# ADR-0007: Design system: font en accentkleur

- **Status:** geaccepteerd (akkoord product owner, 1 december 2026: font D21, accentkleur D23)
- **Datum:** 2026-12-01 (font-opties herzien op 2026-12-01 na de vraag van de PO om een font dicht bij Univers, issue #25; fontkeuze verwerkt op 2026-12-01)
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
| A | **Kobaltblauw** | `#1E5BD6` → **`#255DCF`** (70% verzadiging, D23) | `#6EA1FF` → **`#84A7E9`** | 5,9:1 / 7,7:1 | Blauw is de sterkste conventie voor "klikbaar". Botst met geen enkele statuskleur. Rustig | Weinig onderscheidend; dicht bij Base Web |
| B | Baanoranje | `#C2410C` | `#FF8A4C` | 5,2:1 / 8,0:1 | Onderscheidend en sportief (de kleur van de atletiekbaan) | Lijkt op waarschuwing of fout. Een oranje bereik leest als "let op" |
| C | Indigo | `#5B3FD6` | `#A596FF` | 6,7:1 / 7,5:1 | Onderscheidend, botst niet met statuskleuren | Paars betekent op het web "bezochte link": minder duidelijk klikbaar |

## Beslissing

**Font: Schibsted Grotesk** (keuze van de PO, 1 december 2026, D21). UX had Archivo geadviseerd; de PO koos uit de vijf alternatieven voor Schibsted Grotesk.
- **Licentie:** OFL 1.1, zelf te hosten.
- **Cijfers:** tabular figures (`tnum`) aanwezig, grote x-hoogte.
- **Tekens:** NL, DE, ES en PL (latin + latin-ext). Het font bevat ook **≈ (U+2248)**, **↗ (U+2197)** en − (U+2212), gecontroleerd in de bron (`sources/SchibstedGrotesk.glyphs` in de repo van Schibsted). Schattingen blijven daarom `≈ 295 g`; "ca." is niet nodig.
- **Gewicht:** latin + latin-ext ca. 66 KiB (45,7 + 20,4 KiB), binnen ADR-0006 (≤ 2 bestanden, ≤ 100 KB).
- **Gewichten:** 400 (tekst), 500 (labels, tabelcijfers), 600 (koppen, kerncijfers) en 700 alleen voor de H1. De vette gewichten (vanaf 700) hebben wigvormige binnenvormen met veel karakter; die bewaren we voor de naam van de schoen. De `wght`-as wordt beperkt tot 400–700.

**Accent: kobaltblauw (A) met 70% verzadiging** (keuze van de PO, D23): licht `#255DCF`, donker `#84A7E9`.
- Het accent heeft een functie: het markeert wat je kunt bedienen (links, focus, selectie) en toont waarden (de bereikbalk).
- Blauw doet dat zonder uitleg en is niet te verwarren met groen ("op voorraad") of een waarschuwing.
- Het karakter komt uit de typografie en de rust, niet uit kleur.

## Gevolgen
- **Frontend:**
  - Host Schibsted Grotesk zelf als variabel WOFF2, alleen de as `wght` (beperkt tot 400–700), alleen rechtop. Gebruik 2 bestanden:
    - **latin**: altijd, met preload;
    - **latin-ext**: via `unicode-range`, alleen geladen als de pagina zulke tekens bevat, zoals Poolse citaten.
  - Maak de subsets zelf, bijvoorbeeld met `fonttools varLib.instancer` en `pyftsubset`. Voeg aan latin **≈ (U+2248)** en **↗ (U+2197)** toe, want de standaard Google-subset bevat ze niet. Behoud `tnum`, `lnum`, `case`, `kern`, `liga` en `calt` (voor zover aanwezig). De exacte `unicode-range` staat in `docs/design/design-system.md` §4.1.
  - Eenvoudiger alternatief binnen het budget: het complete variabele WOFF2 uit de repo van Schibsted (ca. 69 KiB, één bestand).
  - Gebruik `font-display: swap` met een fallback "Schibsted Grotesk Fallback" op basis van Arial; frontend berekent de metrische overrides uit het gebouwde bestand.
  - Lever de tokens als CSS custom properties, met licht en donker via `prefers-color-scheme`.
  - Geen font- of CSS-CDN.
- **UX:**
  - ≈ is gecontroleerd: het zit in het font. Het label blijft `≈ 295 g`.
  - `tokens.json` (`font.family`, `font.weight`, `headingXL` 700) en de fontsectie van `design-system.md` zijn bijgewerkt.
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
- **Kiest de PO een andere accentkleur:** alleen `color.*.accent` en `color.*.dataviz.fill` in `tokens.json` veranderen, plus de contrasttabel in `design-system.md` §3.3. De rest van het systeem blijft gelijk.

## Accentkleur (besloten)
- **Kobaltblauw met 70% verzadiging** (D23): licht `#255DCF` (5,9:1 op wit), donker `#84A7E9` (7,7:1 op `#121212`). Beide WCAG 2.2 AA.

## Bronnen (gecontroleerd op 1 december 2026)
- Overzicht en alle bron-URL's per font: `docs/design/fonts/vergelijking.md`
- Bestandsgroottes: `https://data.jsdelivr.com/v1/packages/npm/@fontsource-variable/<font>@5.3.0?structure=flat`
- Assen en subsets: `https://api.fontsource.org/v1/variable/<font>` en `https://api.fontsource.org/v1/fonts/<font>`
- Features en talen: `https://fontsource.org/fonts/<font>/about`
- Univers als inspiratie voor Geist: https://github.com/vercel/geist-font
- Archivo als basis voor een Univers-vervanger: https://github.com/open-metric-fonts/open-metric-fonts
- Schibsted Grotesk, tekenset (≈ = `approxequal`, unicode 8776): https://github.com/schibsted/schibsted-grotesk/blob/main/sources/SchibstedGrotesk.glyphs
- Schibsted Grotesk, compleet variabel WOFF2 (70.444 bytes): https://github.com/schibsted/schibsted-grotesk/tree/main/fonts/variable
- Subsetbereiken: https://cdn.jsdelivr.net/npm/@fontsource-variable/schibsted-grotesk@5.3.0/index.css
