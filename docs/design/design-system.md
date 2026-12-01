# Design system

_UX, 1 december 2026 (bijgewerkt na D19, D21–D23; issue #30: componenten voor zoeken, vergelijking en "Hoe we werken"). Status: **voorgesteld**; font en accentkleur zijn **besloten** ([ADR-0007](../decisions/0007-design-system.md), D21, D23). Tokens: [`tokens.json`](tokens.json). Issues #25, #30._

Gerelateerd: [informatiearchitectuur](information-architecture.md), schermspecs [detail](screens/detail.md), [zoeken](screens/search.md), [vergelijking](screens/compare.md), [Hoe we werken](screens/about.md), [jargonteksten](jargon.md), HTML-mocks in [`mockups/`](mockups/).

**Bijgewerkt in issue #30**: §3.1 en §3.3 (accent besloten, contrastwaarden van D23), §8.8 `ComparisonTable` herzien (labelregel op mobiel, "deze schoen" vast, verschillen markeren), §8.14 en §8.15 aangevuld, nieuw: §8.21 `SearchSuggestions`, §8.22 `ShoeRow`, §8.23 `InlineNotice`, §8.24 `Sheet`, §8.25 `DiffToggle`, §8.26 `Toc`; §10 JS-budget aangevuld.

---

## 1. Principes

1. **Elk element beantwoordt een vraag van de loper.** Past iets niet bij een vraag ("Is dit mijn soort schoen?", "Wat vinden reviewers?", "Kan ik hem kopen?", "Wat lijkt erop?"), dan laten we het weg.
2. **Cijfers eerst, uitleg ernaast.** Een cijfer staat nooit alleen: altijd met eenheid, schaal (/10) en bron. Jargon heeft een uitlegknop.
3. **Typografie en witruimte doen het werk.** Geen illustraties, geen kleurvlakken als decoratie, geen schaduwen in de inhoud. Hiërarchie via grootte, gewicht en ruimte.
4. **Eén accentkleur, met een functie.** Het accent betekent "hier kun je iets mee" (link, focus, selectie) of "dit is de waarde" (de bereikbalk). Niets anders.
5. **Eerlijk over zekerheid.** Een schatting heet een schatting, één bron heet één bron, een reviewermeting heet een reviewermeting. Dat is een ontwerpregel, geen voetnoot.
6. **Werkt zonder JavaScript.** De pagina is vooraf gerenderd. Toggles, uitklappers en jargonuitleg werken met HTML en CSS (`<details>`, `popover`, radio's met `:has()`). JavaScript alleen voor zoeksuggesties, onthouden van voorkeuren en de eigen schoen.

Referentie: **Base Web** (Uber). We nemen de grid, de spacing-schaal, de typografische opbouw (display/heading/label/paragraph), de neutrale grijzen, de componentpatronen en de toegankelijkheidsregels over. Base Web is geen dependency: frontend bouwt dit als lichte CSS met custom properties.

## 2. Thema's: licht en donker

- Het thema volgt **de systeeminstelling** (`prefers-color-scheme`). Geen eigen schakelaar in de MVP: één element minder, en geen JavaScript nodig.
- Implementatie: alle kleuren als CSS custom properties; `:root { color-scheme: light dark; }` en een `@media (prefers-color-scheme: dark)`-blok dat de waarden overschrijft. Zie de tokens `color.light` en `color.dark`.
- Donker is geen omgekeerd licht: achtergrond `#121212` (niet puur zwart, minder halo bij tekst), oppervlakken lichter in plaats van schaduw.
- **Productfoto's** hebben bijna altijd een witte achtergrond. Ze staan daarom in beide thema's op een licht fotovlak (`color.*.photo.surface`, radius `l`). In licht thema mag `mix-blend-mode: multiply` het wit laten opgaan in het vlak.

## 3. Kleur

### 3.1 Rollen
| Rol | Licht | Donker | Gebruik |
|---|---|---|---|
| background.primary | `#FFFFFF` | `#121212` | Pagina |
| background.secondary | `#F6F6F6` | `#1E1E1E` | Tegels, tabelkoppen, sheet |
| content.primary | `#000000` | `#FFFFFF` | Koppen, cijfers, lopende tekst |
| content.secondary | `#545454` | `#B3B3B3` | Toelichtende tekst, eenheden |
| content.tertiary | `#6B6B6B` | `#8F8F8F` | Bronlabels, tijdstempels (min. 12 px) |
| border.subtle | `#E2E2E2` | `#2E2E2E` | Scheidingslijnen (decoratief) |
| border.control | `#8F8F8F` | `#757575` | Randen van bedieningselementen |
| accent.default | `#255DCF` | `#84A7E9` | Links, focus, selectie, bereikbalk |
| positive | `#0E7A3A` | `#4CC27A` | "Op voorraad" (beschikbaarheidsregel) |
| warning | `#8A5300` | `#F0B429` | "Nu niet op voorraad", "onbekend" |
| negative | `#C1121F` | `#FF7A70` | Fouten |

Accentkleur: **kobaltblauw met 70% verzadiging**, besloten door de PO (D23, ADR-0007). Wijzigt hij later, dan veranderen alleen `color.*.accent` en `color.*.dataviz.fill`.

### 3.2 Regels
- **Kleur is nooit de enige drager** (WCAG 1.4.1). Status heeft altijd tekst ("Op voorraad"); de bereikbalk staat altijd naast het cijfer.
- **Pros en cons** krijgen géén groen en rood: een plus- en minteken plus de kop "Pluspunten"/"Minpunten". Groen/rood suggereert een oordeel dat niet van ons is, en botst met de status "op voorraad".
- **Primaire knop** volgt Base Web: zwart op licht, wit op donker (`background.inverse`). Het accent is geen knopkleur.
- **Links** in lopende tekst: accentkleur én onderstreept. Externe links krijgen een ↗-teken met verborgen tekst "(opent externe site)".

### 3.3 Contrast (gecontroleerd)
Berekend met de WCAG-luminantieformule. Norm: tekst ≥ 4,5:1, grote tekst en UI-onderdelen ≥ 3:1.
| Paar | Licht | Donker |
|---|---|---|
| content.primary op background.primary | 21:1 | 18,7:1 |
| content.secondary op primary / secondary | 7,6 / 7,0 | 8,9 / 8,0 |
| content.tertiary op primary / secondary | 5,3 / 4,9 | 5,8 / 5,2 |
| accent op primary / secondary | 5,9 / 5,5 | 7,7 / 7,0 |
| onAccent op accent | 5,9 | 7,7 |
| content.primary op accent.subtle | 18,2 | 15,5 |
| content.tertiary op accent.subtle (vaste kolom, actieve suggestie) | 4,6 | 4,8 |
| positive op primary | 5,4 | 8,3 |
| warning op primary | 6,3 | 10,0 |
| negative op primary | 6,2 | 7,4 |
| border.control op primary (UI) | 3,2 | 4,1 |
| focusring (accent) op primary (UI) | 5,9 | 7,7 |

QA meet dit na in de gebouwde pagina (axe of Lighthouse) in beide thema's.

## 4. Typografie

**Font: Schibsted Grotesk** (Bakken & Bæck voor Schibsted; keuze van de PO, D21, ADR-0007). OFL 1.1, zelf gehost, variabel, WOFF2.

Waarom het werkt voor deze site:
- **Cijfers**: heeft tabular figures (`tnum`; de bron bevat aparte `.tf`-glyphs), grote x-hoogte en duidelijke, open cijfers. Kolommen staan recht en een waarde springt niet bij de heren/dames-toggle.
- **Tekens**: latin en latin-ext dekken NL, DE, ES en PL. De bronbestanden bevatten ook **≈ (U+2248)**, **↗ (U+2197)**, ↓ (U+2193) en **− (U+2212)**: we kunnen `≈ 295 g` en de externe-linkpijl in het eigen font zetten (zie §4.1; gecontroleerd in `sources/SchibstedGrotesk.glyphs`: `glyphname = approxequal; unicode = 8776;`).
- **Gewicht**: latin + latin-ext samen ca. 66 KiB (fontvergelijking), binnen ADR-0006 (≤ 2 bestanden, ≤ 100 KB).
- **Karakter**: gebaseerd op Noord-Europese krantengrotesken. In 400–500 rustig en neutraal; vanaf 700 krijgen de binnenvormen een wigvorm met veel eigen karakter.

**Gewichten** (bewuste keuze, passend bij Schibsted):
| Gewicht | Gebruik |
|---|---|
| 400 | Lopende tekst, toelichting, captions, eenheden |
| 500 | Labels, knoppen, kenmerknamen, cijfers in tabellen (`dataM`) |
| 600 | Sectiekoppen (H2, H3) en kerncijfers (`dataXL`) |
| 700 | **Alleen de H1** (naam van de schoen, één keer per pagina). Daar mag het karakter van het font zichtbaar zijn |

Geen 800/900. De kerncijfers staan bewust op 600 en niet op 700: in 700 trekt de lettervorm de aandacht in plaats van het getal. Frontend beperkt de `wght`-as tot **400–700** bij het subsetten (scheelt bestandsgrootte).

| Token | Mobiel | Desktop (≥ 1136) | Gewicht | Gebruik |
|---|---|---|---|---|
| headingXL | 28/36 | 36/44 | 700 | H1, naam van de schoen |
| headingL | 20/28 | 24/32 | 600 | H2, sectiekop |
| headingM | 16/24 | 16/24 | 600 | H3 |
| body | 16/24 | 16/24 | 400 | Lopende tekst. Nooit kleiner op mobiel |
| bodyS | 14/20 | 14/20 | 400 | Toelichting, lijsten |
| label | 14/20 | 14/20 | 500 | Kenmerknamen, knoppen |
| caption | 12/16 | 12/16 | 400 | Bron- en schattingslabels |
| dataXL | 32/36 | 32/36 | 600, tnum | Kerncijfers |
| dataM | 16/24 | 16/24 | 500, tnum | Cijfers in tabellen |
| dataUnit | 14/20 | 14/20 | 400 | "/10", "mm", "g" naast een cijfer |

Regels:
- **Alle cijfers die vergeleken worden** krijgen `font-variant-numeric: tabular-nums` (tegels, tabellen, bereiken, prijzen, gewichten). Zo staan kolommen recht en springt een waarde niet bij de heren/dames-toggle.
- **Bereiken** met een en-dash zonder spaties: `6–8`. **Schattingen** met `≈` en een spatie: `≈ 295 g`. Tussen getal en eenheid een vaste spatie (`&nbsp;`).
- **Getalnotatie per taal**: NL `€ 160`, `9,5`; EN `€160`, `9.5`. Frontend gebruikt `Intl.NumberFormat` (of de server-equivalent) met de paginataal.
- Regellengte lopende tekst max. 68 tekens (`layout.measure`).
- Geen hoofdletters als stijl (geen `text-transform: uppercase`); ze lezen slechter en zijn in NL ongebruikelijk.

### 4.1 Laden van het font
- Zelf hosten op het eigen domein; **geen** Google Fonts of andere externe CDN (AVG, extra verbinding). Het OFL-licentiebestand (`OFL.txt` uit de repo van Schibsted) komt naast de fontbestanden.
- **Twee bestanden** (ADR-0006: ≤ 2 bestanden, samen ≤ 100 KB), beide variabel, alleen rechtop, `wght` beperkt tot 400–700:
  1. **latin (eigen subset)**, altijd geladen en ge-`preload`. Bereik: de standaard Google-latin-subset **plus ≈ en ↗**:
     ```
     unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6,
       U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122,
       U+2191, U+2193, U+2197, U+2212, U+2215, U+2248, U+FEFF, U+FFFD;
     ```
     Toegevoegd t.o.v. de standaardsubset: **U+2248 (≈)** voor schattingen en **U+2197 (↗)** voor externe links. − (U+2212) en ↓ (U+2193) zaten er al in.
  2. **latin-ext**, alleen geladen als een pagina zulke tekens bevat (bijv. een Pools citaat van Bieganie.pl: ą ć ę ł ń ś ź ż):
     ```
     unicode-range: U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7,
       U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F,
       U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C0, U+2113, U+2C60-2C7F,
       U+A720-A7FF;
     ```
     (Bereik overgenomen uit `@fontsource-variable/schibsted-grotesk@5.3.0/index.css`.)
- Bron voor het subsetten: het variabele font uit de repo van Schibsted (`fonts/variable/SchibstedGrotesk[wght].ttf`) of de Google Fonts-build. Bijvoorbeeld `fonttools varLib.instancer` (as `wght=400:700`) en daarna `pyftsubset` met `--unicodes=` zoals hierboven, `--flavor=woff2` en `--layout-features=kern,liga,calt,tnum,lnum,case` (wat het font heeft).
- `font-display: swap`.
- **Fallback zonder CLS**: `@font-face { font-family: "Schibsted Grotesk Fallback"; src: local("Arial"); size-adjust: …; ascent-override: …; descent-override: …; line-gap-override: …; }`. Frontend berekent de waarden uit het gebouwde fontbestand (bijv. met `fontaine` of `@capsizecss`); UX levert geen geschatte getallen.
- **Budget**: latin + latin-ext samen ca. **66 KiB** met de volledige `wght`-as (45,7 + 20,4 KiB, fontvergelijking); met 400–700 en twee extra tekens naar verwachting iets minder. Frontend meet de echte grootte; QA bewaakt ≤ 100 KB in Lighthouse CI.
- **Eenvoudiger alternatief** als het subsetten tegenvalt: het complete variabele WOFF2 uit de repo van Schibsted (`SchibstedGrotesk[wght].woff2`, 70.444 bytes, ca. 69 KiB, gecontroleerd op 1 december 2026). Eén bestand, alle tekens, binnen het budget; nadeel: elke pagina laadt ca. 23 KiB meer dan alleen de latin-subset.
- **Iconen zijn geen tekens.** ▾ (chevron) en ✕ (sluiten) staan niet in het font; die worden inline SVG (16/20 px, `currentColor`). ↗ en ↓ mogen als teken, omdat ze in het font zitten.

## 5. Spacing, grid en vormen

- **4 px-raster** (Base Web-schaal). Tokens `space.1` (4) t/m `space.16` (64). Binnen een component 4–16; tussen componenten 16–24; tussen secties 40–48.
- **Grid** (Base Web-breakpoints):
  | Breakpoint | Breedte | Kolommen | Gutter | Marge |
  |---|---|---|---|---|
  | small | < 600 | 4 | 16 | 16 |
  | medium | 600–1135 | 8 | 16 | 24 |
  | large | ≥ 1136 | 12 | 24 | 24, max. 1136 breed |
- Ontwerpbreedte mobiel: **375 px** (inhoud 343 px). Controleer ook 320 px: niets mag horizontaal scrollen behalve de vergelijkingstabel.
- **Radius**: 0 voor tabellen; 4 voor chips en badges; 8 voor knoppen, velden, tegels en kaarten; 12 voor het fotovlak; volledig rond voor de bereikbalk.
- **Randen** 1 px; geselecteerd en focus 2 px.
- **Schaduw** alleen op lagen boven de pagina (popover, bottom sheet). In donker een rand in plaats van schaduw.

## 6. Beweging

- Duur 100 ms (hover), 200 ms (toggle, uitklappen), 300 ms (bottom sheet). Curve `cubic-bezier(0.2, 0.8, 0.4, 1)`.
- Geen animatie die informatie draagt. Bij `prefers-reduced-motion: reduce` alle duraties op 0.
- Geen animatie van cijfers (geen "optellen"). Een waarde wisselt direct.

## 7. Toegankelijkheid (WCAG 2.2 AA)

- **Tikdoelen ≥ 44 × 44 px** (strenger dan de AA-eis van 24 px). Een klein "?"-icoon van 16 px krijgt een tikvlak van 44 px.
- **Focus**: `:focus-visible` met een ring van 2 px in de accentkleur, offset 2 px. Nooit `outline: none` zonder vervanging. Sticky header en sectienavigatie mogen focus niet bedekken (2.4.11): `scroll-padding-top` = header + sectienav (100 px).
- **Skiplink** "Naar de inhoud" als eerste element.
- **Taal**: `<html lang="nl">` of `"en"`; citaten in een andere taal krijgen `lang="es"`, `lang="pl"` enz.
- **Koppen** in logische volgorde (één H1). Elke sectie is een `<section>` met een H2.
- **Tabellen** zijn echte `<table>`'s met `<th scope>`; geen div-tabellen.
- **Bereikbalk** is `aria-hidden`; de tekst ernaast draagt de informatie, met een volledige toegankelijke naam: "Demping: 8 tot 10 van 10, gebaseerd op 3 bronnen".
- **Zoom tot 200 %** en tekstafstand (1.4.12) zonder afsnijden: geen vaste hoogtes op tekstcontainers.
- **Bewegingsvoorkeur** en **contrastvoorkeur** respecteren (`prefers-contrast: more`: border.subtle krijgt de waarde van border.control).

## 8. Componenten

Per component: doel, anatomie, gedrag, toegankelijkheid. Namen zijn voorstellen voor frontend.

### 8.1 Bereik (`RangeValue`)
Doel: een subjectief oordeel als bereik tonen, met de bron erbij (brief, A4.2, D2).

```
Demping  (?)
8–10 /10
[░░░░░░░███]            ← balk 1–10, gevuld van min tot max
3 bronnen
```
- **Cijfer** `dataXL` (in tegels) of `dataM` (in lijsten en tabellen). "/10" in `dataUnit`, content.secondary.
- **Eén waarde** (min = max): `7 /10`, de balk vult één segment.
- **Balk**: 10 segmenten van gelijke breedte, 4 px hoog, track `dataviz.track`, vulling `dataviz.fill`. Decoratief (`aria-hidden`).
- **Bronlabel** eronder (§8.2): "3 bronnen" of "gebaseerd op 1 bron".
- **Geen oordeel**: "–" plus "Nog geen oordeel". Geen lege balk.
- **Reviewers verschillen** (besloten, D22): bij een markering `tegenspraak` of `uitschieter` (D10) staat onder het bronlabel de regel "Reviewers verschillen" (EN "Reviewers disagree"), `caption`, content.secondary, met een uitlegknop (jargon). De bronnen zijn altijd te zien via de bronverdeling (§8.3). Geen kleur, geen icoon: de tekst is de markering.
- Tikken op het bronlabel opent de **bronverdeling** (§8.3).

### 8.2 Bronlabel (`SourceLabel`)
Doel: elke waarde herleidbaar maken.
| Situatie | NL | EN |
|---|---|---|
| Subjectief, ≥ 2 bronnen | 3 bronnen | 3 sources |
| Subjectief, 1 bron | gebaseerd op 1 bron | based on 1 source |
| Objectief, fabrikant | Bron: Nike | Source: Nike |
| Objectief, handmatig van fabrikantpagina | Bron: Nike | Source: Nike |
| Objectief, gemeten door reviewer (D3) | gemeten door Believe in the Run | measured by Believe in the Run |
| Berekend (drop uit stack) | berekend uit stack · schatting | calculated from stack · estimate |
- Stijl: `caption`, content.tertiary. Is het label een link of opent het iets, dan onderstreept (stippellijn) en met een tikvlak van 44 px hoog.
- "gemeten door …" staat **altijd zichtbaar** bij de waarde, ook in de vergelijkingstabel, niet alleen in een tooltip (D3).

### 8.3 Bronverdeling (`SourceBreakdown`)
Uitklapper (`<details>`) onder een subjectief kenmerk in de diepere details. Per bron één regel:
```
Believe in the Run      9–10   ███
WearTesters             8–9    ██
Nike (fabrikant)        9      █
```
- Bronnaam (link naar de review), het bereik in `dataM`, en een mini-balk op dezelfde schaal.
- Fabrikant staat als laatste, met "(fabrikant)". Groepen fabrikant en reviewers zijn gescheiden door een dunne lijn, met de zin "Fabrikant en reviewers wegen even zwaar."
- Een uitschieter krijgt de tekst "wijkt af" achter de bron.

### 8.4 Schattingslabel (`EstimateLabel`)
Doel: een schatting herkenbaar maken (brief: gewicht per maat).
- Waarde met `≈`: `≈ 295 g`.
- Direct eronder of erachter: "schatting voor EU 42" (`caption`). Het teken ≈ alleen is niet genoeg; schermlezers lezen "ongeveer 295 gram, schatting voor EU 42".
- In de **referentiemaat** van de fabrikant: geen ≈, label "opgave Nike, EU 44".
- Uitlegknop (?) met de jargontekst "Gewicht per maat" (jargon.md).

### 8.5 Segmented control (`Segmented`)
Voor heren/dames, EU/US/UK en NL/BE/DE.
- Een `fieldset` met radio's, zichtbaar als aaneengesloten segmenten van 44 px hoog, rand `border.control`, radius 8.
- Geselecteerd: achtergrond `background.inverse`, tekst `content.inverse` (Base Web-stijl), geen accent nodig. Focus: focusring om het segment.
- Werkt zonder JavaScript: de pagina bevat de waarden voor alle opties; CSS toont de juiste (`:has(input[value="dames"]:checked)`). JavaScript onthoudt alleen de keuze (localStorage).
- Is er maar één optie (alleen heren), dan geen control maar een statisch label "Heren".

### 8.6 Kerncijfertegel (`StatTile`)
Vier tegels in een 2 × 2-raster op mobiel, 4 naast elkaar vanaf medium.
```
┌───────────────────┐
│ Demping        (?)│   label + uitlegknop
│ 8–10 /10          │   dataXL
│ ░░░░░░░███        │   balk (alleen subjectief)
│ 3 bronnen         │   bron- of schattingslabel
└───────────────────┘
```
- Achtergrond `background.secondary`, radius 8, padding 12. Geen rand, geen schaduw.
- Objectieve tegel (drop, gewicht): geen balk; eenheid in `dataUnit`.
- Gewichtstegel: de maat is een knop ("EU 42 ▾") die de maatkiezer opent (§8.12).

### 8.7 Labels (`Tag`)
Voor ondergrond en gebruik. Niet-interactief.
- Tekst `label`, rand 1 px `border.control`, radius 4, padding 4 × 8, hoogte 28. Geen kleurvulling.
- Voorafgegaan door een veldnaam: "Gebruik:" en dan de tags, zodat het geen knoppen lijken.

### 8.8 Vergelijkingstabel (`ComparisonTable`)
Doel: 3–5 schoenen naast elkaar (brief, MVP 3; A10 eigen schoen). Volledige spec en motivatie: [compare.md §3.4 en §4](screens/compare.md). **Herzien in issue #30**: op mobiel geen vaste kolom met kenmerknamen meer.
- Echte `<table>` met `<th scope="col">` per schoen en `<th scope="row">` per kenmerk. Elke rijgroep is een `<tbody>` met een groepskop (`<th colspan scope="rowgroup">`): Kerncijfers · Gevoel (reviewers en fabrikant) · Specs en pasvorm · Kopen.
- **Mobiel (< 600)**: de kenmerknaam staat in een **labelregel** boven de waarden (één cel over alle kolommen, inhoud `position: sticky; left: 16px`, met de uitlegknop). De `<th scope="row">` blijft in de waarderij voor schermlezers, maar is visueel verborgen (breedte 0). **"Deze schoen" is sticky links** (128 px incl. 16 px marge, achtergrond `accent.subtle`, rand rechts `border.control`); de andere kolommen (112 px) scrollen eronder door in een container tot de schermrand (`role="region"`, `tabindex="0"`, `scroll-snap` per kolom). In beeld: deze schoen + 2 alternatieven + een rand van de volgende kolom.
- **Namenregel** (`aria-hidden`, `caption`) onder elke groepskop met de korte namen van de kolommen, omdat `<thead>` in een `overflow-x`-container niet verticaal kan plakken.
- **Tablet (600–1135)**: gewone labelkolom (160 px, sticky links), geen labelregels; kolommen 136 px.
- **Desktop (≥ 1136)**: geen scrollcontainer (labelkolom 200 px + max. 5 kolommen passen), **sticky `<thead>`** op `top: 56px`; namenregels vervallen.
- **Kolomkop**: foto (56 px; desktop 40), merk, naam (link), likeness ("89% gelijk", `dataM`) en dekking ("8 van 9 kenmerken", `caption`). De huidige schoen heeft een **2 px accentlijn** boven de kop en `accent.subtle` over de hele kolom, plus "Deze schoen" (`caption`), zonder score.
- **Eigen schoen** als laatste kolom, kop "Mijn schoen" (of "Gedeelde schoen" via `?mine=`), "Niet meer verkrijgbaar" indien archief, één knop "Wijzig" (opent de `Sheet`, §8.24). Geen score.
- **Verschillen t.o.v. deze schoen** (`caption`, content.secondary, onder de waarde), alleen bij een verschil, nooit met kleur: getallen "−2 mm", "≈ +15 g"; subjectief alleen bij ≥ 2 punten verschil in het consensuspunt, met een woord per kenmerk ("meer demping", "zachter", "ruimer" …); tekst en sets "anders". Geen markering als een waarde ontbreekt of in de groep Kopen.
- **Bronlabels** in cellen: subjectief altijd ("3 bronnen", "gebaseerd op 1 bron", "Reviewers verschillen"); objectief alleen bij een uitzondering ("gemeten door …", "berekend uit stack · schatting", "schatting" / "opgave {merk}" bij gewicht). Een gewone fabrikantwaarde krijgt in de tabel geen "Bron: {merk}".
- Ontbreekt een waarde: "–" met verborgen tekst "onbekend"; subjectief met "nog geen oordeel".
- Gelijke rijen dragen een markering (klasse of `data-same`) voor de `DiffToggle` (§8.25).
- Lijnen `border.subtle` onder elke waarderij; kop en groepskoppen `border.control`. Geen zebra-striping. Radius 0.

### 8.9 Citaat met vertaling (`Quote`)
Doel: het uitgelichte citaat per reviewer (brief, A9.3, D14).
```
WearTesters                                  ← bronnaam, label
"The cushion is ridiculous, and though it's soft,
 it offers just the right amount of rebound."  ← body, lang="en"
Lees review ↗   Bekijk video ↗                ← links, 44 px
```
Met vertaling (taal ≠ paginataal):
```
Correr una Maratón · Spaans
"La amortiguación es muy generosa…"            ← origineel, lang="es"
Vertaling: "De demping is heel ruim…"          ← bodyS, content.secondary
Lees review ↗
```
- Volgorde: **origineel eerst** (het is een citaat), vertaling eronder met het woord "Vertaling" (EN: "Translation") vooraan, zodat hij nooit voor de woorden van de reviewer wordt aangezien. Taal van het origineel achter de bronnaam ("Spaans", "Pools").
- Geen aanhalingstekens als decoratie in groot formaat; gewone typografische aanhalingstekens.
- `<blockquote cite="…">` met `<figcaption>`.
- Video-link alleen als er een video is (`related_video_url`).

### 8.10 Beschikbaarheidsregel (`AvailabilityStatus`)
Doel: "Kan ik hem kopen?" in één oogopslag (brief: prioriteit; D19). **Vervangt de winkellijst** (`AvailabilityList`): in de MVP controleren we alleen de merkwebsite.
```
Kopen in   [■ NL | BE | DE ]                    ← segmented, 44 px
● Op voorraad bij Nike ↗                         ← label 16/24 500, link
Heren · Adviesprijs € 160                        ← bodyS, content.secondary
Gecontroleerd op 1 dec. 2026                     ← caption, content.tertiary
```
- **Land**: segmented control NL/BE/DE (§8.5) met het veldlabel "Kopen in" (EN "Buying in"). Bepaalt de status, de adviesprijs en het land in de AI-vraag (§8.20). Alle 3 × 2 combinaties (land × heren/dames) staan in de HTML; CSS toont de juiste.
- **Statusregel**: punt van 8 px (`aria-hidden`) + tekst. De tekst is altijd de drager (WCAG 1.4.1).
  | Status (per land × gender) | NL | EN | Kleur punt |
  |---|---|---|---|
  | Op voorraad | Op voorraad bij Nike ↗ | In stock at Nike ↗ | positive |
  | Nu niet op voorraad (A8.3) | Nu niet op voorraad bij Nike ↗ | Currently out of stock at Nike ↗ | warning |
  | Merk verkoopt niet in dit land | Niet op de website van Nike voor BE | Not on Nike's website for Belgium | content.tertiary |
  | Onbekend (laatste controle > 48 uur) | Beschikbaarheid onbekend · laatste controle 3 dagen geleden | Availability unknown · last checked 3 days ago | warning |
  | Niet meer verkrijgbaar | Geen regel; de `StatusNotice` (§8.11) vervangt het hele blok | idem | – |
- **Link** "bij Nike ↗" gaat naar de productpagina van het merk voor dat land en die gender (`rel="noopener"`, geen affiliate-parameters, hetzelfde tabblad). Tikvlak ≥ 44 px hoog. Toegankelijke naam: "Op voorraad bij Nike in Nederland, heren (opent externe site)".
- **Tweede regel**: de gekozen gender en de adviesprijs (volgt de toggle als de prijs per gender verschilt, D22). Geen prijs bekend: alleen de gender.
- **Gecontroleerd op {datum}** (EN "Checked on {date}"): datum van de laatste geslaagde controle van de merkwebsite, in de paginataal. Vandaag of gisteren mag als woord ("vandaag", "gisteren").
- Bij "Nu niet op voorraad" een extra zin in `bodyS`: "Andere winkels kunnen hem nog hebben." (EN "Other shops may still have it."), direct boven de AI-knop.
- Direct onder het blok: de AI-knop (§8.20), behalve bij "niet meer verkrijgbaar".

### 8.11 Statusbanner (`StatusNotice`)
Voor "niet meer verkrijgbaar" en de taal- en landsuggestie.
- Volle breedte binnen de marges, `background.secondary`, radius 8, padding 16, een **4 px-rand links** in content.primary (archief) of accent (suggestie). Tekst `bodyS`, kop `label`.
- Geen sluitknop voor de archiefstatus; wel voor de suggestie (✕ met tikvlak 44 px en naam "Sluiten").

### 8.12 Maatkiezer (`SizePicker`)
- Opent als **bottom sheet** op mobiel (radius 12 boven), popover op desktop. Native `<dialog>` of het `popover`-attribuut.
- Inhoud: segmented EU/US/UK, daaronder een raster van maatknoppen (44 × 44, 5 per rij), alleen maten binnen het maatbereik van de schoen.
- Gekozen maat wordt onthouden (localStorage) en geldt op alle pagina's.

### 8.13 Uitlegknop jargon (`Explain`)
- Een "?"-icoon (16 px, content.tertiary) in een tikvlak van 44 px, naast de kenmerknaam. Toegankelijke naam: "Uitleg: Demping".
- Opent een **popover** (HTML `popover`-attribuut, geen JavaScript) met de korte en lange uitleg uit `jargon.md`. Op mobiel als bottom sheet gestyled.
- Sluiten met ✕, Esc of tikken ernaast.

### 8.14 Alternatiefkaart (`AlternativeCard`)
```
┌─────┐ Saucony Triumph 23
│foto │ 89% gelijk
└─────┘ Vergelijkbare responsiviteit en zelfde drop,
        maar iets lichter en niet voor herstel.
        Gebaseerd op 8 van 9 kenmerken
```
- Hele kaart is één link naar de detailpagina van het alternatief.
- Score in `dataM`, de uitlegzin in `bodyS`, de dekking in `caption`.
- Onder de drie kaarten één knop "Vergelijk in tabel" (secundair) en een link "Voeg mijn schoen toe".
- **Lijstvariant** (vergelijkingspagina, "Waarom deze schoenen"): `<ol>` met rangnummer, naam (link) en score op één regel, de uitlegzin zonder het voorvoegsel "{score}% gelijk:" eronder, en de dekking. Desktop: drie kolommen. Zie [compare.md §3.2](screens/compare.md).

### 8.15 Zoekveld (`SearchField`)
- Hoogte 48 (in de desktopheader 44), radius 8, rand `border.control`, vergrootglas links (20 px, `aria-hidden`), wisknop rechts (44 px, "Wis zoekopdracht", alleen met inhoud). Focus: de ring om het hele veld (`:focus-within`).
- `<input type="search">` met `enterkeyhint="search"`, `autocomplete="off"`, `autocapitalize="none"`, `spellcheck="false"`. Altijd een label: zichtbaar op de startpagina ("Zoek een schoen"), anders `aria-label`.
- Op de startpagina een primaire knop "Zoek" rechts van het veld.
- Met JavaScript: ARIA-combobox met `SearchSuggestions` (§8.21). Zonder JS: een gewoon formulier (`GET /{lang}/{zoeken|search}?q=`); de statische resultatenpagina toont dan de lijst van alle schoenen ([search.md §4.6](screens/search.md)).
- Mobiel buiten de startpagina: de zoekknop in de header opent een zoekscherm over de volle breedte (`<dialog>`).

### 8.16 Sectienavigatie (`SectionNav`)
- Sticky onder de header, 44 px, horizontaal scrollend: Overzicht · Reviews · Alternatieven · Nieuw (alleen met voorganger) · Specs. Ankers, geen JavaScript. (Geen "Winkels" meer: beschikbaarheid staat in het Overzicht, D19.)
- Geselecteerd item (optioneel, met JS) onderstreept 2 px in content.primary.

### 8.17 Uitklapper (`Disclosure`)
- `<details>`/`<summary>`, summary min. 44 px hoog, chevron rechts die 180° draait (200 ms).

### 8.18 Laadstatus (`Skeleton`)
- Alleen voor delen die client-side laden (zoeksuggesties, kolom "mijn schoen"). Grijze blokken in `background.secondary` met de maat van de echte inhoud; geen shimmer-animatie (rust, en reduced motion).
- Vooraf gerenderde inhoud heeft geen laadstatus.

### 8.19 Knoppen en links
| Variant | Stijl | Gebruik |
|---|---|---|
| Primair | `background.inverse`, `content.inverse`, radius 8, hoogte 48 | Hooguit één per scherm (bijv. "Zoek") |
| Secundair | `background.secondary`, content.primary | "Vergelijk in tabel", "Vind de beste prijs met je AI-assistent" |
| Tertiair / link | accentkleur, onderstreept | Links in tekst, "Lees review" |

### 8.20 AI-prijszoeker (`AiPriceSearch`)
Doel: "Waar koop ik hem het voordeligst?" zonder dat wij winkels scrapen (D19). De bezoeker krijgt een kant-en-klare vraag voor de AI-assistent van zijn keuze.

Gesloten:
```
[ Vind de beste prijs met je AI-assistent   ⌄ ]      ← secundaire knop, 48 px, volle breedte
```
Open (`<details>` klapt in de pagina open; geen overlay):
```
Je vraagt naar: Vomero 18 · Heren · EU 42 ⌄ · NL      ← bodyS; maat is een knop (maatkiezer)
──────────────────────────────────────────────
ChatGPT                         Openen met vraag ↗    ← rij 48 px, hele rij is link
Claude                          Openen met vraag ↗
Perplexity                      Openen met vraag ↗
──────────────────────────────────────────────
Andere assistent?  [ Vraag kopiëren ]                 ← knop (JS); zonder JS: zie hieronder
▸ Vraag bekijken                                      ← <details>: textarea readonly met de prompt
──────────────────────────────────────────────
Je verlaat deze site. De vraag gaat alleen naar de
assistent die je kiest; wij sturen niets door en
verdienen er niets aan. Controleer prijs en voorraad
altijd zelf bij de winkel: een AI-assistent kan zich
vergissen.                                            ← caption, content.secondary
```
- **Knoptekst**: NL "Vind de beste prijs met je AI-assistent", EN "Find the best price with your AI assistant". `<summary>` gestyled als secundaire knop met chevron (SVG), min. 48 px hoog.
- **Velden in de vraag** (zichtbaar in de kopregel van het paneel, zodat de bezoeker weet wat hij deelt): schoen + versie, heren/dames, maat (EU), land. De maat komt uit de maatkiezer (§8.12); zonder keuze de standaardmaat (heren EU 42, dames EU 39, D22). Het land volgt "Kopen in" (§8.10), heren/dames de toggle.
- **Assistenten**: alfabetisch, alleen de naam als tekst (geen logo's: neutraal, geen merkgebruik, geen extra bestanden). Per assistent een link met de vraag vooraf ingevuld:
  | Assistent | URL-patroon | Status |
  |---|---|---|
  | ChatGPT | `https://chatgpt.com/?q={vraag}` | Wordt breed gebruikt; **te verifiëren door frontend** (vult in, verstuurt mogelijk direct) |
  | Claude | `https://claude.ai/new?q={vraag}` | **Te verifiëren door frontend**: er zijn meldingen dat `?q=` sinds eind 2025 niet meer werkt. Werkt het niet, dan wordt de rij "Claude · Vraag kopiëren en openen ↗": kopieert de vraag (JS) en opent `https://claude.ai/new` |
  | Perplexity | `https://www.perplexity.ai/search?q={vraag}` | **Te verifiëren door frontend** (start direct een zoekopdracht) |
  `{vraag}` is de prompt met `encodeURIComponent`. Houd de volledige URL onder 2.000 tekens. Elke link: `rel="noopener noreferrer"` (de assistent ziet niet van welke pagina je komt), hetzelfde tabblad, ↗ met verborgen tekst "(opent externe site met ingevulde vraag)".
- **Vraag kopiëren**: met JS een knop (`navigator.clipboard.writeText`), daarna 2 s de tekst "Gekopieerd" in een `aria-live="polite"`-regio. Zonder JS: de vraag staat in een `<textarea readonly>` (in "Vraag bekijken"), selecteerbaar en kopieerbaar; de knop wordt niet getoond.
- **Zonder JavaScript**: de server rendert de links voor alle 6 combinaties (3 landen × heren/dames) met de standaardmaat; CSS toont de juiste combinatie (zelfde patroon als de toggles). Met JS werkt één set links mee met maat, land en gender.
- **Privacy** (constitution, AVG): de vraag bevat geen persoonsgegevens, alleen schoen, gender, maat en land. Wij loggen niet welke assistent iemand kiest. Geen tracking-parameters in de URL's.
- **Prompttekst**: zie [`screens/detail.md` §3.1.1](screens/detail.md#311-prompttekst-ai-prijszoeker) (EN + NL, sjabloon met velden).

### 8.21 Zoeksuggesties (`SearchSuggestions`)
Doel: "Welke bedoel ik?" tijdens het typen. Spec: [search.md §3](screens/search.md).
```
┌──────┐ Vomero 18                       ← body, 500
│ 40px │ Nike                            ← caption, content.secondary
└──────┘
┌──────┐ Vomero 17
│      │ Nike · Niet meer verkrijgbaar
└──────┘
  Alle resultaten voor 'vomero'     →    ← altijd de laatste optie
```
- `role="listbox"` onder een `role="combobox"`-veld (WAI-ARIA APG, listbox popup); opties zonder links of knoppen erin. Max. 6 + "Alle resultaten".
- Rij min. 56 px, thumb 40 × 40 op het fotovlak. Geen kerncijfers, geen beschikbaarheid, geen markering van de getypte letters.
- **Actieve optie**: achtergrond `accent.subtle` + balk van 2 px links in `accent.default` (vorm én kleur).
- **Groepslabel** (geen optie) bij alleen vage treffers: "Geen exacte treffer. Bedoelde je:".
- **Niet kiesbaar** (in de `Sheet` voor mijn schoen): "Staat al in de tabel", `aria-disabled="true"`, tekst content.secondary.
- Mobiel op de startpagina: in de pagina onder het veld. Desktop: popover onder het veld (`elevation.overlay`; in donker een rand), even breed als het veld + knop.
- Live-regio (`polite`) meldt het aantal, alleen als dat verandert.

### 8.22 Resultaatrij (`ShoeRow`)
Doel: een schoen herkennen en zien of je hem kunt kopen, in één rij. Spec: [search.md §4.2](screens/search.md).
```
┌───────┐ Nike                                   ← bodyS, content.secondary
│ 56×56 │ Vomero 18                              ← body, 500
│       │ Demping 8–10 /10 · Drop 10 mm          ← bodyS, tabular-nums
└───────┘ ● Op voorraad bij Nike in NL           ← bodyS + punt (§8.10)
```
- De hele rij is één link (min. 72 px), lijnen `border.subtle`. Hover: naam onderstreept.
- Archief: statusregel "Niet meer verkrijgbaar" in content.secondary, zonder punt; de rij staat in de archiefgroep.
- Fallback-index: alleen merk en naam (en archieflabel).
- Desktop: thumb 72, kerncijfers en status op één regel als het past.

### 8.23 Melding in de pagina (`InlineNotice`)
Voor "Bedoelde je …?", "Zoeken werkt nu beperkt" en "Zoeken werkt met JavaScript".
- `background.secondary`, radius 8, padding 12 × 16, **4 px-rand links** in content.primary. Tekst `bodyS`. Geen pictogram, geen sluitknop.
- Verschil met `StatusNotice` (§8.11): die gaat over de schoen (archief) of een voorstel (taal/land); `InlineNotice` gaat over de zoekopdracht zelf.
- Verschijnt hij na een actie, dan `role="status"`.

### 8.24 Sheet (`Sheet`)
Laag voor "mijn schoen kiezen" (en, al bestaand, de maatkiezer §8.12 en jargon §8.13 op mobiel).
- `<dialog>` (modaal) met `aria-labelledby` naar de titel (`headingL`). Sluitknop ✕ rechtsboven (44 px, "Sluiten"); Esc en tikken op de achtergrond sluiten ook.
- **Mobiel**: vanaf de onderkant, volle breedte, radius 12 alleen boven, max. `90dvh`, eigen scroll. **Vanaf 600 px**: gecentreerd paneel, max. 480 px breed, radius 12.
- Achtergrond `background.primary` (licht, met `elevation.overlay`), `background.secondary` met rand (donker). Backdrop `rgba(0,0,0,.32)`.
- Openen: focus naar het eerste veld (of de titel). Sluiten: focus terug naar de knop die hem opende. Beweging 300 ms; 0 bij reduced motion.

### 8.25 Alleen verschillen (`DiffToggle`)
- Een echte checkbox met label "Alleen verschillen" / "Only differences", tikvlak 44 px, `accent-color` = `background.inverse` (zelfde taal als de segmented control).
- Werkt zonder JS: `body:has(#diff:checked) tr.same { display: none }`. Met JS wordt `same` opnieuw berekend als er een kolom bijkomt.
- Is een hele groep gelijk, dan blijft de groepskop staan met "Geen verschillen in deze groep."
- Live-regio meldt hoeveel rijen verborgen zijn.

### 8.26 Inhoudsopgave (`Toc`)
Voor lange tekstpagina's ("Hoe we werken").
- `<nav aria-label="Op deze pagina">` met een `<ul>` van ankerlinks, `label`, rijen van 44 px met `border.subtle` ertussen en een kleine chevron (CSS) rechts.
- Desktop: sticky links naast de tekst (`top: 80px`), zonder lijnen, links in content.secondary, rijen 36 px (tikdoelen gelden niet voor muis; toetsenbordfocus blijft zichtbaar).
- Ankers met `scroll-padding-top` (§7) zodat de kop niet onder de header verdwijnt.

## 9. Teksttoon
- Kort, feitelijk, tweede persoon ("je"/"you"). Geen uitroeptekens, geen superlatieven van ons.
- Wij oordelen niet; reviewers oordelen. Formuleringen als "Reviewers noemen…" in plaats van "Deze schoen is…" in de samenvatting waar het een mening is (de samenvatting zelf is redactioneel, A9.2).
- Alle UI-teksten bestaan in EN en NL (constitution V). Kenmerknamen en jargon staan in [`jargon.md`](jargon.md).

## 10. JavaScript-budget
Geschat, framework-onafhankelijk (de stack volgt uit ADR-0006):
| Onderdeel | JS nodig? |
|---|---|
| Thema licht/donker | Nee (CSS) |
| Heren/dames, land, uitklappers, jargon-popovers | Nee (HTML + CSS); JS alleen om de keuze te onthouden |
| AI-prijszoeker | Nee voor openen en links; klein voor "Vraag kopiëren" en het bijwerken van de maat in de vraag |
| Maatkiezer en gewicht per maat | Klein: kiezen en onthouden; de gewichten per maat staan in de HTML |
| Zoeksuggesties | Ja: debounce, fetch, combobox |
| Zoekresultatenpagina | Ja: `q` lezen, `search_shoes` aanroepen, fallback-index bij een fout, "Toon meer". Zonder JS: `<noscript>`-lijst |
| Taal- en landsuggestie | Klein |
| Land in de vergelijkingstabel (rij Kopen) | Klein: één attribuut op `<html>` uit localStorage; zonder JS NL |
| Alleen verschillen | Nee (CSS); klein om gelijke rijen opnieuw te bepalen als "mijn schoen" erbij komt |
| Eigen schoen in de vergelijking | Ja: sheet met zoeken, JSON ophalen, kolom toevoegen, localStorage |
Richtlijn: **< 30 KB** eigen JS (gecomprimeerd) bovenop het framework, ruim binnen ~100 KB per pagina.
