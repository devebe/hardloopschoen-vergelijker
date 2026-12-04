# Schermspec: detailpagina

_UX, 1 december 2026 (bijgewerkt na de PO-review en D27–D34). Status: **voorgesteld**. Issues #25, #30. URL: `/nl/schoenen/{slug}`, `/en/shoes/{slug}` ([IA](../information-architecture.md))._

**Bijgewerkt na D34**: de AI-regel staat **direct onder de tabbalk** (één regel, scrolt mee, niet sticky; §3.1a). De AI-labels en de regel krijgen het **basisicoon van de EU** voor AI-inhoud (design system §8.31). "Over deze gegevens" onderaan noemt alleen nog bronnen en update.

Componenten: [design system §8](../design-system.md#8-componenten). Teksten: [jargon](../jargon.md). Mock: [`mockups/detail.html`](../mockups/detail.html) (statisch, illustratieve data, met een thema-schakelaar in de mockbalk). Data: `ShoeDetail` (data-model §11).

**Wat is er veranderd na de PO-review**
1. **Volgorde** (PO): titel → foto met heren/dames → tabbalk → beschikbaarheid + AI-prijsknop → samenvatting → kerncijfers → pros & cons → **alternatieven** → **wat reviewers zeggen** → wat is nieuw → alle kenmerken (§2).
2. **Tabbalk onder titel en foto** (Base Web Tabs, als ankernavigatie). De **heren/dames-switch staat rechtsboven in de hoek van de foto** (§3.1).
3. **Geen landkeuze-tabs** (D27). De pagina zegt in welk land ze de beschikbaarheid toont en waarom ("op basis van je locatie"), met een kleine knop "wijzig" (§3.2).
4. **AI-prijsknop is een primaire knop** en opent een **drawer (mobiel) of modal (vanaf 600 px)** (§3.2.1).
5. **Kerncijfers als lijst** onder elkaar, niet als 2 × 2-raster (§3.4).
6. **AI-labels** bij samenvatting, pros & cons, vertaalde citaten en reviewer-scores, plus één AI-regel per pagina direct onder de tabbalk (D28, D34, §3.1a).
7. **Header met hamburgermenu, footer, taalbanner** (D31, D32): zie [design system §8.27–8.30](../design-system.md) en [IA §4](../information-architecture.md).
8. **Iconen van Base Web** (D29).

---

## 1. Doel

Eén pagina die per schoen vier vragen beantwoordt, in deze volgorde:
1. **Is dit mijn soort schoen?** Naam, foto, samenvatting, kerncijfers.
2. **Kan ik hem kopen?** Status bij het merk in mijn land, adviesprijs, en een snelle weg naar de beste prijs (AI-assistent).
3. **Wat lijkt erop?** Top 3 alternatieven en de vergelijking.
4. **Wat vinden reviewers?** Pros & cons, citaten, bereiken met bronnen.

Wie dieper wil: wat is nieuw en alle kenmerken met bronverdeling ("stats for nerds") onderaan.

## 2. Inhoud in volgorde van belangrijkheid (mobiel, 375 px)

| # | Sectie (anker) | Inhoud | Bron (besluit) |
|---|---|---|---|
| 1 | **Kop** | Merk (label), naam (H1), status-banner indien nodig, productfoto met **heren/dames-switch rechtsboven in de foto**, daaronder de **tabbalk** | PO-review, A2.6, D13 |
| 1a | **AI-regel** (begin van `#overzicht`) | Eén regel direct onder de tabbalk: EU-icoon + "Deels met AI gemaakt, gecontroleerd door een mens", link naar `/nl/over#ai` | D28, D34 |
| 2 | **Beschikbaarheid** | "Beschikbaarheid in {land}, op basis van je locatie. wijzig" · status bij de merkwebsite · gender, adviesprijs, gecontroleerd op · **primaire knop "Vind de beste prijs met je AI-assistent"** | D19, D22, D27 |
| 3 | **Samenvatting** | Eigen tekst van 4 regels + AI-label | A9.2, D28 |
| 4 | **Kerncijfers** | Lijst: Demping, Responsiviteit (energieteruggave), Drop, Gewicht (≈ in jouw maat). Daaronder het label Gebruik en het AI-label voor de scores | A3.5, A6.4, D26, D28 |
| 5 | **Pluspunten en minpunten** | Max. 3 + 3, met bronnen per punt + AI-label | D6, D28 |
| 6 | **Lijkt op** (`#lijkt-op`) | Top 3 met likeness-score, uitlegzin, "gebaseerd op x van 9 kenmerken"; knop "Vergelijk in tabel"; link "Voeg mijn schoen toe" | A6.1, A10 |
| 7 | **Wat reviewers zeggen** (`#reviews`) | Per reviewer: naam, uitgelicht citaat (+ vertaling met AI-label), links. Daaronder "Ook op video" | A9.3, D14, ADR-0004, D28 |
| 8 | **Wat is nieuw** (`#nieuw`) | Tabel t.o.v. de voorganger. Alleen als de voorganger bestaat | A2.9 |
| 9 | **Alle kenmerken** (`#specs`) | Gevoel (7 kenmerken met bereik en bronverdeling, AI-label), Specs, Pasvorm | A3.1, A3.2, D3 |
| – | **Over deze gegevens** | Laatste update en bronnen + link "Hoe we werken". De AI-regel staat hier niet meer (D34) | brief, D25 |

**Bij "niet meer verkrijgbaar"** (archief, D22): Kop (met status-banner) → tabbalk → AI-regel → **Lijkt op** met de kop "Verkrijgbare alternatieven" (direct onder de tabbalk, op de plek van de beschikbaarheid) → Samenvatting → Kerncijfers → Pros & cons → Reviews → Wat is nieuw → Alle kenmerken. De beschikbaarheid en de AI-knop vervallen. Tabvolgorde: Overzicht · Lijkt op · Reviews · Nieuw · Specs blijft gelijk, alleen het anker "Lijkt op" springt nu naar boven.

Waarom deze volgorde (PO-review, toegelicht):
- **Beschikbaarheid direct na de kop**: de brief noemt beschikbaarheid de prioriteit. Met alleen de merkwebsite past het in drie regels plus één knop.
- **Samenvatting vóór de cijfers**: vier regels gewone taal geven context; de cijfers eronder bevestigen het. Voor wie alleen de cijfers wil: ze staan binnen één scroll.
- **Alternatieven vóór reviews**: wie twijfelt, vergelijkt eerst; de reviews zijn de onderbouwing.
- **Hoogte op 375 × 812**: header 56 + kop ca. 76 + foto 240 + tabbalk 44 + AI-regel 48 + beschikbaarheid ca. 142 = ca. 606 px. De knop "Vind de beste prijs" staat op een iPhone 13 mini en groter in het eerste scherm, al wordt het met de AI-regel (D34) krapper als de browserbalken zichtbaar zijn; op 375 × 667 (iPhone SE) eronder. De samenvatting begint na één korte scroll.

## 3. Sectie per sectie

### 3.1 Kop: titel, foto met heren/dames, tabbalk
- **Merk** (`label`, content.secondary) boven de **naam** (H1, `headingXL`, 700).
- **Foto** op het fotovlak (`photo.surface`, radius 12), verhouding 4:3, volle breedte, **max. 240 px hoog** op mobiel. De afbeelding staat er met `object-fit: contain` in, met 12 px binnenruimte. Alt-tekst: "Nike Vomero 18, heren". Volgt de switch (D13); is er één foto, dan blijft die staan.
- **Heren/dames-switch** (`Segmented`, variant "op de foto", design system §8.5): rechtsboven in de foto, 8 px van de rand, 44 px hoog, achtergrond `background.primary` met `elevation.overlay` (licht) of een rand (donker). Fieldset met legend "Heren of dames" (verborgen).
  - Waarom daar: de switch verandert eerst de **foto** (en daarmee alles over het model). Op de foto is het verband direct zichtbaar, en de kop blijft kort.
  - De switch verandert ook gewicht, maatbereik, beschikbaarheid, adviesprijs en de AI-vraag. Daarom staat de gekozen gender **ook als tekst** bij die waarden ("Heren · Adviesprijs € 160", "schatting · heren EU 42"), zodat niemand terug hoeft te scrollen om te zien welke waarde hij leest.
  - Productfoto's van schoenen zijn breed en laag (zijaanzicht), dus de bovenhoek is bijna altijd leeg. Overlapt de switch toch het product, dan is dat acceptabel: de switch is klein en de foto is ter herkenning, niet ter beoordeling.
  - Eén gender: geen switch, maar een statisch label in dezelfde hoek ("Heren"), `caption` op `background.primary`, radius 4.
  - Standaard: de laatst gekozen waarde (localStorage), anders heren.
- **Tabbalk** (`TabBar`, design system §8.16) direct onder de foto: **Overzicht · Lijkt op · Reviews · Nieuw · Specs**, in de volgorde van de pagina. "Nieuw" alleen met voorganger.
  - Ankers, geen tabpanelen: alle inhoud blijft op één pagina (zoeken met Ctrl+F, schermlezers, zonder JS). Visueel het patroon van Base Web Tabs: label 14/500, actief item content.primary met een lijn van 2 px onder, de rest content.secondary.
  - Sticky zodra hij de bovenkant bereikt, onder de header (zie §5.1 voor samenspel met de verbergende header).
  - "Lijkt op" in plaats van "Alternatieven": korter (de vijf tabs passen zo op 375 px), en het is de sectiekop.
  - Met JS: het actieve item volgt de scrollpositie (`aria-current="location"`). Zonder JS: geen actief item.
- Geen deelknop, favoriet of sterren.

### 3.1a AI-regel onder de tabbalk (D28, D34)
Doel: de loper ziet bij de eerste blik dat een deel van de pagina met AI is gemaakt, zonder dat het de schoen verdringt.
```
├─────────────────────────────────────────┤
│ Overzicht  Lijkt op  Reviews  Nieuw  Specs│ tabbalk 44, sticky
├─────────────────────────────────────────┤
│ [AI] Deels met AI gemaakt, gecontroleerd│ AiLabel (§8.31), caption 12/16, c2,
│      door een mens                      │ stippellijn; tikvlak 44 hoog
│ Beschikbaarheid in Nederland, op basis  │ 12 px eronder
```
- **Eén `AiLabel`** (design system §8.31), dezelfde stijl als de labels bij de onderdelen: EU-icoon (16 px hoog, 50%-variant) + tekst in `caption`, content.secondary, stippellijn. Geen kader, geen achtergrond, geen sluitknop.
- **Tekst**: NL "Deels met AI gemaakt, gecontroleerd door een mens" · EN "Partly made with AI, checked by a person". Past op 375 px in één regel (ca. 49 tekens + icoon); bij groter lettertype of zoom breekt hij netjes af.
- **Link**: de hele regel, naar `/nl/over#ai` / `/en/about#ai`. Toegankelijke naam: zichtbare tekst + verborgen ". Lees welke onderdelen en hoe we werken." / ". See which parts, and how we work."
- **Welke onderdelen**: die noemt de regel niet meer (te lang voor één regel). Elk AI-onderdeel heeft zijn eigen label op de plek zelf; de volledige lijst "met AI / zonder AI" staat op "Hoe we werken" (`#ai`).
- **Positie**: in de normale flow, direct na de tabbalk, 4 px eronder. **Niet sticky**: hij scrolt mee met de inhoud en schuift onder de sticky tabbalk weg. Alleen header en tabbalk plakken (§5.1).
- **Anker**: `#overzicht` begint bij de AI-regel (wrapper om regel + beschikbaarheid/samenvatting/kerncijfers). Een tik op "Overzicht" laat de regel dus direct onder de tabbalk zien, in plaats van hem eronder te verstoppen.
- **Geen AI op de pagina** (alleen fabrikant, geen reviews): regel "Op deze pagina is geen AI gebruikt" / "No AI was used on this page", **zonder icoon** (het icoon betekent "AI gebruikt"), zelfde link.
- **Archief**: zelfde plek, tussen tabbalk en "Verkrijgbare alternatieven".
- Desktop: zelfde regel over de volle contentbreedte, links uitgelijnd met de kolommen eronder.

### 3.2 Beschikbaarheid (`AvailabilityStatus`, design system §8.10)
```
Beschikbaarheid in Nederland, op basis van je locatie. wijzig    ← bodyS, content.secondary; "wijzig" = tertiaire knop
● Op voorraad bij Nike ↗                                         ← label 16/24 500, link
Heren · Adviesprijs € 160 · gecontroleerd op 1 dec. 2026         ← bodyS, content.secondary
[        Vind de beste prijs met je AI-assistent        ]        ← primaire knop, 48, volle breedte
```
- **Land** (D27): geen tabs. Het land komt in deze volgorde: (1) eerder gekozen land (localStorage); (2) afgeleid in de browser uit tijdzone en browsertaal (ADR-0006); (3) de standaard **NL** (ook op `/en/`, D22). De regel benoemt de herkomst:
  | Herkomst | NL | EN |
  |---|---|---|
  | Afgeleid | Beschikbaarheid in Nederland, op basis van je locatie. | Availability in the Netherlands, based on your location. |
  | Zelf gekozen | Beschikbaarheid in België, zoals je hebt gekozen. | Availability in Belgium, as you chose. |
  | Standaard (geen afleiding, zonder JS) | Beschikbaarheid in Nederland. | Availability in the Netherlands. |
  | Afgeleid land buiten NL/BE/DE | Beschikbaarheid in Nederland. We tonen alleen Nederland, België en Duitsland. | Availability in the Netherlands. We only cover the Netherlands, Belgium and Germany. |
  - "op basis van je locatie" is eerlijk maar niet precies: het is de tijdzone van je toestel, geen GPS of IP. De uitleg staat op de privacypagina; hier geen extra tekst.
  - **"wijzig"** (EN "change"): tertiaire knop (accent, onderstreept), tikvlak 44 px, toegankelijke naam "Wijzig land". Opent de laag **Land voor beschikbaarheid** (`CountryPicker`, §8.33): drie opties als lijst met radio's (Nederland, België, Duitsland), plus de zin "We gebruiken je land alleen voor de beschikbaarheid, de adviesprijs en de vraag aan je AI-assistent. Je keuze blijft in deze browser." Een keuze geldt direct (geen opslaan-knop); de laag sluit niet vanzelf, zodat de bezoeker de wijziging achter de laag ziet; sluiten met ✕, Esc of tikken ernaast.
  - Het land kan ook in het menu en in de footer gekozen worden; alle plekken schrijven dezelfde voorkeur.
- **Statusregel**: punt van 8 px (`aria-hidden`) + tekst; per land × gender, alleen van de merkwebsite (D19). Teksten in design system §8.10.
- **Tweede regel**: gender · adviesprijs (volgt land en switch, D22) · "gecontroleerd op {datum}". Op één regel; breekt netjes af op 320 px.
- **Nu niet op voorraad**: extra regel "Andere winkels kunnen hem nog hebben." Is hij in een ander land wel op voorraad: knop "Wel op voorraad bij Nike in DE" (tertiair) die het land wisselt.

#### 3.2.1 AI-prijszoeker (`AiPriceSearch`, design system §8.20)
- **Primaire knop** (Base Web Button `kind=primary`): `background.inverse`, 48 px, volle breedte op mobiel, eigen breedte vanaf 600 px. Tekst NL "Vind de beste prijs met je AI-assistent", EN "Find the best price with your AI assistant". Het is de enige primaire knop op de pagina.
- Opent een laag: **Drawer vanaf onder** op mobiel (< 600 px), **Modal** vanaf 600 px (Base Web Drawer `anchor=bottom` en Modal; design system §8.24). Titel = de knoptekst.
- Inhoud van de laag, van boven naar onder:
  ```
  Vind de beste prijs met je AI-assistent          ✕
  Je vraagt naar: Vomero 18 · Heren · EU 42 ⌄ · Nederland
  ────────────────────────────────────────────────
  (◎) ChatGPT                      Openen met vraag ↗     ← List Item, 56 px, hele rij link; (◎) OpenAI-logo 24 px
      Claude                       Openen met vraag ↗     ← logovak leeg (D35: geen toestemming)
      Perplexity                   Openen met vraag ↗     ← logovak leeg (D35: geen toestemming)
  ────────────────────────────────────────────────
  [⧉ Vraag kopiëren]  voor een andere assistent           ← secundaire knop (JS)
  Vraag bekijken                                    ⌄     ← Accordion: textarea readonly
  Je verlaat deze site. De vraag gaat alleen naar de assistent die je kiest;
  wij sturen niets door en verdienen er niets aan. Controleer prijs en voorraad
  altijd zelf bij de winkel: een AI-assistent kan zich vergissen.
  Het OpenAI-logo is een merk van OpenAI. Geen van deze bedrijven sponsort
  of steunt Comparun.                                              ← caption
  ```
- **Logo's (D35)**: alleen waar de merkrichtlijnen het toestaan ([`../ai-logos.md`](../ai-logos.md), geraadpleegd 4 december 2026). **ChatGPT**: het OpenAI-symbool (Blossom), toegestaan onder voorwaarden. **Claude** (Anthropic) en **Perplexity**: geen toestemming voor derden, dus alleen de naam.
  - **Volgorde**: alfabetisch, ongewijzigd. Het logo geeft geen voorrang.
  - **Maat en ruimte**: logovak 24 × 24 px vooraan in elke rij, 12 px tot de naam, rij 56 px (16 px boven en onder). Rijen zonder logo houden het vak leeg: de namen beginnen op één lijn, ook op 320 px.
  - **Licht/donker**: zwarte Blossom in het lichte thema, witte in het donkere; de geleverde varianten, geen eigen kleur. Geen cirkel of vlak om het logo.
  - **Toegankelijkheid**: logo `aria-hidden="true"`; de toegankelijke naam van de rij blijft "ChatGPT, Openen met vraag (opent externe site met ingevulde vraag)". Focusring om de hele rij. Tikdoel = hele rij.
  - **Desktop (Modal, 480 px)**: zelfde maat (24 px); het logo groeit niet mee.
  - **Uitlegregel**: zolang er een logo staat, komt de eigendomszin erbij (tabel hieronder). Zonder logo's vervalt die zin.
  - Bestand, sprite en voorwaarden: design system §8.20 en §8.32.
- "EU 42 ⌄" opent de maatkiezer (een tweede laag boven deze). Het land in de kopregel volgt de keuze uit §3.2; de laag heeft zelf geen landkeuze.
- Gedrag, URL-patronen, privacy en "zonder JavaScript": design system §8.20. Prompttekst: §3.2.2.
- Sluiten: ✕, Esc, tikken op de achtergrond (Drawer ook omlaag vegen is **niet** nodig; geen gebaar zonder knop-alternatief). Focus terug naar de knop.

#### 3.2.2 Prompttekst AI-prijszoeker

Sjabloon in de paginataal. Velden tussen `{}`; de server vult ze in (en JS werkt de maat bij). Na invullen `encodeURIComponent` voor de link.

| Veld | Bron | NL-voorbeeld | EN-voorbeeld |
|---|---|---|---|
| `{merk}` / `{brand}` | `brand.name` | Nike | Nike |
| `{model}` | naam van de versie, zonder merk | Vomero 18 | Vomero 18 |
| `{gender}` | switch | heren / dames | men's / women's |
| `{maat}` / `{size}` | maatkiezer, altijd als EU (US/UK omgerekend via de maattabel); standaard heren EU 42, dames EU 39 | EU 42 / EU 42,5 | EU 42 / EU 42.5 |
| `{land}` / `{country}` | land uit §3.2 | Nederland / België / Duitsland | the Netherlands / Belgium / Germany |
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
- **Geen adviesprijs bekend**: het deel tussen haakjes vervalt; de zin wordt "Noem ter vergelijking de adviesprijs van {merk} in {land}." / "For comparison, mention {brand}'s recommended retail price in {country}."
- **Getalnotatie** volgt de paginataal (NL `€ 160`, `EU 42,5`; EN `€160`, `EU 42.5`).
- **Lengte**: ca. 900 tekens; gecodeerd ruim onder de 2.000 tekens voor de URL.
- De tekst staat in de i18n-bestanden onder `ai_prompt.template` (NL/EN). Wijzigingen gaan via UX.

**Teksten in de laag** (NL / EN):
| Element | NL | EN |
|---|---|---|
| Knop en titel | Vind de beste prijs met je AI-assistent | Find the best price with your AI assistant |
| Velden | Je vraagt naar: Vomero 18 · Heren · EU 42 · Nederland | You're asking about: Vomero 18 · Men's · EU 42 · the Netherlands |
| Rij per assistent | [logo, alleen ChatGPT] {Naam} · Openen met vraag ↗ | [logo, ChatGPT only] {Name} · Open with question ↗ |
| Kopiëren | Vraag kopiëren · voor een andere assistent | Copy question · for another assistant |
| Na kopiëren | Gekopieerd | Copied |
| Accordion | Vraag bekijken | View question |
| Uitleg | Je verlaat deze site. De vraag gaat alleen naar de assistent die je kiest; wij sturen niets door en verdienen er niets aan. Controleer prijs en voorraad altijd zelf bij de winkel: een AI-assistent kan zich vergissen. | You're leaving this site. The question only goes to the assistant you choose; we don't send anything and don't earn anything from it. Always check price and stock at the shop yourself: an AI assistant can make mistakes. |
| Eigendom en geen steun (D35; alleen zolang er een logo staat) | Het OpenAI-logo is een merk van OpenAI. Geen van deze bedrijven sponsort of steunt Comparun. | The OpenAI logo is a trademark of OpenAI. None of these companies sponsors or endorses Comparun. |

**Te verifiëren door frontend** (vóór de bouw, in een schone browser): `https://chatgpt.com/?q=`, `https://claude.ai/new?q=` (meldingen dat dit sinds eind 2025 niet meer werkt; dan "Vraag kopiëren en openen ↗"), `https://www.perplexity.ai/search?q=`. Werkt een patroon niet betrouwbaar, dan valt die assistent terug op "kopiëren en openen"; geen nieuw ontwerp nodig.

### 3.3 Samenvatting
- H2 "Samenvatting" / "Summary". 4 regels (A9.2), `body`, max. 68 tekens breed.
- Eronder het **AI-label** (§8.31): "Samengevat met AI uit 3 reviews en de specs van Nike, gecontroleerd door een mens" / "Summarised with AI from 3 reviews and Nike's specs, checked by a person". Het label vervangt de eerdere regel "Door ons geschreven …": één regel die bron én werkwijze noemt.

### 3.4 Kerncijfers (`StatList`, design system §8.6)
H2 "Kerncijfers" / "Key figures". Een lijst (Base Web List Item), één rij per cijfer, lijnen `border.subtle` ertussen:
```
Demping (?)                                  8–10 /10     ← naam label 16/24 500 · waarde dataL 24/32 600
░░░░░░░███                                  3 bronnen     ← bereikbalk (max 160 px) · bronlabel caption
────────────────────────────────────────────────
Responsiviteit (energieteruggave) (?)         5–7 /10
░░░░███░░░                         gebaseerd op 1 bron
────────────────────────────────────────────────
Drop (?)                                        10 mm
                                           Bron: Nike
────────────────────────────────────────────────
Gewicht (?)                                   ≈ 295 g
                          schatting · heren EU 42 ⌄       ← knop: maatkiezer
────────────────────────────────────────────────
Gebruik   [Rustig/dagelijks] [Lange duurloop] [Herstel]   ← Tag
Scores met AI uit reviews gehaald, gecontroleerd door een mens   ← AI-label
```
- **Waarom een lijst** (PO): cijfers staan rechts uitgelijnd onder elkaar (tabular), dus vergelijken met het oog gaat verticaal; lange namen ("Responsiviteit (energieteruggave)") breken niet meer over twee regels in een smalle tegel; geen grijze vlakken.
- Waarde rechts in `dataL` (nieuw token, 24/32, 600, tnum); eenheid in `dataUnit`. Bron- of schattingslabel rechts eronder. Bereikbalk links eronder (alleen subjectief).
- **Gewicht in jouw maat**: standaard heren EU 42 / dames EU 39 (D22). In de referentiemaat van de fabrikant geen ≈ maar "opgave Nike · dames EU 39". Het label noemt de gender, omdat de switch hoger op de pagina staat. Maat kiezen via de maatkiezer (EU standaard, US/UK als optie, A7.2).
- Elke naam heeft een uitlegknop (help-icoon) met de jargontekst.
- **Reviewers verschillen** (D22): regel onder het bronlabel, met uitlegknop; tikken op het bronlabel springt naar de bronverdeling in §3.9.
- Label "Ondergrond" verborgen in de MVP (D26).

### 3.5 Pluspunten en minpunten
- Twee lijsten (H2 "Pluspunten", "Minpunten"), onder elkaar op mobiel, naast elkaar vanaf 600 px. + en −, geen kleur. Bronnen per punt (`caption`, links).
- Eronder het **AI-label**: "Opgesteld met AI uit de reviews, gecontroleerd door een mens" / "Drafted with AI from the reviews, checked by a person".
- Geen punten: sectie weglaten (en het label ook).

### 3.6 Lijkt op (alternatieven)
- H2 "Lijkt op" (archief: "Verkrijgbare alternatieven"). Drie `AlternativeCard`s (Base Web List Item met artwork) in volgorde van score.
- GTX-variant: uitlegzin begint met "Zelfde schoen met waterdichte upper" (A2.5).
- Knop "Vergelijk in tabel" (secundair) → `/nl/vergelijk/{slug}`. Link "Voeg mijn schoen toe" (A10, alleen als die functie gebouwd is).
- `caption`: "Alleen schoenen die nu verkrijgbaar zijn. Andere versies van dezelfde schoen tellen niet mee." (D7, D8).
- **Geen AI-label**: de likeness en de uitlegzin komen uit een vaste rekenregel en vaste zinspatronen (A9.1), niet uit AI.

### 3.7 Wat reviewers zeggen
- H2 + "Scores komen alleen uit geschreven reviews van reviewers die de schoen zelf liepen." (ADR-0004).
- Per reviewer een `Quote` (§8.9). Bij een vertaling begint de vertaalregel met het AI-label als voorvoegsel: "**Vertaald met AI, gecontroleerd door een mens**: “…”" / "**Translated with AI, checked by a person**: “…”". Het origineel staat erboven, zonder label (het zijn de woorden van de reviewer).
- Volgorde: paginataal eerst, dan alfabetisch. Desktop 2 kolommen.
- **Ook op video**: video-only reviewers, "telt niet mee in de scores".

### 3.8 Wat is nieuw
- Tabel (Base Web Table, semantisch) met kenmerk, oud, nieuw, verschil. Verschilzinnen uit vaste patronen (A9.1): **geen AI-label**.
- **Gewicht volgt de heren/dames-switch** (heren EU 42 / dames EU 39), net als de vergelijkingstabel (D30). De likeness rekent op heren EU 42; dat is een berekening, geen weergave. _Ter info aan de PO: D30 noemt alleen de vergelijkingstabel; UX trekt het door naar deze tabel voor consistentie._

### 3.9 Alle kenmerken ("stats for nerds")
- **Gevoel**: 7 regels (`RangeValue` in lijstvorm), elk met bronverdeling (Accordion). Onder de groep het **AI-label** "Scores met AI uit reviews gehaald, gecontroleerd door een mens".
- **Specs**: tabel met bronlabel onder elke waarde. **Pasvorm**: maatadvies, breedte-opties, maatbereik (volgt de switch).
- Groepen zijn open (geen uitklapper om de groep), alleen de bronverdeling klapt uit.
- Bij "Reviewers verschillen": "wijkt af" bij de uitschieter, alle bronnen met link.

### 3.10 Over deze gegevens
`caption`, één alinea:
- NL: "Specs: Nike (bijgewerkt 1 dec. 2026). Reviews: 3 geschreven reviews. Beschikbaarheid: dagelijks gecontroleerd op de website van Nike. Hoe we werken"
- EN: "Specs: Nike (updated 1 Dec 2026). Reviews: 3 written reviews. Availability: checked daily on Nike's website. How we work"
- "Hoe we werken" linkt naar `/nl/over` / `/en/about`.
- De AI-regel staat sinds D34 **direct onder de tabbalk** (§3.1a), niet meer hier.

**Wanneer valt een AI-label weg?** Als het onderdeel er niet is (geen samenvatting, geen pros & cons, geen vertaling, geen reviewer-scores). Het label in "Kerncijfers" valt weg als demping en responsiviteit alleen van de fabrikant komen. Staat er niets van AI op de pagina, dan wordt de AI-regel onder de tabbalk "Op deze pagina is geen AI gebruikt" / "No AI was used on this page", zonder icoon (§3.1a).

## 4. States

| State | Wanneer | Gedrag |
|---|---|---|
| **Laden** | Pagina is vooraf gerenderd | Geen laadstatus. Alleen maatkiezer, "Vraag kopiëren" en "mijn schoen" zijn client-side. Foto met vaste afmetingen (geen CLS) |
| **Eerste bezoek** | Browsertaal ≠ paginataal (IA §7) | Taalbanner (§8.11) onder de header, boven de kop. Sluitbaar; daarna niet meer |
| **Weinig data** | Subjectief kenmerk zonder bronnen | Rij in de kerncijfers: "–" + "Nog geen oordeel". De rij blijft staan |
| **1 bron** | `source_count = 1` | "gebaseerd op 1 bron" (D2) |
| **Reviewers verschillen** | D10 | Regel "Reviewers verschillen" in de lijst en in Alle kenmerken; "wijkt af" in de bronverdeling |
| **Alleen fabrikant, geen reviewers** | – | Bronlabel "gebaseerd op 1 bron (Nike)". Reviews: "Nog geen geschreven reviews van onze reviewers." Samenvatting en pros & cons kunnen ontbreken: secties en hun AI-labels weglaten. Is er nergens AI gebruikt: AI-regel "Op deze pagina is geen AI gebruikt", zonder icoon (§3.1a) |
| **AI-regel** | Altijd, direct onder de tabbalk | "[EU-icoon] Deels met AI gemaakt, gecontroleerd door een mens" (link `#ai`). Scrolt mee, niet sticky. Ook in het archief en zonder JS (gewone link) |
| **Geen reviewers, geen video's** | – | Reviews: "Nog geen reviews. We voegen ze toe zodra reviewers deze schoen getest hebben." |
| **Gemeten door reviewer** | D3 | "gemeten door {reviewer}" (link), overal zichtbaar |
| **Schatting** | Gewicht niet in referentiemaat, berekende drop | `≈` + "schatting" |
| **Op voorraad** | ≤ 48 uur (A8.1) | "● Op voorraad bij Nike ↗" (positive), adviesprijs, datum, AI-knop |
| **Nu niet op voorraad** | A8.3 | "● Nu niet op voorraad bij Nike ↗" (warning) + "Andere winkels kunnen hem nog hebben." + eventueel "Wel op voorraad bij Nike in DE". AI-knop blijft |
| **Niet op de merkwebsite voor dit land** | – | "Niet op de website van Nike voor BE" (content.tertiary, geen punt), geen link. AI-knop blijft |
| **Beschikbaarheid onbekend** | > 48 uur | "● Beschikbaarheid onbekend · laatste controle 3 dagen geleden" (warning); link naar de merkpagina; AI-knop blijft |
| **Land niet afgeleid** | Geen JS, of tijdzone/taal geeft geen NL/BE/DE | Regel zonder "op basis van je locatie" (tabel §3.2); NL |
| **Geen adviesprijs** | – | Tweede regel zonder prijs; in de AI-vraag vervalt het deel tussen haakjes |
| **Niet meer verkrijgbaar** | Archief | Status-banner onder de H1: "**Niet meer verkrijgbaar.** Nike verkoopt deze schoen niet meer. De gegevens blijven staan om te vergelijken." Beschikbaarheid en AI-knop vervallen. Na de tabbalk: eerst de AI-regel, dan "Verkrijgbare alternatieven" (D22, D34) |
| **Geen voorganger** | – | "Wat is nieuw" en de tab "Nieuw" vervallen |
| **Minder dan 3 alternatieven** | A6.1 | Toon wat er is. Nul: "Nog te weinig gegevens om vergelijkbare schoenen te kiezen."; "Vergelijk in tabel" vervalt |
| **Eén gender** | – | Statisch label in de hoek van de foto |
| **Geen foto** | – | Fotovlak met "Geen foto beschikbaar" (`caption`), zelfde afmeting; switch blijft in de hoek |
| **Fout** | 404 | "Deze schoen kennen we niet (meer)." + zoekveld + link "Alle schoenen" |
| **Fout client-side** | Maatkiezer, kopiëren, mijn schoen | Inhoud blijft staan. Kopiëren mislukt: "Vraag bekijken" gaat open |
| **Zonder JavaScript** | – | Alles leesbaar. Switch en land werken (HTML + CSS). Lagen openen via het `popover`-attribuut (niet modaal). AI-links voor alle 6 combinaties land × gender. Header verbergt niet. Tabbalk zonder actief item |

## 5. Wireframes

### 5.1 Mobiel (375 px), en het samenspel van header en tabbalk
```
┌─────────────────────────────────────────┐
│ Comparun                      [🔍] [☰]  │ header 56 (App Nav Bar); verbergt bij omlaag scrollen
├─────────────────────────────────────────┤
│ Nike                                    │ label
│ Vomero 18                               │ H1 28/36, 700
│ ┌─────────────────────────────────────┐ │
│ │                     ┌──────┬──────┐ │ │ switch 44, rechtsboven, 8 px inset
│ │                     │■Heren│Dames │ │ │
│ │                     └──────┴──────┘ │ │
│ │            [productfoto]            │ │ fotovlak 4:3, max 240
│ └─────────────────────────────────────┘ │
├─────────────────────────────────────────┤
│ Overzicht  Lijkt op  Reviews  Nieuw  Specs│ tabbalk 44, sticky
├─────────────────────────────────────────┤
│ [AI] Deels met AI gemaakt, gecontroleerd│ AI-regel (§3.1a): caption c2, stippellijn,
│      door een mens                      │ EU-icoon; scrolt mee, NIET sticky
│ Beschikbaarheid in Nederland, op basis  │ bodyS c2
│ van je locatie. wijzig                  │
│ ● Op voorraad bij Nike ↗                │ label 16/24
│ Heren · Adviesprijs € 160 · gecontro-   │ bodyS c2
│ leerd op 1 dec. 2026                    │
│ ┌─────────────────────────────────────┐ │
│ │ Vind de beste prijs met je AI-ass…  │ │ PRIMAIR 48, zwart
│ └─────────────────────────────────────┘ │
│                                         │
│ Samenvatting                            │ H2
│ Een zwaar gedempte trainer voor …       │ body, 4 regels
│ [AI] Samengevat met AI uit 3 reviews en │ AI-label (EU-icoon, caption, stippellijn)
│ de specs van Nike, gecontroleerd door … │
│                                         │
│ Kerncijfers                             │ H2
│ ─────────────────────────────────────── │
│ Demping (?)                    8–10 /10 │ lijst
│ ░░░░░░░███                    3 bronnen │
│ ─────────────────────────────────────── │
│ Responsiviteit (energie-        5–7 /10 │
│ teruggave) (?)                          │
│ ░░░░███░░░          gebaseerd op 1 bron │
│ ─────────────────────────────────────── │
│ Drop (?)                          10 mm │
│                              Bron: Nike │
│ ─────────────────────────────────────── │
│ Gewicht (?)                     ≈ 295 g │
│               schatting · heren EU 42 ⌄ │
│ ─────────────────────────────────────── │
│ Gebruik [Rustig/dagelijks] [Lange duur…]│
│ [AI] Scores met AI uit reviews gehaald… │ AI-label
│ Pluspunten / Minpunten + AI-label       │
│ Lijkt op (3)                            │ H2
│ Wat reviewers zeggen                    │ H2
│ Wat is nieuw t.o.v. Vomero 17           │
│ Alle kenmerken                          │
│ Over deze gegevens (bronnen, update)    │ caption
├─────────────────────────────────────────┤
│ footer (§8.29)                          │
└─────────────────────────────────────────┘
```

**Header en tabbalk tijdens het scrollen** (mobiel en tablet, < 1136 px):
```
Begin van de pagina      Omlaag gescrold, voorbij de foto   Daarna weer iets omhoog
┌──────────────────┐     ┌──────────────────┐              ┌──────────────────┐
│ header 56        │     │ tabbalk 44       │ top 0        │ header 56        │ terug (200 ms)
├──────────────────┤     ├──────────────────┤              ├──────────────────┤
│ titel, foto      │     │ inhoud           │              │ tabbalk 44       │ top 56 (200 ms)
│ tabbalk (in flow)│     │                  │              ├──────────────────┤
│ inhoud           │     │                  │              │ inhoud           │
```
- Eén regel: **de tabbalk plakt altijd direct onder wat er van de header zichtbaar is.** Header en tabbalk bewegen tegelijk, met dezelfde duur en curve (200 ms, `motion.easing.standard`), zodat ze als één blok lijken. Uitwerking in design system §8.27.
- Zichtbare hoogte bovenin: 100 px (header + tabbalk) of 44 px (alleen de tabbalk). `scroll-padding-top` volgt: 108 px of 52 px.
- Een tik op een tab scrollt omlaag; de header verbergt dan meteen, zodat de sectiekop direct onder de tabbalk komt.
- **De AI-regel plakt niet.** Hij hoort bij de inhoud en schuift bij omlaag scrollen onder de tabbalk weg. Een derde plakkende laag zou op 375 px te veel hoogte kosten en de rust breken. Wie terug wil: de tab "Overzicht" springt naar het begin van `#overzicht`, en dat begint bij de AI-regel.

### 5.2 Desktop (≥ 1136 px)
```
┌──────────────────────────────────────────────────────────────────────────────┐
│ Comparun  Alle schoenen  Hoe we werken   [🔍 Zoek een schoen…   ]  [NL|EN]  │ header 56, blijft staan
├──────────────────────────────────────────────────────────────────────────────┤
│ ┌──────────────────────────┐                                                 │
│ │            ┌──────┬─────┐│                                                 │
│ │            │■Heren│Dames││                                                 │
│ │ [productfoto]           ││  Nike                                           │
│ │                          │  Vomero 18                         H1 36/44     │
│ └──────────────────────────┘  (titel onderaan uitgelijnd naast de foto)      │
│        5 kolommen                         7 kolommen                         │
├──────────────────────────────────────────────────────────────────────────────┤
│ Overzicht   Lijkt op   Reviews   Nieuw   Specs                               │ tabbalk, sticky top 56
├──────────────────────────────────────────────────────────────────────────────┤
│ [AI] Deels met AI gemaakt, gecontroleerd door een mens                       │ AI-regel, volle breedte, scrolt mee
│ Beschikbaarheid in Nederland,…  │ Samenvatting                               │
│ ● Op voorraad bij Nike ↗        │ Een zwaar gedempte trainer …               │
│ Heren · € 160 · gecontr. 1 dec. │ Samengevat met AI …                        │
│ [Vind de beste prijs met je AI] │ Kerncijfers                                │
│                                 │ Demping (?)                     8–10 /10   │
│        5 kolommen               │ …                 7 kolommen               │
├──────────────────────────────────────────────────────────────────────────────┤
│ Pluspunten | Minpunten · Lijkt op (3 naast elkaar) · Wat reviewers zeggen    │
│ (2 kolommen) · Wat is nieuw · Alle kenmerken (Gevoel | Specs)                │
└──────────────────────────────────────────────────────────────────────────────┘
```
- De kop volgt het patroon van een albumkop (foto links, titel rechts onderaan uitgelijnd): de naam en de foto vormen één blok, de tabbalk ligt eronder over de volle breedte.
- In de HTML staat de titel vóór de foto (zoals mobiel); op desktop plaatst het grid de foto links. De titel is niet focusbaar, dus de focusvolgorde verandert niet.
- De header verbergt op desktop niet (er is ruimte genoeg); de tabbalk plakt op `top: 56px`.
- AI-prijszoeker als Modal (480 px breed).
- Tablet (600–1135): mobiel ontwerp; pros/cons naast elkaar; alternatieven 2 + 1; lagen als Modal.

## 6. Interactie en toegankelijkheid
- Switch, land en maat: radiogroepen; pijltjestoetsen binnen de groep. Een wijziging verplaatst de focus niet; een `aria-live="polite"`-regio meldt kort, bijv. "Dames: gewicht 263 g, opgave Nike" of "Land: België. Nu niet op voorraad bij Nike".
- De switch staat visueel in de foto, maar in de HTML direct na de foto (`<figure>` met de afbeelding, daarna de fieldset), zodat schermlezers eerst de foto en dan de keuze horen.
- Tabbalk: `<nav aria-label="Op deze pagina">` met links; geen `role="tablist"` (het zijn geen panelen).
- Lagen (Drawer/Modal): titel als `aria-labelledby`, focus naar de titel of het eerste element bij openen, Esc en ✕ sluiten, focus terug naar de knop. Met JS modaal (achtergrond inert); zonder JS via `popover` (niet modaal, wel Esc en tikken ernaast).
- AI-labels zijn links met een volledige naam ("Samengevat met AI uit 3 reviews en de specs van Nike, gecontroleerd door een mens. Lees hoe we AI gebruiken"). Het EU-icoon is `aria-hidden`: de naam van de link zegt al "met AI", zodat een schermlezer het niet dubbel hoort (design system §8.31).
- Header die verbergt: komt altijd terug als de toetsenbordfocus erin komt (WCAG 2.4.11: focus niet bedekt); `scroll-padding-top` volgt de zichtbare hoogte.
- Externe links: `↗` (in het font) met verborgen tekst "(opent externe site)"; hetzelfde tabblad.
- Citaten in een andere taal: `lang` op het origineel.

## 7. Open punten
1. **Prefill-links AI-assistenten**: te verifiëren door frontend (§3.2.2). Geen PO-beslissing nodig.
2. ~~Plek van de AI-regel~~: besloten in D34, direct onder de tabbalk (§3.1a). Gevolg ter info: de regel noemt niet meer welke onderdelen (dat past niet in één regel); dat doen de labels per onderdeel en "Hoe we werken".
3. **"Wat is nieuw" volgt de switch** (§3.8), naar analogie van D30. Ter info.
4. **Formulering AI-labels**: "gecontroleerd door een mens" (EN "checked by a person"). Het is nu één persoon (de PO). "Gecontroleerd door de redactie" klinkt groter dan het is. Ter info.
5. **Logo's in de AI-prijszoeker (D35), PO-vraag**: alleen OpenAI staat logogebruik toe; Anthropic en Perplexity niet zonder schriftelijke toestemming. Eén logo tussen twee namen maakt de lijst minder neutraal. Advies UX: geen logo's tot alle drie mogen, en eventueel toestemming vragen bij Anthropic en Perplexity. De spec volgt nu D35 letterlijk (logo alleen bij ChatGPT). Zie [`../ai-logos.md` §5](../ai-logos.md#5-open-vraag-voor-de-po).

Afgehandeld: accentkleur, naam, "Hoe we werken", "Ondergrond" verborgen (D23–D26); land automatisch (D27); AI-transparantie (D28); iconen (D29); gewicht in de vergelijking volgt gender (D30); hamburgermenu (D31); header, privacy, contact (D32); AI-regel onder de tabbalk met EU-icoon (D34).

## 8. Wat frontend van backend nodig heeft (aanvulling op het contract, data-model §11)
- **Gewicht per maat** voor alle maten, per gender, in EU/US/UK, plus de referentiemaat (voorkeur: lijst in de HTML).
- **Bronverdeling** per subjectief kenmerk; **bron per objectieve waarde** met `entry_method`.
- **Taal van elk citaat**, de vertaling in de paginataal, en of de vertaling met AI is gemaakt (altijd ja in de MVP, maar als veld, zodat het label klopt als er ooit een menselijke vertaling komt).
- **Per AI-onderdeel een vlag `ai_assisted` + `reviewed_at`** (samenvatting, pros & cons, vertaling, scores uit reviews), zodat het label alleen verschijnt waar het klopt en de AI-regel onder de tabbalk weet of er AI op de pagina staat.
- **Video-only reviewers** per schoen.
- **Beschikbaarheid bij de merkwebsite** per land × gender (status, URL, `checked_at`) en **adviesprijs** per land × gender.
- **Bronnen per pro/con**; **likeness** (score, coverage, uitlegzin EN/NL); **"Wat is nieuw"** (waarden + verschilzinnen, gewicht per gender).
- **Laatste update** van specs en beschikbaarheid (voor §3.10 en de footer).
