# Fontvergelijking: gratis alternatieven voor Univers

- **Vraag van de PO** (issue #25, PR #27): een font dicht bij **Univers** (Adrian Frutiger, 1957, neo-grotesk). Univers zelf is commercieel.
- **Opsteller:** UX designer. **Gecontroleerd op:** 1 december 2026.
- **Bekijken:** open `docs/design/mockups/fonts.html` in een browser. Per font zie je hetzelfde blok, licht en donker naast elkaar.
- **Status:** afgerond. **De PO koos Schibsted Grotesk** (1 december 2026, D21), vastgelegd in ADR-0007. Nagekomen controle: Schibsted Grotesk bevat ≈ (U+2248) en ↗ (U+2197) (bron: `sources/SchibstedGrotesk.glyphs` in de repo van Schibsted); ze worden aan de eigen latin-subset toegevoegd (design-system.md §4.1). Het complete variabele WOFF2 uit die repo is 70.444 bytes.

## Waarop we beoordelen

**Kenmerken van Univers:**
1. Rechte, horizontale afsnijdingen (bij c, e, s, a en t).
2. Rationele, iets vierkante vormen: de rondingen zijn ovaal en niet cirkelvormig.
3. Grote x-hoogte.
4. Een rustige, neutrale uitstraling zonder eigenaardigheden.
5. Een systematische familie van gewichten en breedtes.

**Eisen van het project** (ADR-0006 en ADR-0007):
- Open licentie die zelf hosten toestaat.
- Tabular figures (`tnum`).
- Tekens voor NL, DE, ES en PL.
- **Hooguit 2 lettertypebestanden van samen ≤ 100 KB** (WOFF2).

## Hoe gemeten (bronnen)

- **Licentie, assen, subsets en OpenType-features:** de Fontsource-API en de Fontsource-pagina per font. Die zijn gegenereerd uit de Google Fonts-build, dezelfde bestanden die wij zouden hosten. Voor ontwerpkenmerken heb ik ook de README van de ontwerper gelezen.
- **Gewicht:** de werkelijke bestandsgrootte van de WOFF2-bestanden in `@fontsource-variable/<font>@5.3.0`, uitgelezen via de jsDelivr-API (`data.jsdelivr.com/v1/packages/npm/@fontsource-variable/<font>@5.3.0?structure=flat`).
  - **Latin** is de Google-subset met Basic Latin en Latin-1: NL, DE, ES, € en de leestekens.
  - **Latin-ext** is een aparte subset voor onder meer ą ć ę ł ń ś ź ż. Pools heeft dus beide bestanden nodig.
  - Alle gewichten zijn voor de rechtopstaande stijl, zonder cursief.
  - KiB = 1024 bytes.
- **Univers-gelijkenis:** dit is mijn ontwerpoordeel, behalve waar een bron staat. Controleer het zelf in de mock.

## De 5 alternatieven en Inter

| | Font | Licentie | Lijkt op Univers | Wijkt af van Univers | `tnum` | PL / ES | Variabel (assen) | WOFF2 latin + latin-ext (alleen `wght`) | Bronnen |
|---|---|---|---|---|---|---|---|---|---|
| 1 | **Archivo** (Omnibus-Type, Héctor Gatti) | OFL 1.1 | Rechte, horizontale afsnijdingen ("cleanly sheared horizontal strokes"), iets rechthoekige openingen, ruime x-hoogte. **Breedte-as 62–125**, net als het breedtesysteem van Univers. Het project open-metric-fonts kiest juist Archivo als basis voor zijn Univers-vervanger ("Orbis") | Geworteld in de Amerikaanse gothics van eind 19e eeuw: in de vette gewichten wat steviger en "gespierder" dan Univers. Iets breder in de standaardbreedte | Ja | Ja / Ja | Ja: `wght` 100–900, `wdth` 62–125, `ital` | 34,1 + 31,8 = **65,9 KiB**. Met breedte-as: 88,0 + 84,2 = 172,2 KiB (boven budget) | [Fontsource](https://fontsource.org/fonts/archivo/about), [API](https://api.fontsource.org/v1/variable/archivo), [Beautiful Web Type](https://beautifulwebtype.com/archivo/), [open-metric-fonts](https://github.com/open-metric-fonts/open-metric-fonts) |
| 2 | **Geist** (Vercel en Basement Studio) | OFL 1.1 | De ontwerpers noemen **Univers** (naast Inter, SF Pro en Suisse) expliciet als inspiratie, met Zwitserse typografie als basis. Rechte afsnijdingen, grote x-hoogte, zeer rustig. Kleinste bestand van alle kandidaten | Rondingen meer cirkelvormig (geometrischer) dan de ovalen van Univers. Geen breedtes. Lijkt in de praktijk meer op Inter en SF dan op Univers | Ja | Ja / Ja | Ja: `wght` 100–900, `ital` | 28,7 + 16,1 = **44,8 KiB** | [GitHub README (inspiratie)](https://github.com/vercel/geist-font), [Fontsource](https://fontsource.org/fonts/geist/about), [API](https://api.fontsource.org/v1/variable/geist) |
| 3 | **Instrument Sans** (Rodrigo Fuenzalida voor Instrument) | OFL 1.1 | Neo-grotesk van opzet. Horizontale afsnijdingen, compacte en rationele vormen. **Breedte-as 75–100** (smal tot normaal) die binnen het budget past | Iets meer karakter in details: de R en de staart van de Q. De 12 stijlsets zijn speels, maar staan standaard uit. Alleen 400–700 (genoeg voor ons). Geen brede varianten | Ja | Ja / Ja | Ja: `wght` 400–700, `wdth` 75–100, `ital` | 29,4 + 10,9 = **40,3 KiB**. Met breedte-as: 56,0 + 18,4 = 74,4 KiB (past) | [GitHub README](https://github.com/Instrument/instrument-sans), [Fontsource](https://fontsource.org/fonts/instrument-sans/about), [API](https://api.fontsource.org/v1/variable/instrument-sans) |
| 4 | **Schibsted Grotesk** (Bakken & Bæck, Henrik Kongsvoll) | OFL 1.1 | Grotesk voor interfaces, grote x-hoogte en open vormen in de lichte gewichten. Scherp afgesneden uiteinden. Rustig in Regular | Gebaseerd op Noord-Europese krantengrotesken van begin 20e eeuw, niet op de neo-grotesken van na 1950. De vette gewichten hebben wigvormige binnenvormen, met meer karakter dan Univers. Geen gewichten onder 400. Geen breedtes | Ja | Ja / Ja | Ja: `wght` 400–900, `ital` | 45,7 + 20,4 = **66,1 KiB** | [GitHub README](https://github.com/schibsted/schibsted-grotesk), [Fontsource](https://fontsource.org/fonts/schibsted-grotesk/about), [Beautiful Web Type](https://beautifulwebtype.com/schibsted-grotesk/) |
| 5 | **Mona Sans** (GitHub met Degarism) | OFL 1.1 | Grotesk met de breedste familie: **breedte 75–125** en gewicht 200–900, het dichtst bij het systeem van gewichten en breedtes van Univers | Geïnspireerd op industriële grotesken: in Regular wat breder en "technischer" dan Univers, met meer persoonlijkheid. De breedte-as past niet in het budget | Ja | Ja / Ja | Ja: `wght` 200–900, `wdth` 75–125, `ital` | 38,9 + 15,2 = **54,0 KiB**. Met breedte-as: 95,8 + 32,0 = 127,9 KiB (boven budget) | [GitHub README](https://github.com/github/mona-sans), [Fontsource](https://fontsource.org/fonts/mona-sans/about), [API](https://api.fontsource.org/v1/variable/mona-sans) |
| ref | **Inter** (Rasmus Andersson; huidige aanbeveling) | OFL 1.1 | Neo-grotesk voor schermen, grote x-hoogte, zeer duidelijke cijfers | Neutraler en ronder dan Univers, met minder horizontale afsnijdingen. Geen breedtes. **Het zwaarste font van de lijst** | Ja | Ja / Ja | Ja: `wght` 100–900, `opsz` 14–32, `ital` | 47,1 + 83,1 = **130,2 KiB (boven budget)**. Met `opsz`: 71,2 + 130,2 = 201,4 KiB | [Fontsource](https://fontsource.org/fonts/inter/about), [API](https://api.fontsource.org/v1/variable/inter), [rsms.me/inter](https://rsms.me/inter/) |

**Gecontroleerd voor alle 6:**
- **`tnum`:** staat in de lijst met OpenType-features op de Fontsource-pagina.
- **Pools en Spaans:** staan in de lijst met ondersteunde talen op de Fontsource-pagina.
- **Subsets:** het font heeft een latin-ext-subset (Fontsource-API).

### Onderzocht en afgevallen

| Font | Reden | Bron |
|---|---|---|
| Hanken Grotesk | Klassieke grotesk die op zich in de buurt komt, maar `tnum` staat **niet** in de Google Fonts-build. De README van de ontwerper noemt `tnum` wel, dus waarschijnlijk is het een andere versie. Te onzeker voor een site waar cijfers centraal staan | [Fontsource](https://fontsource.org/fonts/hanken-grotesk/about), [GitHub](https://github.com/marcologous/hanken-grotesk) |
| Host Grotesk | Gebaseerd op Poppins (geometrisch) met gesloten uiteinden, dus ver van Univers. Geen `tnum` | [Fontsource](https://fontsource.org/fonts/host-grotesk/about) |
| Albert Sans | Geometrisch (Scandinavische architectuur), niet neo-grotesk. Geen `tnum` in de Google Fonts-build (de ontwerper voegde tabular figures pas toe in v1.3) | [Fontsource](https://fontsource.org/fonts/albert-sans/about), [GitHub](https://github.com/usted/Albert-Sans) |
| FreeUniversal | Een directe Univers-navolging (OFL), maar alleen West-Europees: **geen Pools** | [Font Library](https://fontlibrary.org/en/font/freeuniversal) |
| Aileron | CC0. Lijkt eerder op Helvetica. Geen variabel font en geen controleerbare `tnum` | [Trisquel-lijst](https://trisquel.info/en/wiki/list-free-fonts) |

## Top 2

### 1. Archivo: het dichtst bij Univers
- **Vormen.** Het heeft de kenmerken die Univers herkenbaar maken: horizontaal afgesneden uiteinden, iets rechthoekige vormen en een ruime x-hoogte. Een onafhankelijk project dat open vervangers maakt voor commerciële fonts (open-metric-fonts) kiest Archivo als basis voor zijn Univers-vervanger. Dat is het sterkste externe bewijs in dit onderzoek.
- **Breedtes.** Archivo is het enige alternatief met smalle én brede varianten, zoals de familie van Univers. In productie gebruiken we alleen de gewicht-as. Met de breedte-as wordt het 172 KiB, en dat past niet. Breedtes blijven dus een mogelijkheid voor later en zijn geen MVP-functie.
- **Techniek.** Het heeft `tnum` en `case`, slashed zero en lining figures. Met 65,9 KiB voor beide subsets past het in het budget van 100 KB.
- **Let op.** In de vette gewichten is Archivo steviger dan Univers. Wij gebruiken alleen 400, 500 en 600; daarin valt dat weinig op.

### 2. Geist: het rustigst en het lichtst
- **Inspiratie.** De ontwerpers noemen Univers expliciet als inspiratie, naast Inter en Zwitserse typografie.
- **Gewicht.** Het is het lichtste font in de lijst: 44,8 KiB voor beide subsets.
- **Leesbaarheid.** Het is zeer neutraal, met grote, duidelijke cijfers en `tnum`. Het past goed bij de stijl "form follows function" van Uber en Spotify.
- **Let op.** Het verschil met Univers zit in de ronde, iets geometrische vormen. Naast Archivo voelt Geist moderner en "techier", en minder als Univers.

**Derde keus: Instrument Sans.** Het is een neo-grotesk met horizontale afsnijdingen. Als enige past het **inclusief breedte-as** binnen het budget (74,4 KiB). Het valt buiten de top 2 omdat de details (R, Q) iets meer eigen karakter hebben dan Univers.

**Mijn advies: Archivo.** De PO vroeg om een font "dicht bij Univers", en Archivo is daarvan de meest onderbouwde vertaling binnen onze eisen. Wil de PO rust en zo min mogelijk laadgewicht boven gelijkenis, dan is het Geist.

## Wat dit betekent voor het budget (ook voor Inter)

- **Inter haalt de eis van ADR-0006 niet met de standaardsubsets.** Latin en latin-ext zijn samen 130 KiB, boven de grens van 100 KB.
  - In `design-system.md` stond "latin ≤ 60 KB". Dat klopt (47 KiB), maar de latin-ext van Inter is 83 KiB, omdat Inter veel extra tekens en features bevat.
  - Inter kan alleen met een eigen, kleinere subset: bijvoorbeeld alleen de Poolse en Duitse tekens erbij, gemaakt met `pyftsubset`. Dat is extra werk voor frontend.
  - Alle 5 alternatieven passen zonder extra werk.
- **De standaardsubset latin bevat het teken ≈ (U+2248) niet.** Het tekenbereik van de Google-subset is U+0000–00FF, U+2000–206F, € en een paar losse tekens (bron: `unicode-range` in [`@fontsource-variable/archivo@5.3.0/index.css`](https://cdn.jsdelivr.net/npm/@fontsource-variable/archivo@5.3.0/index.css); dezelfde subsetdefinitie geldt voor alle Google Fonts). "≈ 295 g" valt in elk font voor dat ene teken terug op het systeemfont.
  - Frontend maakt daarom zelf de subset en voegt ≈ (U+2248), × (U+00D7, al in latin) en − (U+2212) toe.
  - Eerst moet gecontroleerd worden of het gekozen font ≈ bevat. Zo niet, dan gebruiken we "ca. 295 g" of "~295 g". Dat is een kleine tekstbeslissing voor UX.
- **Polen-citaten laden het tweede bestand.** Met `unicode-range` laadt de browser latin-ext alleen op pagina's met zulke tekens. Samen blijven het 2 bestanden, binnen de eis.

## Wat frontend nodig heeft na de keuze

- **Tokens:** alleen `font.family` in `tokens.json` verandert, bijvoorbeeld `"Archivo", "Archivo Fallback", system-ui, …`. De typeschaal blijft gelijk.
- **Bestanden:**
  - Zelf gehoste WOFF2: één variabel bestand voor latin (met de extra tekens hierboven) en één voor latin-ext, alleen de as `wght` en alleen rechtop.
  - Behoud `tnum`, `lnum`, `case`, `kern` en `liga`.
  - Het OFL-licentiebestand komt naast de fonts in de repo.
- **Fallback:** maak een fallback met aangepaste maten (`size-adjust`, `ascent-override`) op basis van Arial, opnieuw berekend voor het gekozen font, zodat er geen CLS ontstaat.
- **Geen externe CDN.** De mock laadt de fonts van jsDelivr; dat geldt alleen voor de mock.
