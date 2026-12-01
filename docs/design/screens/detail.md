# Schermspec: detailpagina

_UX, 1 december 2026. Status: **voorgesteld**. Issue #25. URL: `/nl/schoenen/{slug}`, `/en/shoes/{slug}` ([IA](../information-architecture.md))._

Componenten: [design system §8](../design-system.md#8-componenten). Teksten: [jargon](../jargon.md). Mock: [`mockups/detail.html`](../mockups/detail.html) (statisch, illustratieve data). Data: `ShoeDetail` (data-model §11).

---

## 1. Doel

Eén pagina die per schoen vier vragen beantwoordt, in deze volgorde:
1. **Is dit mijn soort schoen?** Kerncijfers, labels, samenvatting.
2. **Wat vinden reviewers?** Pros & cons, citaten, bereiken met bronnen.
3. **Kan ik hem kopen?** Beschikbaarheid in mijn land, adviesprijs.
4. **Wat lijkt erop?** Top 3 alternatieven, vergelijking, wat is nieuw.

Wie dieper wil: alle kenmerken met bronverdeling ("stats for nerds") onderaan.

## 2. Inhoud in volgorde van belangrijkheid (mobiel, 375 px)

| # | Sectie | Inhoud | Bron (besluit) |
|---|---|---|---|
| 1 | **Kop** | Merk (label), naam (H1), status-banner indien nodig, toggle heren/dames, productfoto, regel beschikbaarheid ("Op voorraad in NL bij 4 winkels ↓"), adviesprijs | A2.6, A8, brief |
| 2 | **Kerncijfers** | 4 tegels: Demping, Responsiviteit (energieteruggave), Drop, Gewicht (≈ in jouw maat). Daaronder de labels Ondergrond en Gebruik | A3.5, A6.4 |
| 3 | **Samenvatting** | Eigen tekst van 4 regels | A9.2 |
| 4 | **Pluspunten en minpunten** | Max. 3 + 3, met bronnen per punt | D6 |
| 5 | **Winkels** | Land NL/BE/DE, merkwebsite eerst, 3–4 aanbieders, adviesprijs, tijdstip van controle | A8, D16 |
| 6 | **Reviews** | Per reviewer: naam, uitgelicht citaat (+ vertaling), links naar artikel en video. Daaronder "Ook op video" (video-only reviewers) | A9.3, D14, ADR-0004 |
| 7 | **Alternatieven** | Top 3 met likeness-score, uitlegzin, "gebaseerd op x van 9 kenmerken"; knop "Vergelijk in tabel"; link "Voeg mijn schoen toe" | A6.1, A10 |
| 8 | **Wat is nieuw** | Tabel t.o.v. de voorganger (stack hiel, stack voorvoet, drop, gewicht, foam, plaat) met verschilzinnen. Alleen als de voorganger bestaat | A2.9 |
| 9 | **Alle kenmerken** | Gevoel: de 7 subjectieve kenmerken met bereik en bronverdeling. Specs: alle objectieve kenmerken met bron. Pasvorm: maatadvies, breedte-opties, maatbereik | A3.1, A3.2, D3 |
| 10 | **Over deze gegevens** | Laatste update, bronnenbeleid in één zin, link naar "Hoe we werken" | brief |

Waarom deze volgorde:
- **Winkels (5) vóór reviews (6)**: de brief noemt beschikbaarheid de prioriteit. Bovenaan staat al een regel met de status en een sprong naar de winkels, dus wie wil kopen hoeft niet te scrollen.
- **Alternatieven (7) na reviews**: eerst weten wat deze schoen is, dan vergelijken.
- **Wat is nieuw (8)** is een vraag van wie de vorige versie kent; compact en boven de diepte.

## 3. Sectie per sectie

### 3.1 Kop
- **Merk** (`label`, content.secondary) boven de **naam** (H1, `headingXL`).
- **Toggle heren/dames** (segmented, 44 px) direct onder de naam, omdat hij de foto, het gewicht, het maatbereik en de winkels verandert (A2.6). Standaard: de laatst gekozen waarde, anders heren. Eén gender: statisch label ("Heren").
- **Foto** op het fotovlak, verhouding 4:3, volle breedte, max. 220 px hoog op mobiel. Alt-tekst: "Nike Vomero 18, heren" (geen colorway-beschrijving). Foto volgt de toggle (D13); is er maar één foto, dan blijft die staan.
- **Beschikbaarheidsregel**: één regel met een anker naar §3.5. Voorbeelden: "Op voorraad in NL bij 4 winkels ↓" / "Nu niet op voorraad in NL ↓" / "Niet meer verkrijgbaar". Daarachter "Adviesprijs € 160" (secundair, brief).
- Geen deelknop, geen favoriet, geen sterren (niet in de MVP; niets om te bewaren zonder login).

### 3.2 Kerncijfers
Raster 2 × 2 (`StatTile`):
| Tegel | Waarde | Label eronder |
|---|---|---|
| Demping | `8–10 /10` + balk | "3 bronnen" / "gebaseerd op 1 bron" |
| Responsiviteit (energieteruggave) | `5–7 /10` + balk | idem |
| Drop | `10 mm` | "Bron: Nike" of "berekend uit stack · schatting" |
| Gewicht | `≈ 295 g` | "schatting voor EU 42 ▾" (knop: maatkiezer) |

- De tegelnaam "Responsiviteit (energieteruggave)" is lang; op 343 px breed (2 kolommen van 163 px) breekt hij over twee regels. Toegestaan; alle tegels houden dezelfde hoogte (grid, `align-items: stretch`).
- **Gewicht in jouw maat**: standaard heren EU 42 / dames EU 39 (zie open punt 3). In de referentiemaat van de fabrikant geen ≈ maar "opgave Nike, EU 44". Maat kiezen via de maatkiezer (EU standaard, US/UK als optie, A7.2). De gewichten voor alle maten in het maatbereik staan in de HTML (geen fetch).
- Elke tegel heeft een uitlegknop (?) met de jargontekst.
- **Labels** onder de tegels:
  ```
  Ondergrond  [Weg]
  Gebruik     [Rustig/dagelijks] [Lange duurloop] [Herstel]
  ```
  In de MVP is ondergrond altijd "Weg"; het label staat er toch, omdat A3.5 het vraagt en het straks bij trail betekenis krijgt. (Zie open punt 6.)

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

### 3.5 Winkels (`AvailabilityList`)
- Kop "Waar te koop" + land-segmented (NL/BE/DE) + regel "Op voorraad bij 4 van 5 winkels · Adviesprijs € 160".
- Lijst: merkwebsite eerst, dan de aanbieders (D16). Op voorraad boven niet op voorraad.
- Onder de lijst: "Gecontroleerd: vandaag 06:12 · Heren". Ouder dan 48 uur: zie state "onbekend".
- Volgt de toggle heren/dames.

### 3.6 Reviews
- Kop "Wat reviewers zeggen" + één zin: "Scores komen alleen uit geschreven reviews van reviewers die de schoen zelf liepen." (ADR-0004: de bezoeker moet zien dat video's niet meetellen.)
- Per reviewer een `Quote`-blok (origineel, taal, vertaling, links). Volgorde: paginataal eerst, dan de rest alfabetisch. Mobiel onder elkaar; desktop in 2 kolommen ("naast elkaar", brief).
- **Ook op video**: lijst van video-only reviewers met links, met de zin "Deze video's tellen niet mee in de scores."

### 3.7 Alternatieven
- Kop "Lijkt op". Drie `AlternativeCard`s in volgorde van score.
- GTX-variant: de uitlegzin begint met "Zelfde schoen met waterdichte upper" (A2.5); geen extra badge.
- Knop "Vergelijk in tabel" → `/nl/vergelijk/{slug}`. Link "Voeg mijn schoen toe" (A10; alleen als die functie gebouwd is).
- Onder de kaarten (`caption`): "Alleen schoenen die nu verkrijgbaar zijn. Andere versies van dezelfde schoen tellen niet mee." (D7, D8).

### 3.8 Wat is nieuw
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

### 3.9 Alle kenmerken ("stats for nerds")
Drie groepen, elk een kop; de groepen zijn **open** (geen uitklapper om de groep zelf, om zoeken met Ctrl+F en schermlezers niet te hinderen). Alleen de bronverdeling per kenmerk klapt uit.

**Gevoel (reviewers en fabrikant)**: 7 regels (`RangeValue` in lijstvorm):
```
Demping (?)                         8–10 /10
░░░░░░░███                          3 bronnen ▾
Zachtheid (?)                        6–8 /10
…
Zoolduurzaamheid (?)                    – 
Nog geen oordeel: alleen na echte kilometers.
```
Volgorde: demping, responsiviteit, zachtheid, stabiliteit, afwikkeling, breedte voorvoet, zoolduurzaamheid.

**Specs** (tabel 2 kolommen, met bronlabel onder de waarde):
stack hiel, stack voorvoet, drop, gewicht (referentie fabrikant + ≈ jouw maat), foam (per foam: naam + type uit de foamlijst, bijv. "ZoomX · PEBA", "ReactX · EVA"), plaat, rocker, steuntype, materiaal upper, rubberdekking buitenzool, opgegeven levensduur (als die er is), ondergrond.

**Pasvorm**: maatadvies ("Valt normaal · 3 reviewers" / "wisselend", D12), breedte voorvoet (verwijzing naar het bereik hierboven), breedte-opties ("Normaal, Wide"), maatbereik (volgt de toggle, in het gekozen maatsysteem).

### 3.10 Over deze gegevens
`caption`: "Specs: Nike (bijgewerkt 1 dec. 2026). Reviews: 3 geschreven reviews. Beschikbaarheid: dagelijks gecontroleerd." + link "Hoe we werken" (als die pagina er komt).

## 4. States

| State | Wanneer | Gedrag |
|---|---|---|
| **Laden** | Pagina is vooraf gerenderd | Geen laadstatus voor de inhoud. Alleen de maatkiezer en "mijn schoen" zijn client-side; foto's krijgen vaste afmetingen (`width`/`height`), zodat er geen verschuiving is |
| **Weinig data** | Een subjectief kenmerk zonder bronnen | Tegel: "–" + "Nog geen oordeel". Ontbreken demping én responsiviteit, dan blijven de tegels staan (de vraag is relevant; het antwoord is "nog niet") |
| **1 bron** | `source_count = 1` | Het bereik van die bron, met "gebaseerd op 1 bron" (D2). Geen andere styling; de tekst is de waarschuwing |
| **Bronnen verschillen** | Markering `tegenspraak` of `uitschieter` (D10) | Voorstel: regel "Reviewers verschillen" onder het bronlabel; in de bronverdeling "wijkt af" bij de uitschieter. Zie open punt 4 |
| **Alleen fabrikant, geen reviewers** | Score komt alleen uit een fabrikantlabel | Bronlabel "gebaseerd op 1 bron (Nike)". Sectie Reviews: "Nog geen geschreven reviews van onze reviewers." + eventueel "Ook op video". Pros & cons en samenvatting kunnen ontbreken: secties weglaten |
| **Geen reviewers, geen video's** | – | Sectie Reviews toont alleen de zin "Nog geen reviews. We voegen ze toe zodra reviewers deze schoen getest hebben." |
| **Waarde gemeten door reviewer** | `entry_method = reviewer_meting` (D3) | Waarde met label "gemeten door {reviewer}" (link naar de review); overal zichtbaar, ook in tabellen |
| **Schatting** | Gewicht niet in referentiemaat, berekende drop | `≈` + "schatting" in het label |
| **Nu niet op voorraad** | `nu_niet_op_voorraad` in het gekozen land (A8.3) | Kopregel: "Nu niet op voorraad in NL". Winkellijst: alle winkels met "Niet op voorraad", merkwebsite als link ("Bekijk bij Nike ↗"). Onder de lijst: status van de andere landen ("Wel op voorraad in DE →" schakelt het land) |
| **Beschikbaarheid onbekend** | Geen waarneming ≤ 48 uur | "Beschikbaarheid nu onbekend (laatste controle: 3 dagen geleden)." in warning-kleur met tekst. Winkels als gewone links zonder status |
| **Niet meer verkrijgbaar** | `sales_status = niet_meer_verkrijgbaar` (archief) | Status-banner onder de H1: "**Niet meer verkrijgbaar.** Nike verkoopt deze schoen niet meer. De gegevens blijven staan om te vergelijken." Kopregel en winkelsectie vervallen (geen adviesprijs). **Alternatieven schuiven naar plek 3**, direct na de kerncijfers, met kop "Verkrijgbare alternatieven". Reviews en specs blijven. In zoekresultaten lager, met het label |
| **Geen voorganger** | `predecessor_id` leeg of voorganger niet in de database | Sectie "Wat is nieuw" en het anker in de sectienav vervallen. Geen lege staat |
| **Minder dan 3 alternatieven** | Dekking < 70 % voor kandidaten (A6.1) | Toon wat er is. Nul: "Nog te weinig gegevens om vergelijkbare schoenen te kiezen." en de knop "Vergelijk in tabel" vervalt; "Voeg mijn schoen toe" blijft |
| **Eén gender** | `genders` heeft één waarde | Geen toggle, statisch label |
| **Geen foto** | `product_image` ontbreekt | Fotovlak met de tekst "Geen foto beschikbaar" (`caption`), zelfde afmeting |
| **Fout** | Pagina niet gevonden | 404 in de paginataal: "Deze schoen kennen we niet (meer)." + zoekveld |
| **Fout client-side** | Maatkiezer of mijn schoen laadt niet | Inhoud blijft staan; standaardmaat blijft zichtbaar. Geen foutmelding over iets dat de bezoeker niet vroeg |
| **Zonder JavaScript** | – | Alles leesbaar; toggles en land werken (CSS). Maatkiezer toont standaardmaat en een tabel "Gewicht per maat" in de specs |

## 5. Wireframe mobiel (375 px)

```
┌─────────────────────────────────────────┐
│ Schoenvergelijker              🔍   NL ▾│ header 56, sticky
├─────────────────────────────────────────┤
│ Overzicht  Winkels  Reviews  Altern. Sp│ sectienav 44, sticky, scrollt →
├─────────────────────────────────────────┤
│ Nike                                    │
│ Vomero 18                               │ H1 28/36
│ ┌──────────────┬──────────────┐         │
│ │■ Heren       │  Dames       │         │ segmented 44
│ └──────────────┴──────────────┘         │
│ ┌─────────────────────────────────────┐ │
│ │                                     │ │
│ │            [productfoto]            │ │ fotovlak 4:3
│ │                                     │ │
│ └─────────────────────────────────────┘ │
│ ● Op voorraad in NL bij 4 winkels ↓     │
│ Adviesprijs € 160                       │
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
│ │Bron: Nike        ││schatting, EU 42 ▾││
│ └──────────────────┘└──────────────────┘│
│ Ondergrond  [Weg]                       │
│ Gebruik     [Rustig/dagelijks]          │
│             [Lange duurloop] [Herstel]  │
│                                         │
│ Samenvatting                            │ H2
│ Een zwaar gedempte trainer voor rustige │
│ en lange kilometers. …                  │ 4 regels
│ Door ons, op basis van 3 reviews.       │
│                                         │
│ Pluspunten                              │
│ + Veel demping voor lange duurlopen     │
│   Believe in the Run, WearTesters       │
│ Minpunten                               │
│ − Zwaarder dan de Vomero 17             │
│   Believe in the Run                    │
│                                         │
│ Waar te koop                            │ H2
│ ┌───────┬───────┬───────┐               │
│ │■ NL   │  BE   │  DE   │               │
│ └───────┴───────┴───────┘               │
│ 4 van 5 op voorraad · Adviesprijs € 160 │
│ ─────────────────────────────────────── │
│ Nike (merkwebsite)    Op voorraad    ↗ │ rij 48
│ Zalando               Op voorraad    ↗ │
│ Runnersworld          Op voorraad    ↗ │
│ Intersport            Op voorraad    ↗ │
│ Sport 2000            Niet op voorraad  │
│ Gecontroleerd vandaag 06:12 · Heren     │
│                                         │
│ Wat reviewers zeggen                    │ H2
│ Scores komen alleen uit geschreven      │
│ reviews …                               │
│ WearTesters                             │
│ "The cushion is ridiculous, …"          │
│ Lees review ↗                           │
│ ─────────────────────────────────────── │
│ Correr una Maratón · Spaans             │
│ "La amortiguación es …"                 │
│ Vertaling: "De demping is …"            │
│ Lees review ↗   Bekijk video ↗          │
│ Ook op video: Ben Parkes ↗ (telt niet   │
│ mee in de scores)                       │
│                                         │
│ Lijkt op                                │ H2
│ ┌────┐ Saucony Triumph 23               │
│ │foto│ 89% gelijk                       │
│ └────┘ Vergelijkbare responsiviteit en  │
│        zelfde drop, maar iets lichter … │
│        Gebaseerd op 8 van 9 kenmerken   │
│ (2 × herhaald)                          │
│ [      Vergelijk in tabel       ]       │
│ Voeg mijn schoen toe                    │
│                                         │
│ Wat is nieuw t.o.v. Vomero 17           │ H2 (alleen met voorganger)
│ (tabel 4 kolommen)                      │
│                                         │
│ Alle kenmerken                          │ H2
│ Gevoel                                  │ H3
│ Demping (?)                   8–10 /10  │
│ ░░░░░░░███                  3 bronnen ▾ │
│ … 7 regels                              │
│ Specs                                   │ H3
│ Stack hiel           46 mm              │
│                      gemeten door BITR  │
│ …                                       │
│ Pasvorm                                 │ H3
│ Maatadvies           Valt normaal       │
│ …                                       │
│ Over deze gegevens                      │
├─────────────────────────────────────────┤
│ footer: taal · land · hoe we werken     │
└─────────────────────────────────────────┘
```

## 6. Wireframe desktop (≥ 1136 px)

```
┌──────────────────────────────────────────────────────────────────────────────┐
│ Schoenvergelijker        [Zoek een schoen…                       ]   EN | NL │
├──────────────────────────────────────────────────────────────────────────────┤
│ ┌──────────────────────────────┐  Nike                                       │
│ │                              │  Vomero 18                         H1 36/44 │
│ │        [productfoto]         │  [■ Heren | Dames]                          │
│ │                              │  ● Op voorraad in NL bij 4 winkels ↓        │
│ │                              │  ┌─────────┬─────────┬─────────┬─────────┐  │
│ └──────────────────────────────┘  │Demping  │Respons. │Drop     │Gewicht  │  │
│        5 kolommen                 │8–10 /10 │5–7 /10  │10 mm    │≈ 295 g  │  │
│                                   └─────────┴─────────┴─────────┴─────────┘  │
│                                   Ondergrond [Weg]  Gebruik [..][..][..]     │
│                                         7 kolommen                           │
├──────────────────────────────────────────────┬───────────────────────────────┤
│ Samenvatting                                 │ Waar te koop      (sticky)    │
│ Pluspunten          | Minpunten              │ [NL|BE|DE]                    │
│ Wat reviewers zeggen (2 kolommen citaten)    │ Nike (merkwebsite)  ✓  ↗      │
│ Lijkt op (3 kaarten naast elkaar)            │ Zalando             ✓  ↗      │
│ Wat is nieuw                                 │ …                             │
│ Alle kenmerken (Gevoel | Specs naast elkaar) │ Adviesprijs € 160             │
│              8 kolommen                      │        4 kolommen             │
└──────────────────────────────────────────────┴───────────────────────────────┘
```
- Header met zoekveld inline; geen sectienav (de winkels staan al in beeld).
- De winkelkolom is `position: sticky` vanaf de samenvatting en scrollt mee tot het einde van de hoofdkolom.
- Tablet (600–1135): mobiel ontwerp, maar kerncijfers 4 naast elkaar, pros/cons naast elkaar, alternatieven 2 + 1.

## 7. Interactie en toegankelijkheid
- Toggle, land en maat: radio-groepen; pijltjestoetsen binnen de groep. Een wijziging verplaatst de focus niet en verandert alleen waarden; een `aria-live="polite"`-regio meldt kort "Gewicht 263 g, dames EU 39, opgave Nike".
- Uitlegknoppen: popover; focus naar de popover, Esc sluit en zet focus terug.
- Sectienav: ankers; `scroll-padding-top: 100px`.
- Alle externe links: `↗` met verborgen tekst "(opent externe site)"; openen in hetzelfde tabblad (voorspelbaar; de bezoeker kiest zelf).
- Citaten in een andere taal: `lang`-attribuut op het origineel.

## 8. Open punten (voor de PO, via de PM)
1. **Volgorde winkels vóór reviews.** De brief noemt beschikbaarheid de prioriteit; UX zet de winkelsectie op plek 5 met een regel bovenaan. Akkoord, of hoger?
2. **Archief: alternatieven naar boven.** Bij "niet meer verkrijgbaar" schuiven de alternatieven naar plek 3. Ontwerpkeuze binnen de brief; ter bevestiging.
3. **Standaardmaat voor het gewicht** vóór de bezoeker een maat kiest: heren EU 42 (vergelijkingsmaat, A7.2) en dames **EU 39** (aanname; geen besluit).
4. **Tegenspraak en uitschieters publiek tonen?** D10 markeert ze voor de PO. Voorstel: op de site de neutrale regel "Reviewers verschillen". Niet besloten.
5. **Adviesprijs per gender.** Het datamodel staat een prijs per gender toe; als die verschilt, volgt de prijs de toggle. Bevestigen.
6. **Label "Ondergrond"** is in de MVP altijd "Weg" (A5.4) en beantwoordt dus geen vraag. A3.5 vraagt het wel. Voorstel: tonen zoals besloten; heroverwegen als de PO het overbodig vindt.
7. **"Voeg mijn schoen toe"** alleen tonen als de optionele functie gebouwd is (A10).

## 9. Wat frontend van backend nodig heeft (aanvulling op het contract, data-model §11)
- **Gewicht per maat** voor alle maten in het maatbereik, per gender, in EU/US/UK, plus de referentiemaat. Ofwel de lijst, ofwel `size_chart` + formule (`weight-interp-v1`). Voorkeur UX: de lijst in de HTML, zodat de maatkiezer zonder fetch werkt.
- **Bronverdeling** per subjectief kenmerk: per bron naam, type (fabrikant/reviewer), bereik, URL, markering uitschieter/tegenspraak.
- **Bron per objectieve waarde** met `entry_method` (voor "gemeten door …" en "schatting").
- **Taal van elk citaat** en de vertaling in de paginataal; `related_video_url`.
- **Video-only reviewers** per schoen (naam + URL), los van de scorende reviews.
- **Beschikbaarheid** per land × gender: status, lijst aanbieders met `is_brand_store`, per aanbieder in_stock en URL, en `checked_at`.
- **Bronnen per pro/con** (review-id's → bronnaam + URL).
- **Likeness**: score, coverage als "x van 9", uitlegzin EN/NL.
- **"Wat is nieuw"**: waarden van beide versies en de verschilzinnen EN/NL.
- **Laatste update** van specs en beschikbaarheid (voor §3.10).
