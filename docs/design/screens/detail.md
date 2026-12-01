# Schermspec: detailpagina

_UX, 1 december 2026 (bijgewerkt na D19 en D22). Status: **voorgesteld**. Issue #25. URL: `/nl/schoenen/{slug}`, `/en/shoes/{slug}` ([IA](../information-architecture.md))._

Componenten: [design system §8](../design-system.md#8-componenten). Teksten: [jargon](../jargon.md). Mock: [`mockups/detail.html`](../mockups/detail.html) (statisch, illustratieve data). Data: `ShoeDetail` (data-model §11).

**Wat is er veranderd t.o.v. de vorige versie**
- **D19**: geen winkellijst meer. Beschikbaarheid komt alleen van de **merkwebsite** en staat als statusregel bovenaan, met daaronder de knop **"Vind de beste prijs met je AI-assistent"** (§3.1, §3.1.1). De sectie "Winkels" en het anker "Winkels" in de sectienav vervallen.
- **D22**: volgorde bevestigd; archief → alternatieven naar plek 3; standaardmaat heren EU 42 / dames EU 39; "Reviewers verschillen" publiek met bronnen; adviesprijs volgt de gender-toggle.
- **D21**: font Schibsted Grotesk. Het font bevat ≈, dus schattingen blijven `≈ 295 g`.

---

## 1. Doel

Eén pagina die per schoen vier vragen beantwoordt, in deze volgorde:
1. **Is dit mijn soort schoen?** Kerncijfers, labels, samenvatting.
2. **Kan ik hem kopen?** Status bij het merk in mijn land, adviesprijs, en een snelle weg naar de beste prijs (AI-assistent).
3. **Wat vinden reviewers?** Pros & cons, citaten, bereiken met bronnen.
4. **Wat lijkt erop?** Top 3 alternatieven, vergelijking, wat is nieuw.

Wie dieper wil: alle kenmerken met bronverdeling ("stats for nerds") onderaan.

## 2. Inhoud in volgorde van belangrijkheid (mobiel, 375 px)

| # | Sectie | Inhoud | Bron (besluit) |
|---|---|---|---|
| 1 | **Kop** | Merk (label), naam (H1), status-banner indien nodig, toggle heren/dames, productfoto, **beschikbaarheidsregel** (land NL/BE/DE, status bij de merkwebsite, link, adviesprijs, "gecontroleerd op {datum}") en de **AI-prijszoeker** | A2.6, A8.3, D19, D22, brief |
| 2 | **Kerncijfers** | 4 tegels: Demping, Responsiviteit (energieteruggave), Drop, Gewicht (≈ in jouw maat). Daaronder het label Gebruik | A3.5, A6.4 |
| 3 | **Samenvatting** | Eigen tekst van 4 regels | A9.2 |
| 4 | **Pluspunten en minpunten** | Max. 3 + 3, met bronnen per punt | D6 |
| 5 | **Reviews** | Per reviewer: naam, uitgelicht citaat (+ vertaling), links naar artikel en video. Daaronder "Ook op video" (video-only reviewers) | A9.3, D14, ADR-0004 |
| 6 | **Alternatieven** | Top 3 met likeness-score, uitlegzin, "gebaseerd op x van 9 kenmerken"; knop "Vergelijk in tabel"; link "Voeg mijn schoen toe" | A6.1, A10 |
| 7 | **Wat is nieuw** | Tabel t.o.v. de voorganger (stack hiel, stack voorvoet, drop, gewicht, foam, plaat) met verschilzinnen. Alleen als de voorganger bestaat | A2.9 |
| 8 | **Alle kenmerken** | Gevoel: de 7 subjectieve kenmerken met bereik en bronverdeling. Specs: alle objectieve kenmerken met bron. Pasvorm: maatadvies, breedte-opties, maatbereik | A3.1, A3.2, D3 |
| 9 | **Over deze gegevens** | Laatste update, bronnenbeleid in één zin, link naar "Hoe we werken" (als die pagina er komt) | brief |

**Bij "niet meer verkrijgbaar"** (archief, D22): Kop (met banner, zonder beschikbaarheid en AI-knop) → Kerncijfers → **Alternatieven** (kop "Verkrijgbare alternatieven") → Samenvatting → Pros & cons → Reviews → Wat is nieuw → Alle kenmerken → Over deze gegevens.

Waarom deze volgorde:
- **Beschikbaarheid in de kop**: de brief noemt beschikbaarheid de prioriteit, en met alleen de merkwebsite past het in een paar regels. Een aparte sectie lager op de pagina is niet meer nodig.
- **Alternatieven (6) na reviews**: eerst weten wat deze schoen is, dan vergelijken.
- **Wat is nieuw (7)** is een vraag van wie de vorige versie kent; compact en boven de diepte.
- **Afweging**: de kop wordt op mobiel ca. 110 px hoger (land, status, AI-knop). Op een scherm van 375 × 812 beginnen de kerncijfers nog in beeld; op 375 × 667 (iPhone SE) net eronder. De statusregel en de knop beantwoorden de prioriteitsvraag, dus dat accepteren we. De foto blijft max. 220 px.

## 3. Sectie per sectie

### 3.1 Kop
- **Merk** (`label`, content.secondary) boven de **naam** (H1, `headingXL`, 700).
- **Toggle heren/dames** (segmented, 44 px) direct onder de naam, omdat hij de foto, het gewicht, het maatbereik, de beschikbaarheid, de adviesprijs en de AI-vraag verandert (A2.6). Standaard: de laatst gekozen waarde, anders heren. Eén gender: statisch label ("Heren").
- **Foto** op het fotovlak, verhouding 4:3, volle breedte, max. 220 px hoog op mobiel. Alt-tekst: "Nike Vomero 18, heren" (geen colorway-beschrijving). Foto volgt de toggle (D13); is er maar één foto, dan blijft die staan.
- **Beschikbaarheidsregel** (`AvailabilityStatus`, design system §8.10):
  ```
  Kopen in   [■ NL | BE | DE ]
  ● Op voorraad bij Nike ↗
  Heren · Adviesprijs € 160
  Gecontroleerd op 1 dec. 2026
  ```
  - Land: standaard het eerder gekozen land, anders het gedetecteerde land, anders **NL** (ook op `/en/`, D22; IA §7).
  - Status per land × gender, alleen van de merkwebsite (D19): "Op voorraad bij Nike" / "Nu niet op voorraad bij Nike" / "Niet op de website van Nike voor BE" / "Beschikbaarheid onbekend". "Niet meer verkrijgbaar" vervangt het hele blok door de banner (§4).
  - "bij Nike ↗" linkt naar de productpagina van het merk voor dat land en die gender.
  - Adviesprijs volgt land en toggle (D22).
- **AI-prijszoeker** (`AiPriceSearch`, design system §8.20), direct onder de regel:
  ```
  [ Vind de beste prijs met je AI-assistent   ⌄ ]
  ```
  Opent in de pagina (`<details>`) met: de velden van de vraag (schoen, gender, maat, land), drie assistenten (ChatGPT, Claude, Perplexity) die openen met de vraag vooraf ingevuld, "Vraag kopiëren" voor andere assistenten, en de zin dat je de site verlaat en dat wij niets doorsturen. Prompttekst: §3.1.1.
- Geen deelknop, geen favoriet, geen sterren (niet in de MVP; niets om te bewaren zonder login).

### 3.1.1 Prompttekst AI-prijszoeker

Sjabloon in de paginataal. Velden tussen `{}`; de server vult ze in (en JS werkt de maat bij). Na invullen `encodeURIComponent` voor de link.

| Veld | Bron | NL-voorbeeld | EN-voorbeeld |
|---|---|---|---|
| `{merk}` / `{brand}` | `brand.name` | Nike | Nike |
| `{model}` | naam van de versie, zonder merk | Vomero 18 | Vomero 18 |
| `{gender}` | toggle | heren / dames | men's / women's |
| `{maat}` / `{size}` | maatkiezer, altijd als EU (US/UK omgerekend via de maattabel); standaard heren EU 42, dames EU 39 | EU 42 / EU 42,5 | EU 42 / EU 42.5 |
| `{land}` / `{country}` | "Kopen in" | Nederland / België / Duitsland | the Netherlands / Belgium / Germany |
| `{adviesprijs}` / `{rrp}` | adviesprijs van het merk voor land × gender; optioneel | € 160 | €160 |

**NL**
```
Ik wil de {merk} {model} voor {gender} kopen, in maat {maat}, in {land}.

Zoek webwinkels die deze schoen nu in maat {maat} op voorraad hebben en naar {land} leveren. Geef per winkel:
- de naam van de winkel en een directe link naar de productpagina;
- de totaalprijs inclusief verzendkosten naar {land};
- of maat {maat} volgens de winkel echt op voorraad is.

Zet de winkels op volgorde van totaalprijs, de goedkoopste eerst. Noem ter vergelijking de adviesprijs van {merk} in {land} (volgens de website van {merk}: {adviesprijs}).

Neem alleen betrouwbare winkels op: de website van het merk, bekende winkels, of verkopers met een duidelijk adres, retourbeleid en goede reviews. Waarschuw me voor aanbiedingen die veel goedkoper zijn dan de adviesprijs, want daarachter zitten vaak nepwinkels.

Let op dat het om de {model} gaat en niet om een andere versie of variant. Kun je de voorraad of de prijs niet controleren, zeg dat dan.
```

**EN**
```
I want to buy the {gender} {brand} {model} in size {size}, in {country}.

Find online shops that have this shoe in stock in size {size} right now and deliver to {country}. For each shop, give:
- the shop name and a direct link to the product page;
- the total price including shipping to {country};
- whether size {size} is actually in stock according to the shop.

Sort the shops by total price, cheapest first. For comparison, mention {brand}'s recommended retail price in {country} (according to {brand}'s website: {rrp}).

Only include trustworthy shops: the brand's own website, well-known retailers, or sellers with a clear address, return policy and good reviews. Warn me about offers that are much cheaper than the recommended retail price, as these are often fake shops.

Make sure it is the {model} and not another version or variant. If you can't verify stock or price, say so.
```

Regels:
- **Geen adviesprijs bekend**: het deel tussen haakjes vervalt; de zin wordt "Noem ter vergelijking de adviesprijs van {merk} in {land}." / "For comparison, mention {brand}'s recommended retail price in {country}." De assistent zoekt hem dan zelf.
- **Getalnotatie** volgt de paginataal (NL `€ 160`, `EU 42,5`; EN `€160`, `EU 42.5`).
- **Ingevuld voorbeeld (NL)**: "Ik wil de Nike Vomero 18 voor heren kopen, in maat EU 42, in Nederland. …"
- **Lengte**: ca. 900 tekens; gecodeerd ruim onder de 2.000 tekens voor de URL.
- De tekst staat in de i18n-bestanden onder `ai_prompt.template` (NL/EN). Wijzigingen gaan via UX.

**Teksten in het paneel** (NL / EN):
| Element | NL | EN |
|---|---|---|
| Knop | Vind de beste prijs met je AI-assistent | Find the best price with your AI assistant |
| Velden | Je vraagt naar: Vomero 18 · Heren · EU 42 · NL | You're asking about: Vomero 18 · Men's · EU 42 · NL |
| Rij per assistent | {Naam} · Openen met vraag ↗ | {Name} · Open with question ↗ |
| Kopiëren | Andere assistent? Vraag kopiëren | Another assistant? Copy question |
| Na kopiëren | Gekopieerd | Copied |
| Uitklapper | Vraag bekijken | View question |
| Uitleg | Je verlaat deze site. De vraag gaat alleen naar de assistent die je kiest; wij sturen niets door en verdienen er niets aan. Controleer prijs en voorraad altijd zelf bij de winkel: een AI-assistent kan zich vergissen. | You're leaving this site. The question only goes to the assistant you choose; we don't send anything and don't earn anything from it. Always check price and stock at the shop yourself: an AI assistant can make mistakes. |

**Te verifiëren door frontend** (vóór de bouw, met een echte test in een schone browser):
- `https://chatgpt.com/?q=` vult de vraag in (en verstuurt mogelijk direct).
- `https://claude.ai/new?q=`: er zijn meldingen dat dit sinds eind 2025 niet meer werkt. Werkt het niet, dan wordt de rij "Claude · Vraag kopiëren en openen ↗" (kopieert met JS, opent `https://claude.ai/new`; zonder JS alleen de link + de textarea).
- `https://www.perplexity.ai/search?q=` start direct een zoekopdracht.
- Werkt een patroon niet betrouwbaar, dan valt die assistent terug op "kopiëren en openen". UX hoeft daarvoor niet opnieuw te ontwerpen.

### 3.2 Kerncijfers
Raster 2 × 2 (`StatTile`):
| Tegel | Waarde | Label eronder |
|---|---|---|
| Demping | `8–10 /10` + balk | "3 bronnen" / "gebaseerd op 1 bron" |
| Responsiviteit (energieteruggave) | `5–7 /10` + balk | idem |
| Drop | `10 mm` | "Bron: Nike" of "berekend uit stack · schatting" |
| Gewicht | `≈ 295 g` | "schatting voor EU 42 ▾" (knop: maatkiezer) |

- De tegelnaam "Responsiviteit (energieteruggave)" is lang; op 343 px breed (2 kolommen van 163 px) breekt hij over twee regels. Toegestaan; alle tegels houden dezelfde hoogte (grid, `align-items: stretch`).
- **Gewicht in jouw maat**: standaard **heren EU 42 / dames EU 39** (D22). Vergelijken (likeness, "wat is nieuw", vergelijkingstabel) blijft op heren EU 42 (A7.2). In de referentiemaat van de fabrikant geen ≈ maar "opgave Nike, EU 44". Maat kiezen via de maatkiezer (EU standaard, US/UK als optie, A7.2). De gewichten voor alle maten in het maatbereik staan in de HTML (geen fetch). De gekozen maat geldt ook voor de AI-vraag.
- Elke tegel heeft een uitlegknop (?) met de jargontekst.
- **Reviewers verschillen** (D22): bij een markering `tegenspraak` of `uitschieter` (D10) staat onder het bronlabel "Reviewers verschillen" met een uitlegknop; tikken op het bronlabel toont de bronnen (in de tegel: sprong naar de bronverdeling in §3.8).
- **Labels** onder de tegels:
  ```
  Gebruik     [Rustig/dagelijks] [Lange duurloop] [Herstel]
  ```
  Het label "Ondergrond" is **verborgen in de MVP** (D26): het is altijd "Weg". Het komt terug zodra er trailschoenen zijn.

### 3.3 Samenvatting
- 4 regels (A9.2) als één alinea of als 4 korte zinnen; `body`, max. 68 tekens breed.
- Onder de tekst: "Samenvatting door ons, op basis van 3 reviews en de specs van Nike." (`caption`). Geen fabrikanttekst.

### 3.4 Pluspunten en minpunten
```
Pluspunten
+ Veel demping voor lange duurlopen
  Believe in the Run, WearTesters
+ …
Minpunten
− Dikke tong kan warm aanvoelen
  WearTesters
```
- Twee lijsten onder elkaar op mobiel, naast elkaar vanaf medium.
- Per punt de bronnen (`caption`, links naar de review). Geen kleur, wel + en − (§3.2 design system).
- Minder dan 1 punt in een lijst: de lijst weglaten. Geen pros & cons: hele sectie weglaten.

### 3.5 Reviews
- Kop "Wat reviewers zeggen" + één zin: "Scores komen alleen uit geschreven reviews van reviewers die de schoen zelf liepen." (ADR-0004: de bezoeker moet zien dat video's niet meetellen.)
- Per reviewer een `Quote`-blok (origineel, taal, vertaling, links). Volgorde: paginataal eerst, dan de rest alfabetisch. Mobiel onder elkaar; desktop in 2 kolommen ("naast elkaar", brief).
- **Ook op video**: lijst van video-only reviewers met links, met de zin "Deze video's tellen niet mee in de scores."

### 3.6 Alternatieven
- Kop "Lijkt op" (archief: "Verkrijgbare alternatieven"). Drie `AlternativeCard`s in volgorde van score.
- GTX-variant: de uitlegzin begint met "Zelfde schoen met waterdichte upper" (A2.5); geen extra badge.
- Knop "Vergelijk in tabel" → `/nl/vergelijk/{slug}`. Link "Voeg mijn schoen toe" (A10; alleen als die optionele functie gebouwd is).
- Onder de kaarten (`caption`): "Alleen schoenen die nu verkrijgbaar zijn. Andere versies van dezelfde schoen tellen niet mee." (D7, D8).

### 3.7 Wat is nieuw
```
Wat is nieuw t.o.v. Vomero 17
              Vomero 17   Vomero 18
Stack hiel    40 mm       46 mm      +6 mm
Stack voorv.  30 mm       36 mm      +6 mm
Drop          10 mm       10 mm      gelijk
Gewicht EU 42 ≈ 250 g     ≈ 295 g    +45 g
Foam          ZoomX,      ZoomX,
              ReactX      ReactX     gelijk
Plaat         geen        geen       gelijk
```
- Waarden in het voorbeeld zijn illustratief, niet echt.
- Tabel met 4 kolommen (kenmerk, oud, nieuw, verschil); past op 343 px door korte labels en `bodyS`. Verschilzinnen uit vaste patronen (A9.1). Voorganger is een link.
- Gewicht altijd op heren-EU 42 met ≈ (data-model §7). Labels "gemeten door …" blijven staan.

### 3.8 Alle kenmerken ("stats for nerds")
Drie groepen, elk een kop; de groepen zijn **open** (geen uitklapper om de groep zelf, om zoeken met Ctrl+F en schermlezers niet te hinderen). Alleen de bronverdeling per kenmerk klapt uit.

**Gevoel (reviewers en fabrikant)**: 7 regels (`RangeValue` in lijstvorm):
```
Demping (?)                         8–10 /10
░░░░░░░███                          3 bronnen ▾
Zachtheid (?)                        5–9 /10
░░░░█████░                          3 bronnen ▾
Reviewers verschillen (?)
…
Zoolduurzaamheid (?)                    – 
Nog geen oordeel: alleen na echte kilometers.
```
Volgorde: demping, responsiviteit, zachtheid, stabiliteit, afwikkeling, breedte voorvoet, zoolduurzaamheid.

**Bronverdeling bij "Reviewers verschillen"** (D22): de uitklapper toont per bron het bereik; de uitschieter krijgt "wijkt af" achter de bronnaam. Bij tegenspraak tussen 2 reviewers (D10) geen "wijkt af", alleen de twee bereiken. Elke bronnaam linkt naar de review (transparantie, A9.3).

**Specs** (tabel 2 kolommen, met bronlabel onder de waarde):
stack hiel, stack voorvoet, drop, gewicht (referentie fabrikant + ≈ jouw maat), foam (per foam: naam + type uit de foamlijst, bijv. "ZoomX · PEBA", "ReactX · EVA"), plaat, rocker, steuntype, materiaal upper, rubberdekking buitenzool, opgegeven levensduur (als die er is), ondergrond.

**Pasvorm**: maatadvies ("Valt normaal · 3 reviewers" / "wisselend", D12), breedte voorvoet (verwijzing naar het bereik hierboven), breedte-opties ("Normaal, Wide"), maatbereik (volgt de toggle, in het gekozen maatsysteem).

### 3.9 Over deze gegevens
`caption`: "Specs: Nike (bijgewerkt 1 dec. 2026). Reviews: 3 geschreven reviews. Beschikbaarheid: dagelijks gecontroleerd op de website van Nike." + link "Hoe we werken" (als die pagina er komt).

## 4. States

| State | Wanneer | Gedrag |
|---|---|---|
| **Laden** | Pagina is vooraf gerenderd | Geen laadstatus voor de inhoud. Alleen de maatkiezer, "Vraag kopiëren" en "mijn schoen" zijn client-side; foto's krijgen vaste afmetingen (`width`/`height`), zodat er geen verschuiving is |
| **Weinig data** | Een subjectief kenmerk zonder bronnen | Tegel: "–" + "Nog geen oordeel". Ontbreken demping én responsiviteit, dan blijven de tegels staan (de vraag is relevant; het antwoord is "nog niet") |
| **1 bron** | `source_count = 1` | Het bereik van die bron, met "gebaseerd op 1 bron" (D2). Geen andere styling; de tekst is de waarschuwing |
| **Reviewers verschillen** | Markering `tegenspraak` of `uitschieter` (D10) | Publiek (D22): regel "Reviewers verschillen" onder het bronlabel, in tegel en lijst. In de bronverdeling "wijkt af" bij de uitschieter; alle bronnen met link |
| **Alleen fabrikant, geen reviewers** | Score komt alleen uit een fabrikantlabel | Bronlabel "gebaseerd op 1 bron (Nike)". Sectie Reviews: "Nog geen geschreven reviews van onze reviewers." + eventueel "Ook op video". Pros & cons en samenvatting kunnen ontbreken: secties weglaten |
| **Geen reviewers, geen video's** | – | Sectie Reviews toont alleen de zin "Nog geen reviews. We voegen ze toe zodra reviewers deze schoen getest hebben." |
| **Waarde gemeten door reviewer** | `entry_method = reviewer_meting` (D3) | Waarde met label "gemeten door {reviewer}" (link naar de review); overal zichtbaar, ook in tabellen |
| **Schatting** | Gewicht niet in referentiemaat, berekende drop | `≈` + "schatting" in het label |
| **Op voorraad** | Merkwebsite toont voorraad voor land × gender, gecontroleerd ≤ 48 uur (A8.1) | "● Op voorraad bij Nike ↗" (positive), adviesprijs, "Gecontroleerd op {datum}", AI-knop |
| **Nu niet op voorraad** | Productpagina bestaat, geen voorraad in het gekozen land × gender (A8.3) | "● Nu niet op voorraad bij Nike ↗" (warning) + "Andere winkels kunnen hem nog hebben." AI-knop blijft. Is hij in een ander land wel op voorraad, dan een regel "Wel op voorraad bij Nike in DE" als knop die het land wisselt |
| **Niet op de merkwebsite voor dit land** | Productpagina ontbreekt in dit land, maar bestaat elders (dus niet gearchiveerd) | "Niet op de website van Nike voor BE" (content.tertiary, zonder punt-kleur), geen link. AI-knop blijft (andere winkels kunnen hem leveren) |
| **Beschikbaarheid onbekend** | Laatste geslaagde controle > 48 uur | "● Beschikbaarheid onbekend · laatste controle 3 dagen geleden" (warning, tekst draagt de betekenis). Link naar de merkpagina blijft. AI-knop blijft |
| **Geen adviesprijs** | Merk publiceert geen prijs voor land × gender | Tweede regel toont alleen de gender. In de AI-vraag vervalt het deel tussen haakjes (§3.1.1) |
| **Niet meer verkrijgbaar** | `sales_status = niet_meer_verkrijgbaar` (archief) | Status-banner onder de H1: "**Niet meer verkrijgbaar.** Nike verkoopt deze schoen niet meer. De gegevens blijven staan om te vergelijken." Beschikbaarheidsregel, adviesprijs en AI-knop vervallen. **Alternatieven schuiven naar plek 3** (D22), direct na de kerncijfers, met kop "Verkrijgbare alternatieven". Reviews en specs blijven. In zoekresultaten lager, met het label |
| **Geen voorganger** | `predecessor_id` leeg of voorganger niet in de database | Sectie "Wat is nieuw" en het anker in de sectienav vervallen. Geen lege staat |
| **Minder dan 3 alternatieven** | Dekking < 70 % voor kandidaten (A6.1) | Toon wat er is. Nul: "Nog te weinig gegevens om vergelijkbare schoenen te kiezen." en de knop "Vergelijk in tabel" vervalt; "Voeg mijn schoen toe" blijft |
| **Eén gender** | `genders` heeft één waarde | Geen toggle, statisch label |
| **Geen foto** | `product_image` ontbreekt | Fotovlak met de tekst "Geen foto beschikbaar" (`caption`), zelfde afmeting |
| **Fout** | Pagina niet gevonden | 404 in de paginataal: "Deze schoen kennen we niet (meer)." + zoekveld |
| **Fout client-side** | Maatkiezer, kopiëren of mijn schoen werkt niet | Inhoud blijft staan; standaardmaat blijft zichtbaar en staat in de AI-vraag. Kopiëren mislukt: de textarea "Vraag bekijken" gaat open, zodat de bezoeker zelf kan kopiëren. Geen foutmelding over iets dat de bezoeker niet vroeg |
| **Zonder JavaScript** | – | Alles leesbaar; toggles, land en de AI-keuze werken (HTML + CSS). AI-links voor alle 6 combinaties land × gender met de standaardmaat; vraag kopiëren via de textarea. Maatkiezer toont de standaardmaat en een tabel "Gewicht per maat" in de specs |

## 5. Wireframe mobiel (375 px)

```
┌─────────────────────────────────────────┐
│ Comparun              🔍   EN  │ header 56, sticky
├─────────────────────────────────────────┤
│ Overzicht  Reviews  Alternatieven  Specs│ sectienav 44, sticky
├─────────────────────────────────────────┤
│ Nike                                    │
│ Vomero 18                               │ H1 28/36, 700
│ ┌──────────────┬──────────────┐         │
│ │■ Heren       │  Dames       │         │ segmented 44
│ └──────────────┴──────────────┘         │
│ ┌─────────────────────────────────────┐ │
│ │                                     │ │
│ │            [productfoto]            │ │ fotovlak 4:3, max 220
│ │                                     │ │
│ └─────────────────────────────────────┘ │
│ Kopen in  ┌─────┬─────┬─────┐           │
│           │■ NL │ BE  │ DE  │           │ segmented 44
│           └─────┴─────┴─────┘           │
│ ● Op voorraad bij Nike ↗                │ label 16/24
│ Heren · Adviesprijs € 160               │ bodyS
│ Gecontroleerd op 1 dec. 2026            │ caption
│ ┌─────────────────────────────────────┐ │
│ │ Vind de beste prijs met je AI-ass… ⌄│ │ secundair 48
│ └─────────────────────────────────────┘ │
│                                         │
│ ┌──────────────────┐┌──────────────────┐│
│ │Demping        (?)││Responsiviteit (?)││
│ │8–10 /10          ││(energieteruggave)││
│ │░░░░░░░███        ││5–7 /10           ││
│ │3 bronnen         ││░░░░███░░░        ││
│ │                  ││3 bronnen         ││
│ └──────────────────┘└──────────────────┘│
│ ┌──────────────────┐┌──────────────────┐│
│ │Drop           (?)││Gewicht        (?)││
│ │10 mm             ││≈ 295 g           ││
│ │Bron: Nike        ││schatting, EU 42 ⌄││
│ └──────────────────┘└──────────────────┘│
│ Gebruik     [Rustig/dagelijks]          │
│             [Lange duurloop] [Herstel]  │
│                                         │
│ Samenvatting                            │ H2
│ …                                       │
│ Pluspunten / Minpunten                  │
│ …                                       │
│ Wat reviewers zeggen                    │ H2
│ …                                       │
│ Lijkt op                                │ H2
│ …                                       │
│ Wat is nieuw t.o.v. Vomero 17           │ H2 (alleen met voorganger)
│ Alle kenmerken                          │ H2
│ Over deze gegevens                      │
├─────────────────────────────────────────┤
│ footer: taal · land · hoe we werken     │
└─────────────────────────────────────────┘
```

**AI-prijszoeker open** (mobiel):
```
│ ┌─────────────────────────────────────┐ │
│ │ Vind de beste prijs met je AI-ass… ⌃│ │
│ └─────────────────────────────────────┘ │
│ Je vraagt naar: Vomero 18 · Heren ·     │ bodyS
│ EU 42 ⌄ · NL                            │ "EU 42" opent de maatkiezer
│ ─────────────────────────────────────── │
│ ChatGPT            Openen met vraag ↗   │ rij 48
│ Claude             Openen met vraag ↗   │ rij 48
│ Perplexity         Openen met vraag ↗   │ rij 48
│ ─────────────────────────────────────── │
│ Andere assistent?  [Vraag kopiëren]     │ 44
│ ▸ Vraag bekijken                        │ 44, <details> met textarea
│ Je verlaat deze site. De vraag gaat     │ caption
│ alleen naar de assistent die je kiest;  │
│ wij sturen niets door en verdienen er   │
│ niets aan. Controleer prijs en voorraad │
│ altijd zelf bij de winkel.              │
```

## 6. Wireframe desktop (≥ 1136 px)

```
┌──────────────────────────────────────────────────────────────────────────────┐
│ Comparun        [Zoek een schoen…                       ]   EN | NL │
├──────────────────────────────────────────────────────────────────────────────┤
│ ┌──────────────────────────────┐  Nike                                       │
│ │                              │  Vomero 18                    H1 36/44, 700 │
│ │        [productfoto]         │  [■ Heren | Dames]                          │
│ │                              │  Kopen in [■ NL | BE | DE]                  │
│ │                              │  ● Op voorraad bij Nike ↗                   │
│ └──────────────────────────────┘  Heren · Adviesprijs € 160 · Gecontr. 1 dec.│
│        5 kolommen                 [ Vind de beste prijs met je AI-assistent ⌄]│
│                                   ┌─────────┬─────────┬─────────┬─────────┐  │
│                                   │Demping  │Respons. │Drop     │Gewicht  │  │
│                                   │8–10 /10 │5–7 /10  │10 mm    │≈ 295 g  │  │
│                                   └─────────┴─────────┴─────────┴─────────┘  │
│                                   Gebruik [..][..][..]                       │
│                                         7 kolommen                           │
├──────────────────────────────────────────────────────────────────────────────┤
│ Samenvatting (max. 68 tekens breed)                                          │
│ Pluspunten                         | Minpunten                               │
│ Wat reviewers zeggen (2 kolommen citaten)                                    │
│ Lijkt op (3 kaarten naast elkaar)                                            │
│ Wat is nieuw (tabel, 8 kolommen breed)                                       │
│ Alle kenmerken (Gevoel | Specs naast elkaar, Pasvorm eronder)                │
│                              12 kolommen                                     │
└──────────────────────────────────────────────────────────────────────────────┘
```
- Header met zoekveld inline; geen sectienav (de kop met beschikbaarheid staat al in beeld, de rest is één scroll).
- **Geen zijkolom meer**: de sticky winkelkolom verviel met D19. Secties met een raster gebruiken de volle 12 kolommen; lopende tekst blijft max. 68 tekens breed.
- De AI-prijszoeker klapt open binnen de rechterkolom van de kop (7 kolommen) en duwt de kerncijfers omlaag; geen overlay.
- Tablet (600–1135): mobiel ontwerp, maar kerncijfers 4 naast elkaar, pros/cons naast elkaar, alternatieven 2 + 1.

## 7. Interactie en toegankelijkheid
- Toggle, land en maat: radio-groepen; pijltjestoetsen binnen de groep. Een wijziging verplaatst de focus niet en verandert alleen waarden; een `aria-live="polite"`-regio meldt kort, bijv. "Gewicht 263 g, dames EU 39, opgave Nike" of "Op voorraad bij Nike in België".
- AI-prijszoeker: `<details>`/`<summary>`; de summary is de knop (min. 48 px). Na openen blijft de focus op de summary; Tab gaat naar de velden en de links. Elke assistent-link heeft de toegankelijke naam "{Naam}: openen met ingevulde vraag (opent externe site)".
- Uitlegknoppen: popover; focus naar de popover, Esc sluit en zet focus terug.
- Sectienav: ankers; `scroll-padding-top: 100px`.
- Alle externe links: `↗` (in het font) met verborgen tekst "(opent externe site)"; openen in hetzelfde tabblad (voorspelbaar; de bezoeker kiest zelf).
- Citaten in een andere taal: `lang`-attribuut op het origineel.

## 8. Open punten
1. **Prefill-links AI-assistenten**: te verifiëren door frontend (§3.1.1). Geen PO-beslissing nodig, tenzij een assistent helemaal niet werkt en de PO een andere wil.

Afgehandeld (D23–D26): accentkleur kobaltblauw 70% verzadiging, naam Comparun, pagina "Hoe we werken" in de MVP, label "Ondergrond" verborgen.

Afgehandeld (D22): volgorde, archief → alternatieven op plek 3, standaardmaat heren EU 42 / dames EU 39, "Reviewers verschillen" publiek, adviesprijs volgt de toggle. "Voeg mijn schoen toe" wordt alleen getoond als de optionele functie gebouwd is (A10); geen open punt.

## 9. Wat frontend van backend nodig heeft (aanvulling op het contract, data-model §11)
- **Gewicht per maat** voor alle maten in het maatbereik, per gender, in EU/US/UK, plus de referentiemaat. Ofwel de lijst, ofwel `size_chart` + formule (`weight-interp-v1`). Voorkeur UX: de lijst in de HTML, zodat de maatkiezer zonder fetch werkt. De maattabel is ook nodig om een US/UK-keuze naar EU om te rekenen voor de AI-vraag.
- **Bronverdeling** per subjectief kenmerk: per bron naam, type (fabrikant/reviewer), bereik, URL, markering uitschieter/tegenspraak.
- **Bron per objectieve waarde** met `entry_method` (voor "gemeten door …" en "schatting").
- **Taal van elk citaat** en de vertaling in de paginataal; `related_video_url`.
- **Video-only reviewers** per schoen (naam + URL), los van de scorende reviews.
- **Beschikbaarheid bij de merkwebsite** per land × gender (D19): status (`op_voorraad` / `nu_niet_op_voorraad` / `niet_op_merkwebsite` / onbekend), de URL van de productpagina van het merk voor dat land en die gender, en `checked_at` (laatste geslaagde controle). Geen lijst van aanbieders meer.
- **Adviesprijs** per land × gender (mag leeg zijn), met valuta.
- **Bronnen per pro/con** (review-id's → bronnaam + URL).
- **Likeness**: score, coverage als "x van 9", uitlegzin EN/NL.
- **"Wat is nieuw"**: waarden van beide versies en de verschilzinnen EN/NL.
- **Laatste update** van specs en beschikbaarheid (voor §3.9).
