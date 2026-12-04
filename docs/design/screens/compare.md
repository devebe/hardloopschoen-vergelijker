# Schermspec: vergelijking

_UX, 1 december 2026. Status: **voorgesteld**. Issue #30. URL: `/nl/vergelijk/{slug}`, `/en/compare/{slug}`, optioneel `?mine={slug}` ([IA §3, §6](../information-architecture.md))._

Componenten: [design system §8](../design-system.md#8-componenten), vooral `ComparisonTable` (§8.8, Base Web Table), `AlternativeCard` in lijstvorm (§8.14), `Layer` (§8.24, Drawer/Modal), `SearchSuggestions` (§8.21), `DiffToggle` (§8.25, Checkbox) en `AiLabel` (§8.31). Header, menu en footer: §8.27–8.29. Mock: [`mockups/compare.html`](../mockups/compare.html) (statisch, illustratieve data; in de mockbalk thema, states en "gekozen: heren/dames"). Data: `ComparisonRow` en `likeness_result` (data-model §8, §11).

**Bijgewerkt na D28–D32**
- **Gewicht en adviesprijs volgen de heren/dames-keuze** (D30): heren EU 42 of dames EU 39. De likeness blijft rekenen op heren EU 42 (A7.2 gaat over de berekening).
- **AI-label** boven de tabel: "Scores met AI uit reviews gehaald, gecontroleerd door een mens" (D28). De likeness-score en de uitlegzin krijgen **geen** label: die komen uit een vaste rekenregel en vaste zinspatronen (A9.1).
- Header met menu, footer, Base Web-iconen; "Kies je schoen" is een `Layer` (Drawer/Modal).

---

## 1. Doel

Eén pagina die de vraag **"Wat lijkt erop, en hoe verhouden ze zich?"** beantwoordt met cijfers naast elkaar:
1. **Welke schoenen lijken erop, en waarom?** De top 3 met likeness-score, uitlegzin en dekking.
2. **Waar verschillen ze precies?** Alle kenmerken naast elkaar, met de verschillen gemarkeerd ten opzichte van deze schoen.
3. **Hoe verhoudt hij zich tot mijn huidige (oude) schoen?** Optioneel een kolom "Mijn schoen" (A10), ook uit het archief.

Wat de pagina **niet** doet: zelf een winnaar aanwijzen. Verschillen zijn geen oordeel ("lichter" is niet "beter"); er is geen groen of rood.

## 2. Inhoud in volgorde van belangrijkheid (mobiel, 375 px)

| # | Element | Inhoud | Bron |
|---|---|---|---|
| 1 | **Kop** | Merk (`label`), H1 "{Model} vergelijken" / "Compare the {model}", één regel: "Met de 3 schoenen die er het meest op lijken." Bij archief: `Banner` (status) (DS §8.11) | brief MVP 3, D22 |
| 2 | **Waarom deze schoenen** | Geordende lijst van de top 3: naam (link), "89% gelijk", uitlegzin, "Gebaseerd op 8 van 9 kenmerken". Daaronder de regel over uitsluitingen | A6.1, A2.5, D7, D8 |
| 3 | **Bediening** | `DiffToggle` "Alleen verschillen" en de knop "Voeg mijn schoen toe" (of, als die er al is, niets: "Wijzig" staat in de kolom) | A10 |
| 4 | **Vergelijkingstabel** | Kolommen: deze schoen, top 3, optioneel mijn schoen. Rijgroepen: Kerncijfers · Gevoel · Specs en pasvorm · Kopen | A3.5, A6.2, D19 |
| 5 | **Over deze gegevens** | `caption`: gewicht op heren EU 42 of dames EU 39, bronnen, link "Hoe we vergelijkbare schoenen kiezen" naar `/nl/over#likeness` | A7.2, D25, D30 |

**Waarom de uitleg boven de tabel**: een score als "89% gelijk" zegt weinig zonder de zin erbij. Wie de pagina direct opent (gedeelde link, zoekmachine), ziet eerst wie de alternatieven zijn en waarom; daarna de cijfers. Op 375 × 812 begint de tabelkop nog binnen het eerste scherm (kop ca. 120 px, lijst ca. 290 px, bediening 52 px).

## 3. Sectie per sectie

### 3.1 Kop
- Merk boven de H1, zoals op de detailpagina. H1 in `headingXL` (700): "Vomero 18 vergelijken" / "Compare the Vomero 18".
- Eén regel `body`, content.secondary: "Met de 3 schoenen die er het meest op lijken." / "With the 3 most similar shoes." Bij minder dan 3: zie §6.
- Geen productfoto groot in de kop: de foto's staan klein in de kolomkoppen. De kop beantwoordt alleen "welke vergelijking is dit?".
- **Archief** (deze schoen is niet meer verkrijgbaar): `Banner` (status) onder de H1: "**Niet meer verkrijgbaar.** Nike verkoopt deze schoen niet meer. Hieronder staan verkrijgbare schoenen die erop lijken." De lijst in §3.2 heet dan "Verkrijgbare alternatieven".

### 3.2 Waarom deze schoenen
```
Waarom deze schoenen                               ← H2
1  Saucony Triumph 23                 89% gelijk   ← naam = link naar detail; score dataM
   Vergelijkbare responsiviteit en zelfde drop,    ← bodyS
   maar iets lichter en niet voor herstel.
   Zachtheid nog onbekend.
   Gebaseerd op 8 van 9 kenmerken                  ← caption
2  Puma MagMax Nitro                  84% gelijk
   …
3  Nike Vomero 18 GORE-TEX            82% gelijk
   Zelfde schoen met waterdichte upper, iets       ← GTX benoemd vooraan in de zin (A2.5)
   zwaarder.
   Gebaseerd op 7 van 9 kenmerken
Alleen schoenen die nu verkrijgbaar zijn. Andere   ← caption
versies van de Vomero tellen niet mee; de
waterdichte variant wel.
```
- `<ol>`; het rangnummer is de lijstnummering (content.tertiary, `dataM`).
- De uitlegzin komt uit `likeness_result.explanation_{lang}` (data-model §8.3), **zonder** het voorvoegsel "{score}% gelijk:" (de score staat al rechts). Backend levert de zin met en zonder voorvoegsel, of frontend knipt op de eerste dubbelepunt; voorkeur UX: twee velden (§10).
- "Gebaseerd op x van 9 kenmerken" heeft een uitlegknop (?) met de jargontekst "Gebaseerd op x van 9 kenmerken" (jargon.md §3). Bij 9 van 9 staat de regel er ook (consistent; het is een kwaliteitslabel).
- De score heeft een uitlegknop (?) achter de kop "Waarom deze schoenen" met de jargontekst "% gelijk" (één knop voor de lijst, niet per rij).
- **Uitsluitingsregel** (`caption`, altijd zichtbaar, D7/D8): "Alleen schoenen die nu verkrijgbaar zijn. Andere versies van de {model} tellen niet mee." Staat er een GTX-variant in de top 3, dan erachter: "; de waterdichte variant wel." EN: "Only shoes that are currently available. Other versions of the {model} don't count." / "; the waterproof version does."
- Desktop: de drie items naast elkaar (3 × 4 kolommen), zelfde inhoud.

### 3.3 Bediening
```
[■] Alleen verschillen           [ Voeg mijn schoen toe ]
```
- **`DiffToggle`** (§8.25): een checkbox met label "Alleen verschillen" / "Only differences", tikvlak 44 px. Aan: rijen waarin alle zichtbare kolommen dezelfde waarde hebben, verdwijnen (ook de bijbehorende labelregel). Werkt zonder JavaScript (`:has(#diff:checked)`); de server markeert gelijke rijen voor de kolommen die hij kent. Komt "mijn schoen" erbij, dan berekent JS de markering opnieuw. Een live-regio meldt: "8 rijen verborgen die bij alle schoenen gelijk zijn."
- **AI-label** (DS §8.31, met het EU-basisicoon vooraan, D34) direct onder de bediening, boven de tabel: "Scores met AI uit reviews gehaald, gecontroleerd door een mens" / "Scores taken from reviews with AI, checked by a person", link naar `/nl/over#ai`. Eén label voor de hele tabel, niet per cel. Vervalt als geen enkele kolom reviewer-scores heeft.
- **"Voeg mijn schoen toe"** (secundaire knop, 44 px): opent de laag "Kies je schoen" (§5). Alleen zichtbaar met JavaScript (de functie heeft JS nodig; zonder JS tonen we geen knop die niets doet). Na het toevoegen verdwijnt de knop; wijzigen gaat via de kolomkop.
- Op mobiel staan beide op één regel als het past; anders onder elkaar.

### 3.4 Vergelijkingstabel

#### Kolommen
| Kolom | Kop (van boven naar onder) |
|---|---|
| **Deze schoen** | "Deze schoen" (`caption`, content.secondary) · thumb 56 · merk (`caption`) · naam (`label`, link naar detail) |
| **Alternatief 1–3** | thumb 56 · merk · naam (link) · "89% gelijk" (`dataM`) · "8 van 9 kenmerken" (`caption`) |
| **Mijn schoen** (optioneel, laatste) | "Mijn schoen" (`caption`) · thumb 56 · merk · naam (link) · "Niet meer verkrijgbaar" (`caption`, als archief) · knop "Wijzig" (44 px, tertiair) |

- "Deze schoen" heeft achtergrond `accent.subtle` over de hele kolom en een **2 px accentlijn** boven de kop (DS §8.8). Geen score: het is het referentiepunt.
- "Mijn schoen" heeft geen likeness-score (die wordt alleen voor de top 3 berekend en opgeslagen). Geen plaatsvervanger als "–": het veld ontbreekt gewoon.
- De kolomkop is een `<th scope="col">`; de toegankelijke naam is de naam van de schoen plus de score ("Saucony Triumph 23, 89% gelijk").

#### Rijen (in deze volgorde)
| Groep | Kenmerk (label NL) | Weergave per cel |
|---|---|---|
| **Kerncijfers** | Demping | `RangeValue` in `dataM` + balk + bronlabel |
| | Responsiviteit (energieteruggave) | idem |
| | Drop | `10 mm`; bronlabel alleen als het geen gewone fabrikantwaarde is (zie hieronder) |
| | Gewicht · heren EU 42 (of · dames EU 39) | `≈ 295 g` + "schatting" of "opgave {merk}" |
| | Gebruik | tags (DS §8.7), onder elkaar |
| **Gevoel (reviewers en fabrikant)** | Zachtheid, Stabiliteit (gevoel), Afwikkeling, Breedte voorvoet, Zoolduurzaamheid | `RangeValue` |
| **Specs en pasvorm** | Stack (hiel), Stack (voorvoet) | `46 mm` + bronlabel |
| | Foam (tussenzool) | per foam "ZoomX · PEBA", onder elkaar |
| | Plaat, Rocker, Steuntype, Bovenwerk, Rubber buitenzool | tekst |
| | Maatadvies | "Valt normaal" + "3 reviewers" |
| | Breedtes | "Normaal, Breed (Wide)" |
| **Kopen** | Bij het merk ({land}) | "● Op voorraad" / "● Nu niet op voorraad" / "Niet op de website" / "● Onbekend" / "Niet meer verkrijgbaar"; de status is een link naar de merkpagina (↗) |
| | Adviesprijs ({land}) | `€ 160` of "–" |

- Volgorde binnen de groepen volgt de detailpagina (DS §8, detail §3.8), zodat de bezoeker niets opnieuw hoeft te leren. Kenmerken die buiten de likeness vallen (afwikkeling, breedte voorvoet, zoolduurzaamheid, foam, bovenwerk) staan er ook (A6.2).
- **Bronlabels in cellen** (DS §8.2, D3): subjectief "3 bronnen" / "gebaseerd op 1 bron"; objectief alleen als het **geen** gewone fabrikantwaarde is: "gemeten door Believe in the Run" (altijd zichtbaar, ook hier), "berekend uit stack · schatting". Een gewone fabrikantwaarde krijgt in de tabel géén "Bron: Nike" per cel (dat staat één keer in "Over deze gegevens"), om de tabel rustig te houden. Dit wijkt bewust af van de detailpagina, waar elke waarde zijn bron toont.
- **"Reviewers verschillen"** (D22) staat als `caption` onder het bronlabel in de cel, zonder uitlegknop in de cel (de uitlegknop staat bij de kenmerknaam).
- **Gewicht volgt de heren/dames-keuze** (besloten, D30): **heren EU 42** of **dames EU 39** (de standaardmaten van D22), voor alle kolommen dezelfde maat, zodat de vergelijking eerlijk blijft. Niet de persoonlijke maat uit de maatkiezer: dan zou de vooraf gerenderde pagina de gewichten voor alle maten van 5 schoenen moeten bevatten. Het rijlabel noemt de maat ("Gewicht · dames EU 39"). Waarde met `≈` en "schatting"; is die maat de referentiemaat van het merk, dan zonder ≈ en met "opgave {merk}". Verschillen ("≈ −10 g") worden per gender berekend. De keuze komt uit localStorage (gezet op de detailpagina); zonder keuze of zonder JS: heren. Een schoen zonder damesmodel toont bij "dames" "–" met `caption` "geen damesmodel". De likeness blijft op heren EU 42 rekenen.
- **Kopen**: het land volgt de landkeuze van de bezoeker (IA §7; standaard NL). Alle drie landen staan in de HTML; CSS toont het juiste land via een attribuut op `<html>` dat een klein script uit localStorage zet. Zonder JS: NL. De gender voor status en prijs: de gekozen gender, anders heren; het label zegt welke ("Adviesprijs (NL, heren)").
- **Ontbrekende waarde**: "–" met verborgen tekst "onbekend"; subjectief "–" met `caption` "nog geen oordeel".

#### Verschillen markeren (t.o.v. deze schoen)
Alleen **verschillen** krijgen een markering; gelijke waarden krijgen niets. Altijd tekst, nooit alleen kleur, en geen groen/rood (beter of slechter is persoonlijk).
| Soort | Markering (`caption`, content.secondary, onder de waarde) | Voorbeeld |
|---|---|---|
| Getal (drop, stack, gewicht) | Verschil met teken en eenheid, met de afronding van de weergave (gewicht op 5 g). Is een van beide een schatting: met ≈ | `−2 mm`, `≈ −10 g`, `+4 mm` |
| Subjectief bereik | Woord, alleen als de consensuspunten (data-model §5.2) **2 of meer punten** verschillen (dat is "duidelijk" in de likeness: \|Δ\|/10 > 0,2 vanaf 2,1; we nemen ≥ 2 als ronde grens) | "meer demping", "minder demping", "zachter", "steviger", "responsiever", "minder responsief", "stabieler", "minder stabiel", "soepeler", "stugger", "ruimer", "smaller", "duurzamer", "minder duurzaam" |
| Tekst of set (foam-type, plaat, rocker, steuntype, bovenwerk, rubber, gebruik, breedtes, maatadvies) | "anders" | "anders" |
| Ontbreekt bij een van beide | Geen markering | – |
| Groep Kopen (status, adviesprijs) | Geen markering: dat zijn geen eigenschappen van de schoen | – |
- De woorden volgen de relaties uit `shoe_comparison` (data-model §3.3), zodat de site dezelfde taal spreekt als de reviewers.
- Bij **foam** vergelijken we het **type** (PEBA, EVA …), niet de merknaam: "ZoomX · PEBA" vs "PWRRUN PB · PEBA" is niet "anders".
- Een balk op dezelfde schaal (1–10) in elke cel maakt subjectieve verschillen ook visueel zichtbaar; de balk blijft decoratief (`aria-hidden`).

### 3.5 Over deze gegevens
`caption`: "Gewicht vergeleken op heren EU 42 (of dames EU 39); andere maten schatten we. Specs komen van de merken, tenzij anders vermeld. Scores komen alleen uit geschreven reviews en zijn door een mens goedgekeurd." + link "Hoe we vergelijkbare schoenen kiezen" (naar "Hoe we werken", anker `#likeness`).

## 4. Layout: 3–5 schoenen op 375 px

**Keuze: labelregel boven de waarden, "deze schoen" vast links, de rest scrollt horizontaal.**

```
375 px, tabel loopt tot de schermrand (geen marge rechts)
┌────────────┬────────────┬────────────┬──
│ Deze schoen│            │            │
│ ▢ Nike     │ ▢ Saucony  │ ▢ Puma     │ ▢
│ Vomero 18  │ Triumph 23 │ MagMax     │ V
│            │ 89% gelijk │ Nitro      │ 8
│            │ 8 van 9    │ 84% gelijk │
├────────────┴────────────┴────────────┴──
│ Kerncijfers                              ← groepskop, sticky links in de rij
│ Vomero 18 · Triumph 23 · MagMax Nitro …  ← namenregel (herhaald per groep, aria-hidden)
├──────────────────────────────────────────
│ Demping (?)                              ← labelregel, volle breedte, sticky links
│ 8–10 /10   │ 7–9 /10    │ 8–9 /10    │ 8
│ ░░░░░░░███ │ ░░░░░░███░ │ ░░░░░░░██░ │ ░
│ 3 bronnen  │ 2 bronnen  │ gebaseerd  │
│            │            │ op 1 bron  │
├──────────────────────────────────────────
│ Drop (?)
│ 10 mm      │ 10 mm      │ ≈ 6 mm     │ 1
│            │            │ ≈ −4 mm    │
└──────────────────────────────────────────
 ↑ deze kolom (112 px, accent.subtle) blijft staan; de andere kolommen (112 px)
   schuiven eronder door. Zichtbaar: deze schoen + 2 alternatieven + een rand van de 4e.
```

Waarom deze keuze, en niet:
- **Een vaste kolom met kenmerknamen** (de eerste versie van DS §8.8): kost 96–112 px aan namen die vaak over drie regels breken ("Responsiviteit (energieteruggave)"). Er past dan maar één alternatief naast deze schoen, en deze schoen schuift weg zodra je naar alternatief 3 of je eigen schoen scrolt. Juist het referentiepunt moet blijven staan.
- **Kolommen kiezen** (twee schoenen tegelijk, met een keuzelijst per kolom): rustig, maar je verliest het overzicht over de top 3, en het vraagt een extra handeling voor de kernvraag van de pagina.
- Met de labelregel krijgt de kenmerknaam de volle breedte (geen afbreken), en blijven **deze schoen + 2 alternatieven** tegelijk in beeld, met een rand van de volgende kolom als hint dat er meer is.

Details (mobiel, < 600 px):
- **Scrollcontainer**: `overflow-x: auto`, `role="region"`, `aria-label="Vergelijkingstabel"`, `tabindex="0"` (toetsenbord kan scrollen; WCAG 2.1.1). `scroll-snap-type: x proximity` met snap op de kolommen. De tabel begint 16 px van links en loopt door tot de rechterrand van het scherm.
- **Kolombreedte** 112 px, ook voor deze schoen. Cellen: padding 8, waarden `dataM`, labels `caption`. Kopcel min. 160 px hoog (thumb + 3–4 regels).
- **Deze schoen** is `position: sticky; left: 0` met een ondoorzichtige achtergrond (`accent.subtle`) en een rand van 1 px `border.control` rechts, zodat duidelijk is waar de scrollende kolommen onderdoor gaan.
- **Labelregel** per kenmerk: een rij met één cel (`colspan` = alle kolommen); de inhoud (naam + uitlegknop) is `position: sticky; left: 16px`, zodat hij bij horizontaal scrollen blijft staan. Stijl `label`, content.secondary, padding 12 boven / 0 onder.
- **De echte rijkop** (`<th scope="row">`) staat in de waarderij, maar is op mobiel visueel verborgen (breedte 0, tekst als `.sr`). Zo blijft de tabel voor schermlezers een gewone tabel: elke waarde heeft een rijkop (de kenmerknaam) en een kolomkop (de schoen). De naam in de labelregel is `aria-hidden`; alleen de uitlegknop ("Uitleg: Demping") is daar bereikbaar.
- **Groepskop** (Kerncijfers, Gevoel, …): `<th colspan scope="rowgroup">` in de eerste rij van een eigen `<tbody>`, sticky links, `headingM`. Direct daaronder een **namenregel** (`aria-hidden`) met de korte namen van de kolommen (`caption`, content.secondary), omdat de kolomkop niet mee kan plakken aan de bovenkant: een scrollcontainer met `overflow-x` is ook verticaal de scrollcontext, dus `position: sticky; top` op `<thead>` werkt daar niet. Per groep de namen herhalen is de oplossing zonder JavaScript en zonder een eigen verticale scrollbalk in de pagina.
- **Gelijke rijen** (voor `DiffToggle`): de labelregel en de waarderij van een kenmerk dat in alle kolommen gelijk is, krijgen allebei de klasse `same` (tijdens de build berekend; met "mijn schoen" opnieuw door JS).

Tablet (600–1135 px):
- Geen labelregels: de `<th scope="row">` is zichtbaar als eerste kolom (160 px, sticky links, `label`). Kolommen 136 px. Deze schoen niet sticky (er passen er genoeg naast elkaar).

Desktop (≥ 1136 px):
- Geen scrollcontainer nodig: labelkolom 200 px + max. 5 schoenkolommen in de resterende 936 px (≥ 176 px elk). Daardoor werkt een **sticky `<thead>`** (`top: 56px`, onder de header), met een compacte kop (thumb 40, naam, score op één regel).
- De namenregels per groep vervallen (de kop plakt).

## 5. Mijn schoen (A10)

### 5.1 Toevoegen
```
┌─────────────────────────────────────────┐
│ Kies je schoen                       ✕  │ ← sheet, radius 12 boven, max. 90dvh
│ Ook schoenen die niet meer verkocht     │ bodyS, content.secondary
│ worden. We onthouden je keuze in deze   │
│ browser; er gaat niets naar ons.        │
│ ┌───────────────────────────────────┐   │
│ │🔍 pegasus 40                    ✕ │   │ combobox, autofocus
│ └───────────────────────────────────┘   │
│ ▢ Pegasus 40                            │
│   Nike · Niet meer verkrijgbaar         │
│ ▢ Pegasus 41                            │
│   Nike · Niet meer verkrijgbaar         │
│ ▢ Pegasus 42                            │
│   Nike                                  │
│ ▢ Vomero 18                             │
│   Nike · Staat al in de tabel           │ ← niet kiesbaar (aria-disabled)
│                                         │
│ Mijn schoen verwijderen                 │ ← alleen als er een is; link-stijl, 44 px
└─────────────────────────────────────────┘
```
- **Layer** (§8.24): Base Web Drawer (onder) op mobiel, Modal (max. 480 px) vanaf 600 px; met JS modaal. Titel "Kies je schoen" / "Choose your shoe".
- **Zoeken** met dezelfde combobox als overal (§8.21), maar: zoekt in **de hele catalogus inclusief archief**, met het archief **niet** lager gerangschikt (`archive_rank = equal`, search.md §9): hier zoekt iemand juist zijn oude schoen. Het label "Niet meer verkrijgbaar" blijft. Gebruikersschoenen (`origin = gebruiker`) bestaan nog niet in de MVP.
- Schoenen die al in de tabel staan (deze schoen, de top 3): zichtbaar, met "Staat al in de tabel" / "Already in the table", `aria-disabled="true"`, niet kiesbaar.
- **Kiezen**: sheet sluit, de kolom "Mijn schoen" verschijnt als laatste kolom, de tabel scrollt die kolom in beeld (`scrollIntoView({inline: "end"})`, zonder animatie bij reduced motion), de focus gaat naar de kolomkop, en de live-regio meldt: "Pegasus 40 toegevoegd als mijn schoen."
- **Onthouden**: alleen de slug, in `localStorage` (`comparun.mine`). Daarna staat de kolom op **elke** vergelijkingspagina (IA §6).
- **Data**: de schoen komt uit het JSON-bestand dat de build per schoen maakt (ADR-0006), met dezelfde velden als een tabelkolom (`ComparisonRow`), ook voor gearchiveerde schoenen.

### 5.2 Wijzigen en verwijderen
- De kolomkop heeft één knop **"Wijzig"** / "Change" (44 px). Die opent dezelfde sheet; onderaan staat dan "Mijn schoen verwijderen" / "Remove my shoe". Eén knop in de smalle kolom in plaats van twee.
- Verwijderen: kolom weg, localStorage leeg, focus naar de knop "Voeg mijn schoen toe", live-regio "Mijn schoen verwijderd."

### 5.3 Gedeelde link (`?mine={slug}`)
- De kolom toont die schoen, met als kopje "**Gedeelde schoen**" / "Shared shoe" in plaats van "Mijn schoen". De eigen keuze in localStorage wordt niet overschreven.
- In de kolomkop dan de knop "Bewaar als mijn schoen" / "Save as my shoe" in plaats van "Wijzig".
- Onbekende slug in `?mine=`: geen kolom, geen foutmelding (de rest van de pagina klopt gewoon).

### 5.4 States van de kolom
| State | Gedrag |
|---|---|
| Laden | Kolom verschijnt direct met kop "Mijn schoen" en skeletblokken (DS §8.18) per cel, `aria-busy="true"` op de tabel |
| Fout bij laden | Kop: "Kon je schoen niet laden." + knop "Opnieuw" (44 px). Cellen leeg ("–" zonder verborgen tekst "onbekend": de rij is niet onbekend, hij is niet geladen; de kolom heeft `aria-describedby` naar de foutregel) |
| Gearchiveerd | "Niet meer verkrijgbaar" in de kop; rij Kopen: "Niet meer verkrijgbaar", adviesprijs "–" |
| Data onvolledig | Zoals elke kolom: "–" en "nog geen oordeel" |
| Zonder JavaScript | Geen knop, geen kolom (optionele functie, IA §6 bijgewerkt) |

## 6. States (pagina)

| State | Wanneer | Gedrag |
|---|---|---|
| **Standaard** | 3 alternatieven | Zoals hierboven |
| **Minder dan 3 alternatieven** | 1 of 2 kandidaten met dekking ≥ 70% (A6.1) | Regel onder de H1: "Met de {n} schoen(en) die er genoeg op lijken." Onder de lijst (`caption`): "Van andere schoenen weten we nog te weinig om ze eerlijk te vergelijken." Tabel met 2 of 3 kolommen. Geen lege kolommen |
| **Geen alternatieven** | 0 kandidaten | Geen lijst en geen tabel. Tekst: "Nog te weinig gegevens om vergelijkbare schoenen te kiezen." + "Je kunt wel je eigen schoen ernaast zetten." + knop "Voeg mijn schoen toe" + link "Terug naar de Vomero 18". Met mijn schoen: tabel met 2 kolommen. De detailpagina linkt in dit geval niet naar deze pagina (detail §4), maar de URL blijft werken |
| **Onvolledige data** | Een kenmerk ontbreekt bij een of meer schoenen | "–" (verborgen "onbekend"), subjectief "nog geen oordeel". Geen markering van verschil. De dekking per alternatief staat in de kop ("7 van 9 kenmerken") |
| **1 bron** | `source_count = 1` | "gebaseerd op 1 bron" in de cel (D2) |
| **Reviewers verschillen** | D10 | Regel "Reviewers verschillen" in de cel |
| **Gemeten door** | `reviewer_meting` (D3) | "gemeten door {reviewer}" altijd zichtbaar in de cel |
| **Schatting** | Gewicht niet in referentiemaat, berekende drop | `≈` + "schatting" / "berekend uit stack · schatting" |
| **GTX-variant in de top 3** | `variant_kind = gtx` (A2.5) | Volledige naam in de kolomkop ("Vomero 18 GORE-TEX"); uitlegzin begint met "Zelfde schoen met waterdichte upper"; uitsluitingsregel eindigt met "; de waterdichte variant wel." Geen badge |
| **Deze schoen gearchiveerd** | `sales_status = niet_meer_verkrijgbaar` | `Banner` (status) onder de H1; lijstkop "Verkrijgbare alternatieven"; rij Kopen in de eerste kolom: "Niet meer verkrijgbaar" |
| **Alles gelijk in een groep** | `DiffToggle` aan en een hele groep gelijk | Groepskop blijft met de regel "Geen verschillen in deze groep." (`caption`) zodat het niet lijkt alsof de groep ontbreekt |
| **Laden** | Pagina is vooraf gerenderd | Geen laadstatus, behalve de kolom "mijn schoen" (§5.4) |
| **Onbekende slug** | – | 404 in de paginataal met zoekveld (IA §3) |
| **Zonder JavaScript** | – | Tabel, `DiffToggle` en uitlegknoppen werken (HTML + CSS). Land: NL. Geen "mijn schoen" |

## 7. Wireframe desktop (≥ 1136 px)
```
┌──────────────────────────────────────────────────────────────────────────────┐
│ Comparun        [🔍 Zoek een schoen…                       ]          EN     │
├──────────────────────────────────────────────────────────────────────────────┤
│ Nike                                                                         │
│ Vomero 18 vergelijken                                         H1 36/44, 700  │
│ Met de 3 schoenen die er het meest op lijken.                                │
│                                                                              │
│ Waarom deze schoenen (?)                                                     │
│ 1 Saucony Triumph 23  89%  │ 2 Puma MagMax Nitro  84%  │ 3 Nike Vomero 18 GTX 82%│
│   Vergelijkbare respons…   │   Zelfde gebruik en …     │   Zelfde schoen met …   │
│   8 van 9 kenmerken        │   9 van 9 kenmerken       │   7 van 9 kenmerken     │
│ Alleen schoenen die nu verkrijgbaar zijn. …                                  │
│                                                                              │
│ [■] Alleen verschillen                                [Voeg mijn schoen toe] │
│ ┌─────────────┬────────────┬────────────┬────────────┬────────────┬────────┐ │
│ │             │Deze schoen │▢ Triumph 23│▢ MagMax    │▢ Vomero 18 │Mijn    │ │ thead sticky
│ │             │▢ Vomero 18 │ 89% gelijk │ 84% gelijk │ GTX 82%    │schoen …│ │ top 56
│ ├─────────────┼────────────┼────────────┼────────────┼────────────┼────────┤ │
│ │ Kerncijfers │            │            │            │            │        │ │
│ │ Demping (?) │ 8–10 /10   │ 7–9 /10    │ 8–9 /10    │ 8–10 /10   │ 6–8    │ │
│ │             │ ░░░░░░░███ │ ░░░░░░███░ │ ░░░░░░░██░ │ ░░░░░░░███ │ ░░░░░█ │ │
│ │             │ 3 bronnen  │ 2 bronnen  │ 1 bron     │ 2 bronnen  │ minder │ │
│ │ Drop (?)    │ 10 mm      │ 10 mm      │ ≈ 6 mm     │ 10 mm      │ 10 mm  │ │
│ │             │            │            │ ≈ −4 mm    │            │        │ │
│ │ …           │            │            │            │            │        │ │
│ └─────────────┴────────────┴────────────┴────────────┴────────────┴────────┘ │
│ Gewicht vergeleken op heren EU 42; … Hoe we vergelijkbare schoenen kiezen    │
└──────────────────────────────────────────────────────────────────────────────┘
```

## 8. Interactie en toegankelijkheid
- Echte `<table>` met `<caption class="sr">` ("Vomero 18 vergeleken met 3 vergelijkbare schoenen"), `<th scope="col">` per schoen en `<th scope="row">` per kenmerk (ook op mobiel, visueel verborgen; §4).
- Celinhoud voor schermlezers in een logische volgorde: waarde, bronlabel, verschil. De balk is `aria-hidden`; een bereik heeft verborgen tekst "8 tot 10 van 10" (DS §8.1). Een verschil leest als "2 millimeter minder dan deze schoen" (verborgen aanvulling bij "−2 mm").
- Scrollcontainer focusbaar (`tabindex="0"`) met zichtbare focusring; pijltjes links/rechts scrollen. Focus op een link of knop in een kolom die achter de sticky kolom zit: `scroll-padding-left: 128px` op de container, zodat de focus nooit onder deze schoen verdwijnt (WCAG 2.4.11).
- `DiffToggle`: echte checkbox met label; status gemeld via live-regio.
- Sheet: `<dialog>` met `aria-labelledby` naar de titel, focus naar het zoekveld bij openen, Esc en ✕ sluiten, focus terug naar de knop die hem opende.
- Tikdoelen ≥ 44 px: namen in de kolomkop (de link is het hele blok thumb + naam), "Wijzig", uitlegknoppen.
- Zoom 200%: de tabel blijft horizontaal scrollen; de labelregels breken netjes. Geen vaste hoogtes behalve de minimumhoogte van de kop.

## 9. Teksten (EN + NL)

| Sleutel | NL | EN |
|---|---|---|
| `compare.h1` | {model} vergelijken | Compare the {model} |
| `compare.lead` | Met de 3 schoenen die er het meest op lijken. | With the 3 most similar shoes. |
| `compare.lead.few` | Met de {n} schoen(en) die er genoeg op lijken. | With the {n} shoe(s) that are similar enough. |
| `compare.why.h2` | Waarom deze schoenen | Why these shoes |
| `compare.why.h2.archived` | Verkrijgbare alternatieven | Available alternatives |
| `compare.score` | {n}% gelijk | {n}% alike |
| `compare.coverage` | Gebaseerd op {x} van 9 kenmerken | Based on {x} of 9 features |
| `compare.coverage.short` | {x} van 9 kenmerken | {x} of 9 features |
| `compare.rule` | Alleen schoenen die nu verkrijgbaar zijn. Andere versies van de {model} tellen niet mee. | Only shoes that are currently available. Other versions of the {model} don't count. |
| `compare.rule.gtx` | ; de waterdichte variant wel. | ; the waterproof version does. |
| `compare.few.note` | Van andere schoenen weten we nog te weinig om ze eerlijk te vergelijken. | We don't know enough about other shoes yet to compare them fairly. |
| `compare.none` | Nog te weinig gegevens om vergelijkbare schoenen te kiezen. | Not enough data yet to choose similar shoes. |
| `compare.none.mine` | Je kunt wel je eigen schoen ernaast zetten. | You can still put your own shoe next to it. |
| `compare.diff` | Alleen verschillen | Only differences |
| `compare.diff.live` | {n} rijen verborgen die bij alle schoenen gelijk zijn. | {n} rows hidden that are the same for all shoes. |
| `compare.diff.groupSame` | Geen verschillen in deze groep. | No differences in this group. |
| `compare.col.this` | Deze schoen | This shoe |
| `compare.col.mine` | Mijn schoen | My shoe |
| `compare.col.shared` | Gedeelde schoen | Shared shoe |
| `compare.group.key` | Kerncijfers | Key figures |
| `compare.group.feel` | Gevoel (reviewers en fabrikant) | Feel (reviewers and brand) |
| `compare.group.specs` | Specs en pasvorm | Specs and fit |
| `compare.group.buy` | Kopen | Buying |
| `compare.row.weight` | Gewicht · {heren EU 42 / dames EU 39} | Weight · {men's EU 42 / women's EU 39} |
| `compare.ai` | Scores met AI uit reviews gehaald, gecontroleerd door een mens | Scores taken from reviews with AI, checked by a person |
| `compare.noWomens` | geen damesmodel | no women's model |
| `compare.row.brand` | Bij het merk ({land}) | At the brand ({country}) |
| `compare.row.msrp` | Adviesprijs ({land}, {gender}) | Recommended price ({country}, {gender}) |
| `diff.more`/`diff.less` per kenmerk | meer demping / minder demping; zachter / steviger; responsiever / minder responsief; stabieler / minder stabiel; soepeler / stugger; ruimer / smaller; duurzamer / minder duurzaam | more cushioning / less cushioning; softer / firmer; more responsive / less responsive; more stable / less stable; smoother / stiffer; roomier / narrower; more durable / less durable |
| `diff.other` | anders | different |
| `diff.sr` | {waarde} {meer/minder} dan deze schoen | {value} {more/less} than this shoe |
| `mine.add` | Voeg mijn schoen toe | Add my shoe |
| `mine.change` | Wijzig | Change |
| `mine.save` | Bewaar als mijn schoen | Save as my shoe |
| `mine.sheet.title` | Kies je schoen | Choose your shoe |
| `mine.sheet.lead` | Ook schoenen die niet meer verkocht worden. We onthouden je keuze in deze browser; er gaat niets naar ons. | Including shoes that are no longer sold. We remember your choice in this browser; nothing is sent to us. |
| `mine.inTable` | Staat al in de tabel | Already in the table |
| `mine.remove` | Mijn schoen verwijderen | Remove my shoe |
| `mine.added` (live) | {naam} toegevoegd als mijn schoen. | {name} added as my shoe. |
| `mine.removed` (live) | Mijn schoen verwijderd. | My shoe removed. |
| `mine.error` | Kon je schoen niet laden. | Couldn't load your shoe. |
| `compare.about` | Gewicht vergeleken op {heren EU 42 / dames EU 39}; andere maten schatten we. Specs komen van de merken, tenzij anders vermeld. Scores komen alleen uit geschreven reviews en zijn door een mens goedgekeurd. | Weight compared at {men's EU 42 / women's EU 39}; other sizes are estimated. Specs come from the brands unless stated otherwise. Scores come only from written reviews and are approved by a person. |
| `compare.about.link` | Hoe we vergelijkbare schoenen kiezen | How we choose similar shoes |

## 10. Wat frontend van backend nodig heeft (aanvulling op het contract, data-model §8 en §11)
- **`likeness_result`** per alternatief: rang, score, coverage ("x van 9"), `explanation_{en,nl}` **met en zonder** het voorvoegsel "{score}% gelijk:", en `variant_kind` van de kandidaat (voor de GTX-regel).
- **`ComparisonRow`** voor deze schoen en elke kandidaat, met per kenmerk: waarde, `entry_method`, `is_estimate`, bron (naam + URL) als het geen gewone fabrikantwaarde is; voor subjectief: min, max, `source_count`, markering (`tegenspraak`/`uitschieter`) en het **consensuspunt** (data-model §5.2, voor de markering "meer/minder"); voor foam: per foam naam en type.
- **Gewicht op heren EU 42 én dames EU 39** voor elke schoen, met `estimated` (data-model §9); voor dames leeg als er geen damesmodel is.
- **Beschikbaarheid bij het merk en adviesprijs** per land × gender, voor alle kolommen (ook de archiefschoen: "niet meer verkrijgbaar").
- **JSON per schoen** uit de build voor "mijn schoen" (ADR-0006), met dezelfde velden als `ComparisonRow`, ook voor gearchiveerde schoenen.
- **`search_shoes` met `archive_rank = equal`** voor de sheet (search.md §9).
- Server-side markering van gelijke rijen (`data-same`) mag frontend zelf berekenen tijdens de build; geen backendwerk.

## 11. Open punten
1. **Labelregel boven de waarden** in plaats van een vaste kolom met kenmerknamen op mobiel: dit herziet DS §8.8 (eigen ontwerp van UX, geen briefwijziging). QA test het patroon met VoiceOver (iOS) en TalkBack. Valt het daar tegen, dan is de terugval de vaste kolom met namen (96 px, sticky) uit de eerste versie. Geen PO-beslissing nodig, ter informatie.
2. ~~Gewicht in de tabel altijd heren EU 42~~: **besloten (D30)**, de tabel volgt de heren/dames-keuze (§3.4).
3. **Geen likeness-score voor "mijn schoen"**: de score wordt alleen opgeslagen voor de top 3. Een score voor elke combinatie zou in de browser kunnen (de formule is openbaar en klein), maar dan moet de config mee naar de browser en is het een tweede rekenplek. Voorstel: niet in de MVP.
4. **Geen "Bron: {merk}" per cel** voor gewone fabrikantwaarden (§3.4): bewuste afwijking van de detailpagina, om de tabel rustig te houden. Uitzonderingen (gemeten door, schatting) blijven altijd zichtbaar. Ter informatie.
