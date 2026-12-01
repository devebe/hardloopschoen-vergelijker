# Design system

_UX, 1 december 2026. Status: **voorgesteld** (font en accentkleur: [ADR-0007](../decisions/0007-design-system.md)). Tokens: [`tokens.json`](tokens.json). Issue #25._

Gerelateerd: [informatiearchitectuur](information-architecture.md), [schermspec detailpagina](screens/detail.md), [jargonteksten](jargon.md), [HTML-mock](mockups/detail.html).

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
| accent.default | `#1E5BD6` | `#6EA1FF` | Links, focus, selectie, bereikbalk |
| positive | `#0E7A3A` | `#4CC27A` | "Op voorraad" |
| warning | `#8A5300` | `#F0B429` | "Nu niet op voorraad", "onbekend" |
| negative | `#C1121F` | `#FF7A70` | Fouten |

Accentkleur: **kobaltblauw**, aanbevolen in ADR-0007 (alternatieven daar).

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
| accent op primary / secondary | 6,0 / 5,5 | 7,3 / 6,5 |
| onAccent op accent | 6,0 | 7,3 |
| positive op primary | 5,4 | 8,3 |
| warning op primary | 6,3 | 10,0 |
| negative op primary | 6,2 | 7,4 |
| border.control op primary (UI) | 3,2 | 4,1 |
| focusring (accent) op primary (UI) | 6,0 | 7,3 |

QA meet dit na in de gebouwde pagina (axe of Lighthouse) in beide thema's.

## 4. Typografie

**Font: Inter** (aanbevolen in ADR-0007), zelf gehost, variabel (gewicht 400–700), WOFF2.

| Token | Mobiel | Desktop (≥ 1136) | Gewicht | Gebruik |
|---|---|---|---|---|
| headingXL | 28/36 | 36/44 | 600 | H1, naam van de schoen |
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
- Zelf hosten op het eigen domein; **geen** Google Fonts of andere externe CDN (AVG, extra verbinding).
- Twee subsets via `unicode-range`: **latin** (incl. Latin-1: NL, DE, ES, FR) en **latin-ext** (o.a. Pools: ą ę ł ń ś ź ż). De browser laadt latin-ext alleen op een pagina met zulke tekens (bijv. een citaat van Bieganie.pl).
- Alleen de latin-subset `preload`en. `font-display: swap`.
- Een metrisch aangepaste fallback (`@font-face { font-family: "Inter Fallback"; src: local("Arial"); size-adjust / ascent-override … }`) om layoutverschuiving (CLS) te beperken. Frontend berekent de waarden.
- Subsetten met behoud van de OpenType-features `tnum`, `kern`, `liga`, `calt` en `case`.
- Doel: **≤ 60 KB** voor de latin-subset (variabel, 400–700). Frontend meet de echte grootte; zit het erboven, dan eerst de `opsz`-as weglaten of terugvallen op twee statische gewichten (400 en 600).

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
- **Bronnen verschillen**: zie open punt in de schermspec (D10, tegenspraak). Voorstel: de regel "Reviewers verschillen" onder het bronlabel als er een markering `tegenspraak` of `uitschieter` is.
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
Doel: 3–4 schoenen naast elkaar (brief, MVP 3; A10 eigen schoen).
- Echte `<table>`. Eerste kolom (kenmerk) **sticky** links, 112 px op mobiel; schoenkolommen 128 px; de tabel scrollt horizontaal in een container met een zichtbare schaduw aan de rand als er meer is.
- Kolomkop: foto (56 px), naam, likeness ("89% gelijk"). De huidige schoen heeft een **2 px accentlijn** boven de kolom en achtergrond `accent.subtle`, plus de tekst "Deze schoen".
- **Eigen schoen** als laatste kolom, met kop "Mijn schoen" en een knop "Wijzig".
- Rijen gegroepeerd met tussenkoppen: Kerncijfers · Gevoel (reviewers) · Specs. Zebra-striping niet nodig; lijnen `border.subtle`.
- **Verschil t.o.v. deze schoen** in `caption` onder de waarde: "+12 g", "−2 mm". Geen kleur (beter of slechter is persoonlijk).
- Waarden met bron "gemeten door" of "≈" houden hun label.
- Ontbreekt een waarde: "–" met verborgen tekst "onbekend".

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

### 8.10 Beschikbaarheidslijst (`AvailabilityList`)
Doel: "Kan ik hem kopen, en waar?" (brief: prioriteit; A8).
```
Land   [ NL | BE | DE ]
Op voorraad bij 4 van 5 winkels · Adviesprijs € 160
──────────────────────────────────────────────
Nike (merkwebsite)            Op voorraad   ↗
Zalando                       Op voorraad   ↗
Runnersworld                  Op voorraad   ↗
Intersport                    Op voorraad   ↗
Sport 2000                    Niet op voorraad
──────────────────────────────────────────────
Gecontroleerd: vandaag 06:12 · Heren
```
- Merkwebsite altijd eerst, met "(merkwebsite)". Daarna de aanbieders in vaste volgorde (geen sortering op prijs; we tonen geen winkelprijzen).
- Elke rij is één link (hele rij tikbaar, ≥ 48 px hoog) naar de productpagina van die winkel, `rel="noopener"`, geen affiliate-parameters (A8.2).
- Status als tekst: "Op voorraad" (positive), "Niet op voorraad" (content.tertiary). Winkels zonder voorraad blijven zichtbaar maar onderaan, zonder link-accent.
- De lijst volgt de heren/dames-keuze (A2.6); de regel onderaan noemt welke.
- Landkeuze: segmented control NL/BE/DE (§8.5). Alle drie landen staan in de HTML.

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

### 8.15 Zoekveld (`SearchField`)
- Hoogte 48, radius 8, rand `border.control`, vergrootglas links, wisknop rechts (44 px).
- ARIA combobox-patroon (listbox met suggesties) als JavaScript geladen is; anders een gewoon formulier (`GET /{lang}/{zoeken|search}?q=`).
- Suggestierij: thumb 40 px, naam, merk; gearchiveerd met "Niet meer verkrijgbaar" in caption.

### 8.16 Sectienavigatie (`SectionNav`)
- Sticky onder de header, 44 px, horizontaal scrollend: Overzicht · Winkels · Reviews · Alternatieven · Specs. Ankers, geen JavaScript.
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
| Secundair | `background.secondary`, content.primary | "Vergelijk in tabel" |
| Tertiair / link | accentkleur, onderstreept | Links in tekst, "Lees review" |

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
| Maatkiezer en gewicht per maat | Klein: kiezen en onthouden; de gewichten per maat staan in de HTML |
| Zoeksuggesties | Ja: debounce, fetch, combobox |
| Taal- en landsuggestie | Klein |
| Eigen schoen in de vergelijking | Ja: zoeken, ophalen, localStorage |
Richtlijn: **< 30 KB** eigen JS (gecomprimeerd) bovenop het framework, ruim binnen ~100 KB per pagina.
