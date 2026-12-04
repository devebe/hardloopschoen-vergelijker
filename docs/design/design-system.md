# Design system

_UX, 1 december 2026 (bijgewerkt na D19, D21–D23; issue #30; PO-review en D27–D32). Status: **voorgesteld**; font en accentkleur zijn **besloten** ([ADR-0007](../decisions/0007-design-system.md), D21, D23); iconen besloten (D29). Tokens: [`tokens.json`](tokens.json). Issues #25, #30._

Gerelateerd: [informatiearchitectuur](information-architecture.md), schermspecs [detail](screens/detail.md), [zoeken](screens/search.md), [vergelijking](screens/compare.md), [Hoe we werken](screens/about.md), [privacy](screens/privacy.md), [jargonteksten](jargon.md), HTML-mocks in [`mockups/`](mockups/).

**Bijgewerkt na D34**: §8.31 `AiLabel` krijgt het **EU-basisicoon voor AI-inhoud** (definitief sinds 10 juni 2026, vrij te gebruiken), met bron, status en voorwaarden in §8.31.1; token `color.*.aiIcon`. De paginaregel op de detailpagina staat direct onder de tabbalk.

**Bijgewerkt na D35** (4 december 2026): §8.20 `AiPriceSearch` krijgt logo's waar de merkrichtlijnen dat toestaan: alleen ChatGPT (OpenAI-symbool); Claude en Perplexity blijven tekst. Onderzoek en bronnen in [`ai-logos.md`](ai-logos.md). §8.32 noemt het logo als aparte bron.

**Bijgewerkt na de PO-review (D27–D32)**
- **Meer Base Web-patronen**, per component benoemd in de tabel in §8.0.
- **Iconen van Base Web** als inline SVG (D29), §8.32. Licentiebestand mee in de repo.
- Nieuw: §8.27 `AppHeader` (verbergt bij omlaag scrollen, samen met de tabbalk), §8.28 `MenuDrawer`, §8.29 `Footer`, §8.31 `AiLabel` (D28), §8.33 `CountryPicker` (D27).
- Herzien: §8.5 `Segmented` (variant op de foto), §8.6 `StatTile` → **`StatList`** (lijst), §8.10 `AvailabilityStatus` (geen landtabs, D27), §8.11 `Banner`, §8.16 `SectionNav` → **`TabBar`**, §8.19 knoppen, §8.20 `AiPriceSearch` (primaire knop + Drawer/Modal), §8.24 `Sheet` → **`Layer`** (Drawer/Modal), §10 JS-budget.
- Nieuw token `dataL` (24/32) voor de kerncijferlijst.

**Bijgewerkt in issue #30**: §3.1 en §3.3 (accent besloten, contrastwaarden van D23), §8.8 `ComparisonTable` herzien, §8.14 en §8.15 aangevuld, §8.21 `SearchSuggestions`, §8.22 `ShoeRow`, §8.23 `InlineNotice`, §8.25 `DiffToggle`, §8.26 `Toc`.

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
- **Alleen in de mock-ups** staat een schakelaar Systeem / Licht / Donker in de gestippelde mockbalk, zodat de PO beide thema's kan bekijken. Techniek zonder JavaScript: drie radio's; `:root:has(#th-dark:checked)` krijgt de donkere tokens, en het `prefers-color-scheme: dark`-blok geldt alleen als `#th-light` niet gekozen is. Dit hoort niet op de site.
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
- **Primaire knop** volgt Base Web: zwart op licht, wit op donker (`background.inverse`). Het accent is geen knopkleur. Hooguit één primaire knop per scherm (detail: "Vind de beste prijs met je AI-assistent"; start: "Zoek").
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
| dataXL | 32/36 | 32/36 | 600, tnum | Grote losse cijfers (reserve; niet meer in de kerncijfers) |
| dataL | 24/32 | 24/32 | 600, tnum | Kerncijfers in de lijst (`StatList`) |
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
- **Iconen zijn geen tekens.** Chevron, sluiten, zoeken, menu en de rest zijn **Base Web-iconen als inline SVG** (§8.32). ↗ en ↓ mogen als teken, omdat ze in het font zitten.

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
- **Schaduw** alleen op lagen boven de pagina (popover, Drawer, Modal, de heren/dames-switch op de foto). In donker een rand in plaats van schaduw.

## 6. Beweging

- Duur 100 ms (hover), 200 ms (toggle, uitklappen), 300 ms (bottom sheet). Curve `cubic-bezier(0.2, 0.8, 0.4, 1)`.
- Geen animatie die informatie draagt. Bij `prefers-reduced-motion: reduce` alle duraties op 0.
- Geen animatie van cijfers (geen "optellen"). Een waarde wisselt direct.

## 7. Toegankelijkheid (WCAG 2.2 AA)

- **Tikdoelen ≥ 44 × 44 px** (strenger dan de AA-eis van 24 px). Een klein "?"-icoon van 16 px krijgt een tikvlak van 44 px.
- **Focus**: `:focus-visible` met een ring van 2 px in de accentkleur, offset 2 px. Nooit `outline: none` zonder vervanging. Sticky header en tabbalk mogen focus niet bedekken (2.4.11): `scroll-padding-top` = zichtbare header + tabbalk + 8 px (108 px, of 52 px als de header verborgen is; §8.27). Komt de focus in de verborgen header (Shift+Tab, skiplink), dan komt de header terug.
- **Skiplink** "Naar de inhoud" als eerste element.
- **Taal**: `<html lang="nl">` of `"en"`; citaten in een andere taal krijgen `lang="es"`, `lang="pl"` enz.
- **Koppen** in logische volgorde (één H1). Elke sectie is een `<section>` met een H2.
- **Tabellen** zijn echte `<table>`'s met `<th scope>`; geen div-tabellen.
- **Bereikbalk** is `aria-hidden`; de tekst ernaast draagt de informatie, met een volledige toegankelijke naam: "Demping: 8 tot 10 van 10, gebaseerd op 3 bronnen".
- **Zoom tot 200 %** en tekstafstand (1.4.12) zonder afsnijden: geen vaste hoogtes op tekstcontainers.
- **Bewegingsvoorkeur** en **contrastvoorkeur** respecteren (`prefers-contrast: more`: border.subtle krijgt de waarde van border.control).

## 8. Componenten

Per component: doel, anatomie, gedrag, toegankelijkheid. Namen zijn voorstellen voor frontend.

### 8.0 Componenten en het Base Web-patroon dat ze volgen
Base Web is een referentie, geen dependency (ADR-0007). We nemen het **patroon** over (anatomie, maten, gedrag, toegankelijkheid) en bouwen het als lichte HTML + CSS met onze tokens. Waar we afwijken, staat waarom.

| Component (§) | Base Web-patroon | Afwijking en reden |
|---|---|---|
| `AppHeader` (8.27) | **App Nav Bar** (titel, hoofdmenu-items, mobiel menu) | Mobiel: zoekicoon naast het menu (zoeken blijft buiten het menu, D31). Verbergt bij omlaag scrollen (D32) |
| `MenuDrawer` (8.28) | **Drawer** (`anchor=right`) met **List Item**s; taal en land als **Segmented Control** | – |
| `Footer` (8.29) | Geen Base Web-component; opgebouwd uit **Link**, **Segmented Control** en typografie | – |
| `TabBar` (8.16) | **Tabs** (visueel: label, onderlijn 2 px voor het actieve item, horizontaal scrollend) | Ankernavigatie in plaats van panelen: alle inhoud blijft op de pagina (Ctrl+F, zonder JS). Daarom `<nav>` met links, geen `role="tablist"` |
| `Layer` (8.24) | **Drawer** (`anchor=bottom`, mobiel) en **Modal** (vanaf 600 px) | Zonder JS valt de laag terug op het `popover`-attribuut |
| `AiPriceSearch` (8.20) | **Button** `kind=primary` + **Drawer/Modal** + **List Item** per assistent + **Accordion** "Vraag bekijken" | – |
| `CountryPicker` (8.33) | **Drawer/Modal** met **Radio Group** als **List Item**s | – |
| `Segmented` (8.5) | **Segmented Control** | Variant "op de foto" met eigen achtergrond en schaduw |
| `Button` (8.19) | **Button**: `primary`, `secondary`, `tertiary`; maat `default` (48) en `compact` (44) | Compact is bij ons 44 px, niet 36 (tikdoel ≥ 44) |
| `Tag` (8.7) | **Tag** `kind=neutral`, `variant=outlined`, niet sluitbaar | Niet klikbaar; daarom met veldnaam ervoor |
| `StatList` (8.6) | **List Item** (label links, waarde als `endEnhancer` rechts) | Waarde in `dataL` en bronlabel onder de waarde |
| `AlternativeCard` (8.14) | **List Item** met artwork (thumb) op mobiel; drie kolommen op desktop | Geen kaartrand of schaduw |
| `ShoeRow` (8.22) | **List Item** met artwork, hele rij is een link | – |
| `SearchField` (8.15) | **Input** met `startEnhancer` (zoekicoon) en `clearable` | – |
| `SearchSuggestions` (8.21) | **Combobox** / **Menu** (listbox) | – |
| `Banner` (8.11) | **Banner** (`hierarchy=low`, `kind=info`) met actieknoppen en sluitknop | Kleur: `background.secondary` + accentrand links in plaats van een blauw vlak (rust) |
| `InlineNotice` (8.23) | **Notification** (`kind=info`, inline) | Geen icoon, geen sluitknop |
| `Disclosure` (8.17) | **Accordion** (één paneel) | `<details>` zonder JS |
| `Explain` (8.13) | **Popover** op desktop, **Drawer** op mobiel | – |
| `SizePicker` (8.12) | **Drawer/Modal** met **Segmented Control** (EU/US/UK) en een raster van **Button**s | – |
| `ComparisonTable` (8.8) | **Table** (semantisch: `TableBuilder`-anatomie) | Labelregel op mobiel, sticky kolom (compare.md §4) |
| Tabellen "Wat is nieuw", Specs | **Table** (semantisch) | – |
| `DiffToggle` (8.25) | **Checkbox** | – |
| `Toc` (8.26) | **Side Navigation** op desktop, **List Item**s op mobiel | – |
| `Skeleton` (8.18) | **Skeleton** | Zonder animatie |
| `RangeValue` (8.1) | Geen gelijke; verwant aan **Progress Bar** met `steps` | Toont een bereik (min–max) in plaats van voortgang |
| `Quote` (8.9), `AiLabel` (8.31), `AvailabilityStatus` (8.10) | Geen Base Web-component; opgebouwd uit typografie en **Link** | – |
| Iconen (8.32) | **Icon**-set van Base Web | Twee eigen iconen in dezelfde stijl (help, kopiëren) |

### 8.1 Bereik (`RangeValue`)
Geen Base Web-component; verwant aan **Progress Bar** met `steps`.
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
Base Web **Segmented Control**. Voor heren/dames, EU/US/UK, land (NL/BE/DE in menu en footer) en taal (NL/EN).
- Een `fieldset` met radio's, zichtbaar als aaneengesloten segmenten van 44 px hoog, rand `border.control`, radius 8, achtergrond `background.primary`.
- Geselecteerd: achtergrond `background.inverse`, tekst `content.inverse` (Base Web-stijl), geen accent nodig. Focus: focusring om het segment.
- Werkt zonder JavaScript: de pagina bevat de waarden voor alle opties; CSS toont de juiste (`:has(input[value="dames"]:checked)`). JavaScript onthoudt alleen de keuze (localStorage).
- Is er maar één optie (alleen heren), dan geen control maar een statisch label "Heren".
- **Variant "op de foto"** (heren/dames op de detailpagina): absoluut rechtsboven in het fotovlak, 8 px van de rand. Eigen achtergrond `background.primary` en `elevation.overlay` (de control ligt boven de foto). Rand in `content.tertiary` in plaats van `border.control`: `#6B6B6B` haalt 4,8:1 tegen het lichte fotovlak `#F3F3F3`, `border.control` maar 2,9:1. In donker valt de control vanzelf op: de achtergrond `#121212` op het fotovlak `#E6E6E6` is ca. 15:1. Het geselecteerde segment (`background.inverse`) contrasteert in beide thema's sterk met het segment ernaast (WCAG 1.4.11).
- **Variant taal**: twee links (`<a lang="en">`), het huidige item met `aria-current="true"`. Taal wisselen is navigeren, geen formulierkeuze.

### 8.6 Kerncijferlijst (`StatList`, vervangt `StatTile`)
Base Web **List Item**: label links, waarde rechts. Op verzoek van de PO een lijst in plaats van een 2 × 2-raster.
```
Demping (?)                                  8–10 /10    ← label 16/24 500 + Explain · dataL + dataUnit
░░░░░░░███                                  3 bronnen    ← RangeValue-balk (max 160 px) · SourceLabel
──────────────────────────────────────────────────────    border.subtle
Gewicht (?)                                   ≈ 295 g
                          schatting · heren EU 42 ⌄      ← EstimateLabel als knop (maatkiezer)
```
- `<ul>` met één `<li>` per cijfer; grid `1fr auto` met gebieden `naam waarde / balk bron`. Rij min. 64 px; padding 12 boven en onder; lijnen `border.subtle`, ook boven de eerste rij.
- **Waarde** rechts uitgelijnd in `dataL` (24/32, 600, tnum), zodat de cijfers onder elkaar staan. Eenheid of "/10" in `dataUnit`, content.secondary.
- **Balk** alleen bij subjectieve kenmerken. **Bron- of schattingslabel** rechts onder de waarde (§8.2, §8.4).
- Toegankelijke tekst per rij: "Demping: 8 tot 10 van 10, gebaseerd op 3 bronnen". De balk is `aria-hidden`.
- Lange namen breken op de naamkolom; de waardekolom krimpt niet (`white-space: nowrap`).
- Desktop: zelfde lijst, in de rechterkolom van het overzicht (detail §5.2).

### 8.7 Labels (`Tag`)
Base Web **Tag** (`kind=neutral`, `variant=outlined`, niet sluitbaar). Voor gebruik (en later ondergrond). Niet-interactief.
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
- **Eigen schoen** als laatste kolom, kop "Mijn schoen" (of "Gedeelde schoen" via `?mine=`), "Niet meer verkrijgbaar" indien archief, één knop "Wijzig" (opent de `Layer`, §8.24). Geen score.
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
Vertaald met AI, gecontroleerd door een mens:  ← AiLabel (§8.31) als voorvoegsel
"De demping is heel ruim…"                     ← bodyS, content.secondary
Lees review ↗
```
- Volgorde: **origineel eerst** (het is een citaat), vertaling eronder met het AI-label als voorvoegsel ("Vertaald met AI, gecontroleerd door een mens:" / "Translated with AI, checked by a person:"), zodat hij nooit voor de woorden van de reviewer wordt aangezien en meteen duidelijk is hoe hij tot stand kwam (D28). Taal van het origineel achter de bronnaam ("Spaans", "Pools").
- Geen aanhalingstekens als decoratie in groot formaat; gewone typografische aanhalingstekens.
- `<blockquote cite="…">` met `<figcaption>`.
- Video-link alleen als er een video is (`related_video_url`).

### 8.10 Beschikbaarheidsregel (`AvailabilityStatus`)
Doel: "Kan ik hem kopen?" in één oogopslag (brief: prioriteit; D19). **Vervangt de winkellijst** (`AvailabilityList`): in de MVP controleren we alleen de merkwebsite.
```
Beschikbaarheid in Nederland, op basis van je locatie. wijzig   ← bodyS, content.secondary; "wijzig" = tertiaire knop
● Op voorraad bij Nike ↗                                        ← label 16/24 500, link
Heren · Adviesprijs € 160 · gecontroleerd op 1 dec. 2026        ← bodyS, content.secondary
```
- **Land (D27): geen tabs.** De eerste regel zegt voor welk land de status geldt en waar dat land vandaan komt ("op basis van je locatie", "zoals je hebt gekozen", of niets bij de standaard NL); teksten in [detail §3.2](screens/detail.md). "wijzig" opent de `CountryPicker` (§8.33). Het land bepaalt de status, de adviesprijs en het land in de AI-vraag (§8.20). Alle 3 × 2 combinaties (land × heren/dames) staan in de HTML; CSS toont de juiste.
- **Statusregel**: punt van 8 px (`aria-hidden`) + tekst. De tekst is altijd de drager (WCAG 1.4.1).
  | Status (per land × gender) | NL | EN | Kleur punt |
  |---|---|---|---|
  | Op voorraad | Op voorraad bij Nike ↗ | In stock at Nike ↗ | positive |
  | Nu niet op voorraad (A8.3) | Nu niet op voorraad bij Nike ↗ | Currently out of stock at Nike ↗ | warning |
  | Merk verkoopt niet in dit land | Niet op de website van Nike voor BE | Not on Nike's website for Belgium | content.tertiary |
  | Onbekend (laatste controle > 48 uur) | Beschikbaarheid onbekend · laatste controle 3 dagen geleden | Availability unknown · last checked 3 days ago | warning |
  | Niet meer verkrijgbaar | Geen regel; de `Banner` (status, §8.11) vervangt het hele blok | idem | – |
- **Link** "bij Nike ↗" gaat naar de productpagina van het merk voor dat land en die gender (`rel="noopener"`, geen affiliate-parameters, hetzelfde tabblad). Tikvlak ≥ 44 px hoog. Toegankelijke naam: "Op voorraad bij Nike in Nederland, heren (opent externe site)".
- **Tweede regel**: de gekozen gender, de adviesprijs (volgt de switch als de prijs per gender verschilt, D22) en "gecontroleerd op {datum}" (EN "checked on {date}"): datum van de laatste geslaagde controle van de merkwebsite, in de paginataal. Vandaag of gisteren mag als woord. Geen prijs bekend: gender en datum.
- Bij "Nu niet op voorraad" een extra zin in `bodyS`: "Andere winkels kunnen hem nog hebben." (EN "Other shops may still have it."), direct boven de AI-knop.
- Direct onder het blok: de AI-knop (§8.20), behalve bij "niet meer verkrijgbaar".

### 8.11 Banner (`Banner`, was `StatusNotice`)
Base Web **Banner** (`hierarchy=low`, `kind=info`). Twee gebruiken:
1. **Status van de schoen** ("niet meer verkrijgbaar"), onder de H1. Rand links in content.primary. Geen sluitknop, geen actie.
2. **Taalbanner bij het eerste bezoek** (IA §7), direct onder de header, boven de inhoud. Rand links in accent. Tekst in de **doeltaal** (de taal van de browser), met twee acties: de doeltaal als secundaire knop ("English" / "Nederlands") en "Blijf in het Nederlands" / "Stay in English". Sluitknop ✕ rechtsboven (44 px, naam "Sluiten"/"Close"). Na een keuze of sluiten niet meer tonen (localStorage). `role="region"` met `aria-label` ("Taalkeuze"), en `lang` van de doeltaal op de tekst.
- Anatomie: volle breedte binnen de marges, `background.secondary`, radius 8, padding 12 × 16, een **4 px-rand links**. Tekst `bodyS`, eventuele kop `label`. Actieknoppen compact (44 px), op `background.primary`.
- Geen landbanner meer: het land wordt afgeleid en in de pagina bevestigd (D27, §8.10).
- De taalbanner duwt de inhoud omlaag (geen overlay). **Zonder CLS**: de banner staat in de vooraf gerenderde HTML met `hidden`; een klein inline script in de `<head>` (vóór de eerste weergave) vergelijkt browsertaal en paginataal, kijkt in localStorage en zet zo nodig een klasse op `<html>` die de banner toont. Zo staat hij er vanaf de eerste weergave en verschuift er daarna niets.

### 8.12 Maatkiezer (`SizePicker`)
- Een `Layer` (§8.24): Drawer op mobiel, Modal vanaf 600 px.
- Inhoud: segmented EU/US/UK, daaronder een raster van maatknoppen (44 × 44, 5 per rij), alleen maten binnen het maatbereik van de schoen.
- Gekozen maat wordt onthouden (localStorage) en geldt op alle pagina's.

### 8.13 Uitlegknop jargon (`Explain`)
- Het help-icoon (§8.32, 20 px, content.tertiary) in een tikvlak van 44 px, naast de kenmerknaam. Toegankelijke naam: "Uitleg: Demping".
- Opent een `Layer` (§8.24; zonder JS via het `popover`-attribuut) met de korte en lange uitleg uit `jargon.md`: Drawer op mobiel, Modal vanaf 600 px.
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
- Met JavaScript: ARIA-combobox met `SearchSuggestions` (§8.21). Zonder JS: een gewoon formulier (`GET /{lang}/{zoeken|search}?q=`); de statische resultatenpagina verwijst dan naar de pagina "Alle schoenen" (D30, [search.md §4.6](screens/search.md)).
- Base Web **Input** met `startEnhancer` (icoon `search`) en `clearable` (icoon `delete`).
- Mobiel buiten de startpagina: de zoekknop in de header opent een zoekscherm over de volle breedte (`Layer`, Modal in volle grootte).

### 8.16 Tabbalk (`TabBar`, was `SectionNav`)
Base Web **Tabs**, visueel; functioneel een ankernavigatie (§8.0).
- Plek: op de detailpagina **direct onder de titel en de foto** (PO-review). Items in de volgorde van de pagina: **Overzicht · Lijkt op · Reviews · Nieuw** (alleen met voorganger) **· Specs**. EN: Overview · Similar · Reviews · New · Specs.
- 44 px hoog, volle breedte (tot de schermrand op mobiel), achtergrond `background.primary`, lijn `border.subtle` onder. Items `label` (14/500), padding 0 × 12, content.secondary; het actieve item content.primary met een lijn van 2 px onder (inset). Horizontaal scrollend als het niet past (320 px), zonder zichtbare scrollbalk.
- `<nav aria-label="Op deze pagina">` met `<a href="#…">`. Met JS volgt het actieve item de scrollpositie (`aria-current="location"`); zonder JS geen actief item.
- **Sticky** met `top: var(--nav-h)`: 56 px als de header zichtbaar is, 0 als hij verborgen is (§8.27). Desktop: altijd 56 px.

### 8.17 Uitklapper (`Disclosure`)
Base Web **Accordion** (één paneel per uitklapper).
- `<details>`/`<summary>`, summary min. 44 px hoog, chevron-down (Base Web) rechts die 180° draait (200 ms).

### 8.18 Laadstatus (`Skeleton`)
- Alleen voor delen die client-side laden (zoeksuggesties, kolom "mijn schoen"). Grijze blokken in `background.secondary` met de maat van de echte inhoud; geen shimmer-animatie (rust, en reduced motion).
- Vooraf gerenderde inhoud heeft geen laadstatus.

### 8.19 Knoppen en links
Base Web **Button** (`kind`) en **Link**.
| Variant | Stijl | Gebruik |
|---|---|---|
| Primair (`kind=primary`) | `background.inverse`, `content.inverse`, radius 8, hoogte 48 | Hooguit één per scherm: "Vind de beste prijs met je AI-assistent" (detail), "Zoek" (start) |
| Secundair (`kind=secondary`) | `background.secondary`, content.primary | "Vergelijk in tabel", "Vraag kopiëren", "Voeg mijn schoen toe", acties in de banner |
| Tertiair (`kind=tertiary`) | geen achtergrond, accentkleur, onderstreept | "wijzig" (land), "Wijzig" (mijn schoen), "Wel op voorraad in DE" |
| Link | accentkleur, onderstreept | Links in tekst, "Lees review" |
| Icoonknop | geen achtergrond, content.primary, 44 × 44, icoon 24 | Zoeken en menu in de header, ✕ in lagen |
- Maten: `default` 48 px, `compact` 44 px (Base Web compact is 36; wij houden 44 voor het tikdoel).
- Een knop die een laag opent, krijgt geen chevron; een knop die iets uitklapt in de pagina wel.

### 8.20 AI-prijszoeker (`AiPriceSearch`)
Doel: "Waar koop ik hem het voordeligst?" zonder dat wij winkels scrapen (D19). De bezoeker krijgt een kant-en-klare vraag voor de AI-assistent van zijn keuze.

**PO-review**: een **primaire knop** die een **Drawer (mobiel) of Modal (vanaf 600 px)** opent (`Layer`, §8.24). Niet meer in de pagina uitklappen.
```
[      Vind de beste prijs met je AI-assistent      ]     ← primaire knop, 48 px, volle breedte (mobiel)

┌───────────────────────────────────────────────┐
│ Vind de beste prijs met je AI-assistent     ✕ │         ← titel headingL, sluitknop 44
│ Je vraagt naar: Vomero 18 · Heren · EU 42 ⌄ · │         ← bodyS; maat is een knop (maatkiezer)
│ Nederland                                     │
│ ───────────────────────────────────────────── │
│ (◎) ChatGPT                Openen met vraag ↗ │         ← List Item 56 px, hele rij is link; (◎) = OpenAI-logo 24 px
│     Claude                 Openen met vraag ↗ │         ← logovak leeg: geen toestemming (D35)
│     Perplexity             Openen met vraag ↗ │         ← logovak leeg: geen toestemming (D35)
│ ───────────────────────────────────────────── │
│ [⧉ Vraag kopiëren]  voor een andere assistent │         ← secundaire knop, compact (JS)
│ Vraag bekijken                              ⌄ │         ← Accordion: textarea readonly
│ Je verlaat deze site. De vraag gaat alleen    │
│ naar de assistent die je kiest; wij sturen    │
│ niets door en verdienen er niets aan. …       │
│ Het OpenAI-logo is een merk van OpenAI. Geen  │
│ van deze bedrijven sponsort of steunt         │
│ Comparun.                                     │         ← caption, content.secondary
└───────────────────────────────────────────────┘
```
- **Knoptekst** = titel van de laag: NL "Vind de beste prijs met je AI-assistent", EN "Find the best price with your AI assistant". Geen chevron (het is een laag, geen uitklapper).
- **Velden in de vraag** (zichtbaar bovenaan de laag, zodat de bezoeker weet wat hij deelt): schoen + versie, heren/dames, maat (EU), land. De maat komt uit de maatkiezer (§8.12; die opent als tweede laag erboven); zonder keuze de standaardmaat (heren EU 42, dames EU 39, D22). Het land volgt §8.10, heren/dames de switch.
- **Assistenten**: alfabetisch (ChatGPT, Claude, Perplexity), naam als tekst. **Logo's (D35)**: alleen waar de merkrichtlijnen van het bedrijf dat toestaan; onderzoek, citaten en bronnen in [`ai-logos.md`](ai-logos.md) (geraadpleegd 4 december 2026). Uitkomst:
  | Assistent | Logo | Waarom |
  |---|---|---|
  | ChatGPT | **Ja**: OpenAI-symbool (Blossom), monochroom | De richtlijnen van OpenAI geven derden toestemming binnen de regels (https://openai.com/brand/) |
  | Claude | Nee, naam als tekst | Anthropic staat logogebruik alleen toe met toestemming vooraf (https://www.anthropic.com/legal/trademark-guidelines) |
  | Perplexity | Nee, naam als tekst | Geen regels voor derden; de voorwaarden vragen schriftelijke toestemming (https://www.perplexity.ai/hub/legal/terms-of-service) |
- **Rij met logo** (Base Web List Item met `artwork`):
  - **Logovak** vooraan in elke rij: 24 × 24 px (`size.iconL`), daarna 12 px (`space.3`) tot de naam. Rijen zonder logo houden het vak leeg, zodat de drie namen op één lijn beginnen. Geen cirkel, kader of achtergrond om het logo (OpenAI: niet wijzigen, geen elementen toevoegen).
  - **Thema's**: licht thema de **zwarte** Blossom op `background.layer` (`#FFFFFF`, 21:1); donker thema de **witte** Blossom op `#1E1E1E` (ca. 16,7:1). Altijd de geleverde zwarte en witte variant, nooit een eigen `fill` of `currentColor`. Wisselen met `prefers-color-scheme` (twee symbolen in de sprite, één zichtbaar). `prefers-contrast: more`: geen wijziging nodig.
  - **Toegankelijke naam**: het logo is decoratief (`aria-hidden="true"`, geen `alt`/`title`); de naam in tekst draagt de betekenis. De link heet dus nog steeds "ChatGPT, Openen met vraag (opent externe site met ingevulde vraag)". Het logo staat nooit zonder de naam.
  - **Focus**: ongewijzigd: de focusring (2 px accent, offset 2) staat om de hele rij, niet om het logo. Tikdoel = de hele rij (56 px hoog).
  - **Hover/actief**: het logo verandert niet (geen kleur, geen schaal); alleen de rij reageert zoals een List Item.
  - **Bestand**: lokaal, inline in de SVG-sprite (§8.32), symbolen `logo-openai-black` en `logo-openai-white`, paden en viewBox ongewijzigd uit het officiële pakket ("Download logos" op https://openai.com/brand/). Nooit laden van de servers van OpenAI (privacy). Bron en downloaddatum in een README naast de bestanden.
  - **Alleen hier**: het logo staat alleen in deze laag. Niet op de primaire knop, in de header, footer, op "Hoe we werken" of in `og:image` (OpenAI: niet prominenter dan ons eigen merk).
  - **Eigendom en geen steun**: zolang er een logo staat, sluit de uitlegregel af met NL "Het OpenAI-logo is een merk van OpenAI. Geen van deze bedrijven sponsort of steunt Comparun." / EN "The OpenAI logo is a trademark of OpenAI. None of these companies sponsors or endorses Comparun."
  - **Uitzetbaar**: per assistent één veld (`logo: null | symbool-id`). OpenAI kan de toestemming intrekken; Anthropic of Perplexity kunnen er later een geven. Zonder logo's vervalt het logovak in alle rijen en de eigendomszin.
  - **Open bij de PO**: één logo tussen twee namen maakt de lijst minder neutraal. Advies UX: geen logo's tot alle drie mogen (zie [`ai-logos.md` §5](ai-logos.md#5-open-vraag-voor-de-po)).
- Per assistent een link met de vraag vooraf ingevuld:
  | Assistent | URL-patroon | Status |
  |---|---|---|
  | ChatGPT | `https://chatgpt.com/?q={vraag}` | Wordt breed gebruikt; **te verifiëren door frontend** (vult in, verstuurt mogelijk direct) |
  | Claude | `https://claude.ai/new?q={vraag}` | **Te verifiëren door frontend**: er zijn meldingen dat `?q=` sinds eind 2025 niet meer werkt. Werkt het niet, dan wordt de rij "Claude · Vraag kopiëren en openen ↗": kopieert de vraag (JS) en opent `https://claude.ai/new` |
  | Perplexity | `https://www.perplexity.ai/search?q={vraag}` | **Te verifiëren door frontend** (start direct een zoekopdracht) |
  `{vraag}` is de prompt met `encodeURIComponent`. Houd de volledige URL onder 2.000 tekens. Elke link: `rel="noopener noreferrer"` (de assistent ziet niet van welke pagina je komt), hetzelfde tabblad, ↗ met verborgen tekst "(opent externe site met ingevulde vraag)".
- **Vraag kopiëren**: met JS een knop (`navigator.clipboard.writeText`), daarna 2 s de tekst "Gekopieerd" in een `aria-live="polite"`-regio. Zonder JS: de vraag staat in een `<textarea readonly>` (in "Vraag bekijken"), selecteerbaar en kopieerbaar; de knop wordt niet getoond.
- **Zonder JavaScript**: de server rendert de links voor alle 6 combinaties (3 landen × heren/dames) met de standaardmaat; CSS toont de juiste combinatie (zelfde patroon als de toggles). Met JS werkt één set links mee met maat, land en gender.
- **Privacy** (constitution, AVG): de vraag bevat geen persoonsgegevens, alleen schoen, gender, maat en land. Wij loggen niet welke assistent iemand kiest. Geen tracking-parameters in de URL's.
- **Prompttekst**: zie [`screens/detail.md` §3.2.2](screens/detail.md#322-prompttekst-ai-prijszoeker) (EN + NL, sjabloon met velden).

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
- **Niet kiesbaar** (in de `Layer` voor mijn schoen): "Staat al in de tabel", `aria-disabled="true"`, tekst content.secondary.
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
- Verschil met `Banner` (§8.11): die gaat over de schoen (archief) of een voorstel (taal); `InlineNotice` gaat over de zoekopdracht zelf.
- Verschijnt hij na een actie, dan `role="status"`.

### 8.24 Laag (`Layer`: Drawer en Modal, was `Sheet`)
Base Web **Drawer** en **Modal**. Eén component met twee verschijningen. Gebruikt voor: AI-prijszoeker (§8.20), land (§8.33), maat (§8.12), jargon (§8.13), mijn schoen kiezen (compare.md §5), het zoekscherm op mobiel (§8.15). Het menu (§8.28) is een Drawer vanaf rechts.
- **Mobiel (< 600 px)**: Drawer vanaf de onderkant, volle breedte, radius 12 alleen boven, max. `90dvh`, eigen scroll. **Vanaf 600 px**: Modal, gecentreerd, max. 480 px breed, radius 12, max. `80dvh`.
- Kop: titel (`headingL`) links, icoonknop ✕ rechts (44 px, "Sluiten"), samen min. 56 px hoog. Padding 16 (mobiel) of 24.
- Achtergrond `background.primary` met `elevation.overlay` (licht), `background.secondary` met rand (donker). Backdrop `rgba(0,0,0,.32)`.
- Sluiten: ✕, Esc, tikken op de backdrop. Geen veeggebaar nodig (en nooit als enige manier).
- Focus: bij openen naar de titel of het eerste veld; bij sluiten terug naar de knop die hem opende. Beweging 300 ms (Drawer schuift in, Modal vervaagt in); 0 bij reduced motion.
- **Techniek**: met JS een `<dialog>` met `showModal()` (modaal: focus blijft in de laag, achtergrond inert). Zonder JS opent dezelfde knop de laag via het `popover`-attribuut (`popovertarget`): open, Esc en tikken ernaast werken, maar de laag is niet modaal. Frontend kiest de exacte markup (let op: een `<dialog>` die als popover opent, toont de UA niet altijd; test dit, of gebruik `<div popover role="dialog">` als basis en een klein script voor het modale gedrag). Eén gedeeld script voor alle lagen (ca. 0,5 KB).
- Een laag kan een tweede laag openen (AI-prijszoeker → maat). De tweede ligt erboven; sluiten brengt je terug in de eerste.

### 8.25 Alleen verschillen (`DiffToggle`)
- Een echte checkbox met label "Alleen verschillen" / "Only differences", tikvlak 44 px, `accent-color` = `background.inverse` (zelfde taal als de segmented control).
- Werkt zonder JS: `body:has(#diff:checked) tr.same { display: none }`. Met JS wordt `same` opnieuw berekend als er een kolom bijkomt.
- Is een hele groep gelijk, dan blijft de groepskop staan met "Geen verschillen in deze groep."
- Live-regio meldt hoeveel rijen verborgen zijn.

### 8.26 Inhoudsopgave (`Toc`)
Voor lange tekstpagina's ("Hoe we werken").
- `<nav aria-label="Op deze pagina">` met een `<ul>` van ankerlinks, `label`, rijen van 44 px met `border.subtle` ertussen en chevron-right (Base Web, 20 px, content.tertiary) rechts. Mobiel: Base Web **List Item**s.
- Desktop: Base Web **Side Navigation**: sticky links naast de tekst (`top: 80px`), zonder lijnen, links in content.secondary, rijen 36 px (tikdoelen gelden niet voor muis; toetsenbordfocus blijft zichtbaar).
- Ankers met `scroll-padding-top` (§7) zodat de kop niet onder de header verdwijnt.

### 8.27 Header (`AppHeader`)
Base Web **App Nav Bar**. Op elke pagina (D31, D32).
```
Mobiel (< 1136 px)
┌─────────────────────────────────────────┐
│ Comparun                      [🔍] [☰]  │  56 px; op de startpagina zonder 🔍
└─────────────────────────────────────────┘
Desktop (≥ 1136 px)
┌──────────────────────────────────────────────────────────────────────────────┐
│ Comparun   Alle schoenen   Hoe we werken      [🔍 Zoek een schoen…  ] [NL|EN] │
└──────────────────────────────────────────────────────────────────────────────┘
```
- **Woordmerk** "Comparun" links: tekst, 18/24, 600, content.primary, link naar de startpagina in de paginataal. Geen logo-afbeelding (D24; geen extra bestand).
- **Mobiel rechts**: icoonknop **zoeken** (Base Web `search`, 24 px) en icoonknop **menu** (Base Web `menu`, 24 px), elk 44 × 44. Zoeken opent het zoekscherm (§8.15); menu opent de `MenuDrawer` (§8.28). Toegankelijke namen: "Zoeken", "Menu" (de menuknop krijgt `aria-expanded` en `aria-controls`). Op de startpagina geen zoekknop: het veld staat al in beeld.
- **Desktop**: hoofdmenu-items naast het woordmerk ("Alle schoenen", "Hoe we werken"; later "Mijn schoen"), `label` 14/500, content.secondary; het item van de huidige pagina content.primary met een lijn van 2 px onder (`aria-current="page"`). Rechts het **zoekveld** (§8.15, 320–360 px; niet op de startpagina) en de **taal** als `Segmented` met twee links (NL | EN, §8.5). Geen menuknop. Het land staat op desktop bij de beschikbaarheid ("wijzig") en in de footer.
- Achtergrond `background.primary`, lijn `border.subtle` onder. `<header>` met daarin `<nav aria-label="Hoofdmenu">`.
- **Verbergen bij scrollen** (D32, alleen < 1136 px):
  | Gebeurtenis | Header | Tabbalk (detail) |
  |---|---|---|
  | Bovenaan (scrollY < 56) | zichtbaar | in de flow |
  | Omlaag scrollen, ≥ 8 px sinds de laatste wissel | weg: `transform: translateY(-100%)` | `top: 0` |
  | Omhoog scrollen, ≥ 8 px | terug: `translateY(0)` | `top: 56px` |
  | Tik op een tab (springt omlaag) | weg, vóór de sprong | `top: 0` |
  | Focus komt in de header (Shift+Tab, skiplink) | terug | `top: 56px` |
  | Menu, zoekscherm of andere laag open | blijft zoals hij is; de laag ligt erboven | – |
  | Desktop (≥ 1136 px), `prefers-reduced-motion` | Desktop: nooit weg. Reduced motion: wel weg, maar zonder animatie | – |
- **Samenspel met de tabbalk** (detail): één CSS-variabele `--nav-h` op `<html>` (56 px of 0) stuurt drie dingen tegelijk: de `transform` van de header, de `top` van de sticky tabbalk en de `scroll-padding-top` (`calc(var(--nav-h) + 44px + 8px)`). Een klein script zet alleen `data-nav="hidden"` op `<html>`; CSS doet de rest. Header (`transform`) en tabbalk (`top`) krijgen dezelfde overgang (200 ms, `motion.easing.standard`), zodat ze als één blok bewegen. Zolang de tabbalk nog in de flow staat (boven de vouw), heeft zijn `top` geen effect: hij schuift dus niet over de foto.
  - Waarom niet één sticky blok (header + tabbalk in één container)? De tabbalk staat onder de foto (PO-review); hij kan pas plakken als hij de bovenkant bereikt. Twee sticky lagen met één gedeelde variabele is de eenvoudigste vorm die dat toelaat.
  - Zonder JS: de header blijft gewoon sticky en zichtbaar; de tabbalk plakt op 56 px. Alles werkt; je verliest alleen 56 px leesruimte.
- Script: `scroll`-listener met `{passive: true}`, één vergelijking per event, geen layout lezen behalve `scrollY` (ca. 0,4 KB). Negatieve `scrollY` (rubber band op iOS) telt als "bovenaan".

### 8.28 Menu (`MenuDrawer`)
Base Web **Drawer** (`anchor=right`) met **List Item**s. Alleen mobiel en tablet (< 1136 px). D31.
```
┌──────────────────────────────┐
│ Menu                       ✕ │   titel headingL + sluitknop 44
│ ──────────────────────────── │
│ Alle schoenen              › │   List Item 56 px, link, chevron-right
│ Hoe we werken              › │
│ (later: Mijn schoen)         │
│                              │
│              …               │   ruimte
│ Taal                         │   label, content.secondary
│ [■ Nederlands | English ]    │   Segmented (links)
│ Land                         │
│ [■ NL | BE | DE ]            │   Segmented (radio's)
│ Het land bepaalt de          │   caption
│ beschikbaarheid en de        │
│ adviesprijs.                 │
└──────────────────────────────┘
```
- Breedte `min(320px, 85vw)`, volle hoogte, vanaf rechts (de knop staat rechts). Achtergrond en backdrop als `Layer` (§8.24).
- Bovenaan de navigatie (`<nav aria-label="Hoofdmenu">`); **taal en land onderaan**, met ruimte ertussen (`margin-top: auto`), zodat de navigatie voorop staat. Taal als links in de eigen taal ("Nederlands", "English") met `lang`; land als radio's (NL/BE/DE).
- De huidige pagina in het menu: `aria-current="page"` en content.primary in 600.
- Zoeken staat **niet** in het menu (D31): het heeft een eigen knop.
- Zonder JS: opent via `popover`; taal werkt (links), land werkt alleen op pagina's die het land tonen (CSS), en is anders verborgen (zie §8.33).

### 8.29 Footer (`Footer`)
Geen Base Web-component; opgebouwd uit **Link**, **Segmented Control** en typografie. Op elke pagina (D32).
```
Comparun                                             ← 16/24 600
Alle schoenen   Hoe we werken   Zo gebruiken we AI   Privacy     ← links, 44 px
Comparun is een hobbyproject. Geen advertenties, geen affiliatelinks.
Contact: [contactadres]
Specs en beschikbaarheid komen van de websites van Nike, Puma en Saucony;
scores uit geschreven reviews van 6 reviewsites. Laatste data-update: 1 dec. 2026.
Taal [■ NL | EN ]    Land [■ NL | BE | DE ]
Lettertype: Schibsted Grotesk (SIL Open Font License 1.1). Iconen: Base Web (MIT-licentie).   ← caption
```
- Lijn `border.subtle` boven, achtergrond `background.primary`, tekst `bodyS` content.secondary; links content.primary.
- **Links**: Alle schoenen, Hoe we werken, "Zo gebruiken we AI" (naar `/nl/over#ai`, D28), Privacy (D32).
- **Bronnen en datum**: merken en het aantal reviewsites uit de build; "Laatste data-update" = de laatste geslaagde scraper-run (dezelfde datum als op "Hoe we werken").
- **Taal en land**: zoals in het menu. Op desktop is de footer, naast "wijzig" op de detailpagina, de plek om het land te kiezen.
- **Hobbyzin** letterlijk: NL "Comparun is een hobbyproject. Geen advertenties, geen affiliatelinks." EN "Comparun is a hobby project. No ads, no affiliate links."
- **Contact**: `[contactadres]` (placeholder tot de PO het projectadres aanmaakt, D32), als `mailto:`-link zodra het er is.
- **Credits** (`caption`): de namen linken naar de licentiebestanden in de repo (`OFL.txt` bij de fonts, `LICENSE` van Base Web bij de iconen, §8.32).
- Desktop: drie kolommen (links + hobbyzin + contact | bronnen + taal/land | credits).

### 8.30 Taalbanner
Zie §8.11 (gebruik 2). Er is geen aparte landbanner meer (D27).

### 8.31 AI-label (`AiLabel`)
Doel: zichtbaar maken wat met AI is gemaakt en door een mens is gecontroleerd (D28, D34, AI Act art. 50). Rustig, niet schreeuwerig.
```
[AI] Samengevat met AI uit 3 reviews en de specs van Nike, gecontroleerd door een mens   ← EU-icoon + caption, stippellijn
```
- Een **link** in `caption` (12/16), content.secondary, onderstreept met een stippellijn (zoals een bronlabel, §8.2), tikvlak 44 px hoog. Doel: `/nl/over#ai` (`/en/about#ai`). Vooraan het **EU-icoon** (zie hieronder), 4 px (`space.1`) ervoor; geen kleurvlak, geen badge. De tekst draagt de betekenis, het icoon maakt het herkenbaar.
- Toegankelijke naam: de zichtbare tekst + verborgen " Lees hoe we AI gebruiken." / " Read how we use AI."

#### 8.31.1 Het EU-icoon voor AI-inhoud (D34)
**Wat het is** (nagekeken op 1 december 2026):
- De Europese Commissie publiceerde op **10 juni 2026** de definitieve **Code of Practice on Transparency of AI-generated Content** (gedragscode voor het markeren en labelen van AI-inhoud, AI Act art. 50). **Annex 1** bevat een optioneel **EU-icoon in drie varianten**: een **basisicoon**, een icoon voor **volledig AI-gegenereerd** en een icoon voor **deels door AI bewerkt**. Het hoofdelement is het acroniem **"AI"** in hoofdletters (Engels; een nationale-taalversie alleen als nationale taalwetgeving dat eist).
- Elke variant bestaat in **vier kleuren**: zwart, wit, en zwart en wit op **50% transparantie**. Te downloaden als SVG en PNG (ZIP).
- **Status: definitief.** De Commissie concludeerde op **8 juli 2026** dat de code art. 50 lid 2, 4 en 5 adequaat dekt; de AI Board volgde op 9 juli 2026. De AI-Office overweegt minstens elke twee jaar een update; dan kunnen de iconen wijzigen.
- **Bedoeld voor**: deepfakes (beeld, audio, video) en **tekst die het publiek informeert over zaken van algemeen belang**. Het basisicoon is voor gevallen waarin AI meedeed, of waarin een eigen tekstlabel of een tweede laag (uitleg via een link) wordt gebruikt.
- **Voorwaarden**: "These icons are made publicly available for everyone to use freely, without the need for attribution to the Commission or the AI Office." Gebruik is optioneel. **Gebruik door wie de code niet ondertekent, mag niet worden opgevat als het signaal dat je de code volgt.** Ondertekenaars volgen de plaatsingsregels uit Section 2. De pagina stelt geen eisen aan minimale grootte of kleur, behalve de toegankelijkheidsadviezen (duidelijk zichtbaar, gewone taal ernaast, alt-tekst of ARIA).

**Wat wij doen**
- **Het basisicoon**, niet "volledig gegenereerd" (een mens controleert alles) en niet "deels bewerkt" (dat is voor bestaand mensenwerk dat AI aanpaste). Ons eigen tekstlabel ernaast en de link naar `#ai` als tweede laag passen precies bij het basisicoon.
- **Inhoudelijk**: onze AI-teksten worden door een mens gecontroleerd voordat ze online komen. Art. 50 lid 4 kent daarvoor een uitzondering; het label is dus vrijwillige transparantie (D28). Inschatting, geen juridisch advies. Comparun ondertekent de code niet en **zegt nergens dat het de code volgt**; we gebruiken alleen het vrij beschikbare icoon.
- **Bestand**: de officiële SVG-ZIP, het basisicoon, **vorm ongewijzigd** (paden en viewBox zoals geleverd). Frontend zet het als symbool `i-ai` in de SVG-sprite (§8.32); dat is de enige plek, zodat een nieuwe versie van de EU één bestandswissel is.
- **Kleur** (token `color.*.aiIcon`): de officiële 50%-varianten, rustig naast de grijze labeltekst. Licht thema: zwart op 50% (op wit ca. 3,9:1, op `#F6F6F6` ca. 3,9:1). Donker thema: wit op 50% (op `#121212` ca. 5,4:1, op `#1E1E1E` ca. 5,1:1). Alle ≥ 3:1 (WCAG 1.4.11). Frontend mag de fill via CSS op `#000`/`#FFF` met `fill-opacity: .5` zetten, mits het resultaat gelijk is aan de officiële variant; anders beide varianten inline. Bij `prefers-contrast: more`: de volle zwarte/witte variant. Contrastwaarden zijn berekend op 50% dekking; frontend controleert ze met de echte bestanden.
- **Maat**: 16 px hoog (`size.iconS`), breedte volgens de verhouding van het officiële bestand. Verticaal gecentreerd op de eerste tekstregel.
- **Toegankelijkheid**: `aria-hidden="true"`. De link zegt al "met AI", dus een schermlezer hoort de melding één keer (dat volgt het EU-advies over alt-tekst/ARIA in geest: de AI-melding is voor iedereen waarneembaar).
- **Geen icoon** waar geen AI is gebruikt (regel "Op deze pagina is geen AI gebruikt").
- **Credits**: niet verplicht; de footer noemt het icoon niet (§8.29).
- **Mock-ups**: de mock tekent een **placeholder** (eigen tekening "AI" in een kader). Die is **niet** de officiële vorm: de SVG zit in een ZIP die UX in deze ronde niet kon uitpakken. Frontend neemt het echte bestand over. **Wanneer opnieuw kijken**: bij een update van de code door het AI Office (minstens elke twee jaar), of als de iconenpagina een nieuwe versie toont.

**Bronnen** (geraadpleegd op 1 december 2026)
- EU Icons for labelling AI-generated content (Commissie, pagina bijgewerkt 25 november 2026): https://digital-strategy.ec.europa.eu/en/policies/eu-icons-labelling-ai-generated-content · SVG-ZIP: https://ec.europa.eu/newsroom/dae/redirection/document/129546 · PNG-ZIP: https://ec.europa.eu/newsroom/dae/redirection/document/129547
- Commission publishes Code of Practice on marking and labelling AI-generated content (10 juni 2026): https://digital-strategy.ec.europa.eu/en/news/commission-publishes-code-practice-marking-and-labelling-ai-generated-content
- Code of Practice (beleidspagina): https://digital-strategy.ec.europa.eu/en/policies/code-practice-ai-generated-content · FAQ: https://digital-strategy.ec.europa.eu/en/faqs/code-practice-transparency-ai-generated-content
- Commission opinion on the assessment of the Code (8 juli 2026): https://digital-strategy.ec.europa.eu/en/library/commission-opinion-assessment-code-practice-transparency-ai-generated-content
- Secundair, voor de beschrijving "AI" als hoofdelement en de vier kleurvarianten: Lewis Silkin (24 juli 2026) https://www.lewissilkin.com/insights/2026/07/24/the-eus-new-ai-labelling-rules-what-every-organisation-needs-to-know-102ne35 · NicFab (11 juni 2026) https://www.nicfab.eu/en/posts/code-of-practice-transparency-ai-content/

#### 8.31.2 Teksten en plaatsing
- **Teksten** (één per soort onderdeel):
  | Onderdeel | NL | EN |
  |---|---|---|
  | Samenvatting | Samengevat met AI uit {n} reviews en de specs van {merk}, gecontroleerd door een mens | Summarised with AI from {n} reviews and {brand}'s specs, checked by a person |
  | Pros & cons | Opgesteld met AI uit de reviews, gecontroleerd door een mens | Drafted with AI from the reviews, checked by a person |
  | Vertaling van een citaat (voorvoegsel) | Vertaald met AI, gecontroleerd door een mens: “…” | Translated with AI, checked by a person: “…” |
  | Reviewer-scores (kerncijfers, Gevoel, vergelijkingstabel) | Scores met AI uit reviews gehaald, gecontroleerd door een mens | Scores taken from reviews with AI, checked by a person |
  | Paginaregel (detail, direct onder de tabbalk, D34) | Deels met AI gemaakt, gecontroleerd door een mens (detail §3.1a) | Partly made with AI, checked by a person |
  | Paginaregel zonder AI (zonder icoon) | Op deze pagina is geen AI gebruikt | No AI was used on this page |
- **Waar niet**: specs, beschikbaarheid, adviesprijs, de likeness en de uitlegzin, "wat is nieuw" en verschilmarkeringen (vaste rekenregels en zinspatronen, A9.1). Daar staat geen label; "Hoe we werken" (`#ai`) zegt dat expliciet in de lijst "met AI / zonder AI" (de paginaregel is sinds D34 te kort om het te noemen).
- Het label staat **onder** het onderdeel (na de tekst), behalve bij een vertaling (vooraan, zodat niemand de vertaling voor de woorden van de reviewer houdt) en de paginaregel (direct onder de tabbalk, scrolt mee, niet sticky).
- Het EU-icoon staat in **elk** AI-label: samenvatting, pros & cons, vertaling (vóór "Vertaald met AI"), reviewer-scores (detail en vergelijkingstabel) en de paginaregel. Altijd één icoon per label, nooit los.
- Eén label per onderdeel, niet per regel. In tabellen één label per groep, niet per cel.

### 8.32 Iconen (`Icon`)
**Base Web-iconen** (D29), als inline SVG. Bron: `uber/baseweb`, `src/icon/svg/*.svg` (viewBox 24 × 24, gevulde paden). **MIT-licentie**, Copyright (c) Uber Technologies, Inc.: het licentiebestand (`LICENSE` uit de repo van Base Web) komt in de repo naast de iconen, bijv. `web/src/icons/LICENSE-baseweb.txt`, en de footer noemt het (§8.29).

| Icoon | Bron | Gebruik |
|---|---|---|
| `search` | Base Web | Header (zoeken), zoekveld (`startEnhancer`) |
| `menu` | Base Web | Header (mobiel) |
| `delete` (×) | Base Web | Sluiten van lagen, banner, wisknop in het zoekveld |
| `chevron-down` | Base Web | Accordion, maatknop, bronverdeling |
| `chevron-right` | Base Web | Menu-items, inhoudsopgave |
| `arrow-right` | Base Web | "Alle resultaten voor …" in de zoeksuggesties |
| `check` | Base Web | "Gekopieerd" na "Vraag kopiëren" |
| `help` (vraagteken in een cirkel) | **Eigen**, in Base Web-stijl | Uitlegknop jargon (§8.13). Base Web heeft geen help-icoon |
| `copy` (twee rechthoeken) | **Eigen**, in Base Web-stijl | "Vraag kopiëren" |
| ↗ en ↓ | Tekens in het font (§4.1) | Externe links; geen SVG nodig |
| `ai` (EU-basisicoon) | **Europese Commissie**, Annex 1 van de Code of Practice on Transparency of AI-generated Content; vrij te gebruiken, geen naamsvermelding (§8.31.1) | Alleen in het AI-label (§8.31). Eigen kleur (officiële 50%-variant), niet `currentColor` |
| `logo-openai-black` / `logo-openai-white` (Blossom) | **OpenAI**, "Download logos" op https://openai.com/brand/; gebruik volgens de merkrichtlijnen van OpenAI, geen open licentie ([`ai-logos.md`](ai-logos.md)) | Alleen in de rij ChatGPT van de AI-prijszoeker (§8.20). Geleverde zwarte/witte variant, niet `currentColor`; 24 px |

- **Stijl van de eigen iconen**: viewBox 24 × 24, lijnen van 2 px met ronde uiteinden en hoeken, uitgelijnd op het pixelraster, zoals de chevron en het kruis van Base Web. Paden staan in de mock-ups (`mockups/detail.html`, symbolen `i-help` en `i-copy`).
- Maten: 16, 20 of 24 px (`size.iconS/M/L`). Kleur `currentColor`. Altijd `aria-hidden="true"`; de knop of link draagt de naam.
- Frontend levert ze als kleine componenten of een SVG-sprite in de HTML; geen icoonfont, geen extern bestand.
- Niet gebruikt: andere AI-symbolen (sterretjes, "sparkles"). Voor AI alleen het EU-icoon, en alleen naast de tekst van het AI-label (§8.31).

### 8.33 Land kiezen (`CountryPicker`)
Doel: het afgeleide land corrigeren (D27), bijvoorbeeld een Belg met een Nederlandse browser.
- Opent vanuit "wijzig" op de detailpagina als `Layer` (§8.24) met de titel "Land voor beschikbaarheid" / "Country for availability". Inhoud: drie **List Item**s met een radio (Nederland, België, Duitsland; EN the Netherlands, Belgium, Germany), 56 px per rij, de radio rechts (`accent-color: background.inverse`), daaronder de zin: "We gebruiken je land alleen voor de beschikbaarheid, de adviesprijs en de vraag aan je AI-assistent. Je keuze blijft in deze browser."
- Een keuze geldt direct; de laag blijft open tot de bezoeker hem sluit, zodat hij de verandering ziet.
- In het menu en de footer: dezelfde keuze als `Segmented` (NL | BE | DE).
- Alle plekken schrijven dezelfde voorkeur (`localStorage`, `comparun.country`). Zonder JS: alleen op de detailpagina (radio's + CSS); in menu en footer is de landkeuze dan verborgen (een keuze zonder effect tonen we niet).

## 9. Teksttoon
- Kort, feitelijk, tweede persoon ("je"/"you"). Geen uitroeptekens, geen superlatieven van ons.
- Wij oordelen niet; reviewers oordelen. Formuleringen als "Reviewers noemen…" in plaats van "Deze schoen is…" in de samenvatting waar het een mening is (de samenvatting zelf is redactioneel, A9.2).
- Alle UI-teksten bestaan in EN en NL (constitution V). Kenmerknamen en jargon staan in [`jargon.md`](jargon.md).

## 10. JavaScript-budget
Geschat, framework-onafhankelijk (de stack volgt uit ADR-0006):
| Onderdeel | JS nodig? |
|---|---|
| Thema licht/donker | Nee (CSS) |
| Heren/dames, land, uitklappers | Nee (HTML + CSS); JS alleen om de keuze te onthouden |
| Land afleiden (tijdzone + browsertaal) | Klein (inline, vóór de eerste weergave, samen met de taalbanner) |
| Lagen (Drawer/Modal: menu, AI-prijszoeker, land, maat, jargon) | Nee om te openen (`popover`); klein (ca. 0,5 KB, gedeeld) voor modaal gedrag |
| Header verbergen bij scrollen | Klein (ca. 0,4 KB) |
| Tabbalk: actief item | Klein (`IntersectionObserver`, ca. 0,3 KB); zonder JS geen actief item |
| AI-prijszoeker | Nee voor openen en links; klein voor "Vraag kopiëren" en het bijwerken van de maat in de vraag |
| Bezoekersstatistieken (Cloudflare Web Analytics, D32) | Extern script van Cloudflare (`beacon.min.js`, enkele KB). Telt mee in het budget en is de enige externe bron; QA meet de grootte en controleert dat er geen cookie wordt gezet ([privacy.md](screens/privacy.md)) |
| Maatkiezer en gewicht per maat | Klein: kiezen en onthouden; de gewichten per maat staan in de HTML |
| Zoeksuggesties | Ja: debounce, fetch, combobox |
| Zoekresultatenpagina | Ja: `q` lezen, `search_shoes` aanroepen, fallback-index bij een fout, "Toon meer". Zonder JS: `<noscript>`-lijst |
| Taal- en landsuggestie | Klein |
| Land in de vergelijkingstabel (rij Kopen) | Klein: één attribuut op `<html>` uit localStorage; zonder JS NL |
| Alleen verschillen | Nee (CSS); klein om gelijke rijen opnieuw te bepalen als "mijn schoen" erbij komt |
| Eigen schoen in de vergelijking | Ja: sheet met zoeken, JSON ophalen, kolom toevoegen, localStorage |
Richtlijn: **< 30 KB** eigen JS (gecomprimeerd) bovenop het framework, ruim binnen ~100 KB per pagina.
