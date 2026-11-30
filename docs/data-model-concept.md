# Concept: datamodel en specs (voorbereiding datamodel-sessie)

_Opgesteld door backend, 30 november 2026. Status: **concept**, ter bespreking in de datamodel-sessie. Dit is geen besluit en geen ADR. Na de sessie volgen `docs/data-model.md` en de datamodel-ADR._

Opbouw volgt de agenda van het sessieplan (`docs/sessions/2026-12-datamodel-sessie.md`). Open vragen staan in §6 en zijn gekoppeld aan de agendapunten (A1–A10).

---

## 1. Bronnenverkenning per merk (A1)

**Methode.** Eenmalige steekproef op 30-11-2026 vanaf één thuis-IP, met een generieke user agent zonder persoonsgegevens. Per merk: robots.txt, de NL-homepage en 1 productpagina. Bij Nike en Puma was ook één overzichtspagina nodig om een productlink te vinden. Er zijn geen headless browsers gebruikt en er is geen bot-bescherming omzeild. Wat een 403, captcha of time-out gaf, staat als **geblokkeerd**.

| Merk | robots.txt voor productpagina's | JSON-LD `Product` | `offers.availability` | Specs in server-HTML | EU-domein (NL) | Bijzonderheden | Oordeel |
|---|---|---|---|---|---|---|---|
| **Puma** | Toegestaan (alleen filterparameters, `_next/` en `demandware` geblokkeerd) | Ja: `Product` + `ProductGroup` (variesBy kleur, 15 varianten) | **Ja, per colorway** (`InStock`/`OutOfStock`), prijs in EUR | **Drop 8 mm, stack 38/30 mm, gewicht 250 g (maat 42)**, foam (NITROFOAM), plaat (PWRPLATE), "Demping: Max", "800 km" | `eu.puma.com/nl/nl/` (zelfde patroon voor andere landen) | Server-rendered (Next.js). Specs staan als tekst in een lijst: met regex parsebaar. Beschrijving noemde "Wide" op een gewone pagina (datakwaliteit) | **Zeer geschikt** |
| **Nike** | Toegestaan (`/t/` is vrij, `*/p/` en checkout zijn geblokkeerd) | Ja: `ProductGroup` (variesBy kleur + maat, 38 varianten per maat, met GTIN) | **Nee**: alleen prijs per variant (EUR 139,99), geen `availability` | Drop 10 mm, gewicht ca. 243 g (**damesmaat 39**), foam (ReactX + Air Zoom). **Geen stack height** | `nike.com/nl/` (paden per land) | Server-rendered, zware pagina (~1,3 MB). Heren en dames hebben aparte pagina's en codes. GTX is een apart product. Maat in JSON-LD is "Size 5" (US) | **Geschikt**, stack ontbreekt |
| **Saucony** | Toegestaan (alleen zoeken, varianten en account geblokkeerd) | **Nee** (alleen `WebPage`/`Organization`), wel **microdata** (`itemprop="offers/availability/price"`) | **Ja, via microdata** (`InStock`), plus actie- en oorspronkelijke prijs (€ 112 / **€ 160**) | Categorie "Neutral", foam (PWRRUN+) in tekst. **Geen stack/drop/gewicht in server-HTML** (vermoedelijk client-side geladen) | `saucony.com/NL/nl_NL/` (Salesforce `saucony_eu`) | De NL-pagina bevat Duitse tekst: verwacht gemengde talen | **Redelijk**, specs nog uitzoeken |
| **On** | Toegestaan (`/pdp`, `/api` geblokkeerd), geen sitemap | Niet vastgesteld | Niet vastgesteld | Niet vastgesteld | `on.com/en-nl/` (NL-verzoek gaat naar Engels) | **Client-side gerenderd** (Nuxt-shell van 22 KB, productlinks niet in HTML), Cloudflare-challenge-script | **Niet geverifieerd** |
| **HOKA** | Toegestaan (o.a. `dwvar`, `pid=`, `Product-Variation` en categoriepaden geblokkeerd) | – | – | – | `hoka.com/en/nl/` | Homepage gaf een **DataDome-captcha** (403) | **Geblokkeerd** |
| **Asics** | Toegestaan (geen regels tegen EU-productpagina's) | – | – | – | `asics.com/nl/nl-nl/` | Homepage gaf een **Akamai "Access Denied"** (403) | **Geblokkeerd** |
| **Adidas** | robots.txt zelf gaf een 403 | – | – | – | `adidas.nl` (eigen domein per land) | WAF-blokkade (403) op robots.txt en homepage | **Geblokkeerd** |
| **New Balance** | robots.txt gaf een 403 (.com) of time-out (.nl) | – | – | – | `newbalance.nl` (eigen domein per land) | Geen antwoord of 403 | **Geblokkeerd** |

Wat dit betekent voor het datamodel:
- **Maatsystemen verschillen per merk en per veld**: "maat 42" (EU, Puma), "damesmaat 39" (EU, Nike-tekst) en "Size 5" (US, Nike JSON-LD). De referentiemaat heeft dus een eigen maatsysteem en gender nodig (§5).
- **Beschikbaarheid** komt per colorway (Puma) of per maat (Nike). Wij aggregeren naar **per versie per land** (brief).
- **Adviesprijs**: Saucony toont zowel de actieprijs als de oorspronkelijke prijs. De parser moet de **oorspronkelijke prijs** als adviesprijs nemen, niet de actieprijs.
- **Fabrikanten geven ook subjectieve labels** ("Demping: Max", "Neutral"). Die tellen als fabrikantbron voor subjectieve kenmerken (databeleid).

### Advies: startmerken
| Volgorde | Merk | Onderbouwing |
|---|---|---|
| 1 | **Puma** | Alles wat we nodig hebben staat gestructureerd of semi-gestructureerd op één pagina: beschikbaarheid per colorway, adviesprijs, stack voor/achter, drop en gewicht met referentiemaat. Dit is de referentie-parser. |
| 2 | **Nike** | Robuuste JSON-LD (varianten, GTIN, prijs) en drop en gewicht in de tekst. Stack ontbreekt, en beschikbaarheid moet uit een andere bron dan JSON-LD komen. Vraag O3. |
| 3 | **Saucony** | Beschikbaarheid en adviesprijs via microdata. Voor de specs is nog een korte spike nodig (staan ze in een toegestane, server-gerenderde bron?). Lukt dat niet, dan valt Saucony terug naar de 2e golf (O3). |
| Reserve | On | Pas als blijkt dat de specs zonder headless browser (of via een toegestane bron) te halen zijn. |

**Belangrijk risico:** deze steekproef draaide vanaf een thuis-IP. Een scraper op GitHub Actions draait vanaf datacenter-IP's, die vaker geblokkeerd worden. Dat moet een spike vóór de stack-ADR uitwijzen (O2).

---

## 2. Conceptmodel (A2)

Uitgangspunt is standaard Postgres. Er zijn geen engine-specifieke keuzes gemaakt, behalve twee standaardfuncties voor zoeken: `tsvector` en eventueel de contrib-extensie `pg_trgm` voor tikfouten. Die keuze komt in de stack-ADR.

**Kernkeuze (voorstel): "een schoen" = een `shoe_version`** (bijv. Pegasus 42). Het `shoe_model` (Pegasus) groepeert de versies. Colorways en heren/dames vallen onder de versie (vraag O4).

```mermaid
erDiagram
  brand ||--o{ shoe_model : heeft
  shoe_model ||--o{ shoe_version : "versies (41, 42)"
  shoe_version ||--o{ shoe_version : "opvolger_van / variant_van (GTX, Trail)"
  shoe_version ||--o{ shoe_alias : zoekt_op
  shoe_version ||--o{ colorway : heeft
  shoe_version ||--o{ spec_value : objectief
  shoe_version ||--o{ subjective_score : subjectief
  attribute ||--o{ spec_value : definieert
  attribute ||--o{ subjective_score : definieert
  source ||--o{ spec_value : levert
  source ||--o{ subjective_score : levert
  source ||--o{ review : publiceert
  review ||--o{ subjective_score : onderbouwt
  raw_document ||--o{ spec_value : herkomst
  raw_document ||--o{ availability_observation : herkomst
  retailer ||--o{ availability_observation : verkoopt
  country ||--o{ availability_observation : in
  shoe_version ||--o{ availability_observation : "per land"
  shoe_version ||--o{ msrp : "adviesprijs per land"
  country ||--o{ msrp : in
  brand ||--o{ size_chart : maattabel
  shoe_version ||--o{ text_i18n : "pros/cons, beschrijving"
```

### Entiteiten en belangrijkste velden
| Entiteit | Belangrijkste velden | Opmerking |
|---|---|---|
| `brand` | id, slug, name, website, `country_sites` (land → basis-URL) | 8 merken uit de brief |
| `shoe_model` | id, brand_id, slug, name ("Pegasus"), default `surface` | Familie over versies heen |
| `shoe_version` | id, model_id, slug, `version_label` ("42"), `display_name`, `release_year`, `fit_gender` (unisex/heren/dames/beide), `sales_status`, `sales_status_source` (afgeleid/handmatig), `predecessor_id`, `variant_of_id` + `variant_kind` (gtx/trail/…), `origin` (catalogus/gebruiker), `search_vector` | **De "schoen" van de UI**: detailpagina, likeness en vergelijking |
| `shoe_alias` | version_id, alias, kind (afkorting/oude naam/regio), lang | Bijv. "Peg 42", "Air Zoom Pegasus 42" |
| `colorway` | id, version_id, `manufacturer_code` (IB1881-001, 312123-19), color_name, gender, image_url, gtin[] | Voor foto's en het matchen van aanbiederpagina's. Niet in de likeness |
| `attribute` | key, kind (objectief/subjectief), value_type (getal/enum/tekst), unit, scale_min/max, `likeness_weight`, `rubric_version` | Een definitietabel: kenmerken toevoegen zonder schemawijziging |
| `spec_value` | version_id, attribute_key, value_num / value_enum / value_text, unit, `ref_size` + `ref_size_system` + `ref_gender` (bij gewicht), source_id, source_url, raw_document_id, `observed_at`, `is_current`, `is_estimate`, `entry_method` (parser/handmatig) | **Fabrikant leidend**: de "geldende" waarde komt via een view met de prioriteit fabrikant > lab > overig. Andere waarden blijven bewaard als historie of tweede bron |
| `subjective_score` | version_id, attribute_key, source_id, review_id, `score_min`, `score_max`, `status` (voorgesteld/goedgekeurd/afgewezen), `evidence_quote`, `evidence_timestamp`, `evidence_url`, `rubric_version`, `extracted_by` (claude-code/llm-job/handmatig/parser), `approved_by`, `approved_at` | Uitvoerschema van ADR-0001, ook bruikbaar voor de latere job. Alleen `goedgekeurd` gaat live. Fabrikantlabels ("Demping: Max") komen via de parser binnen, met een mapping naar de schaal |
| `source` | id, type (fabrikant/lab/reviewer/aanbieder), name, url, platform (youtube/web), `subscriber_count`, `subscriber_checked_at`, `main_activity_shoe_reviews` (bool), `admitted` (bool), languages | Toelatingsregel ≥ 5.000 abonnees en hoofdactiviteit, controleerbaar opgeslagen |
| `review` | id, source_id, version_id (leeg tot gematcht), url, kind (geschreven/video), title, published_at, `content_hash`, `queue_status` (te_beoordelen/verwerkt/niet_relevant/fout) | De lijst "te beoordelen" uit ADR-0001. De hash voorkomt dubbel werk (interpretatie-job §2) |
| `raw_document` | id, source_id, url, fetched_at, http_status, `content_hash`, `parser_name` + `parser_version`, storage_ref, `extracted_json` | Stap 1 van de pijplijn. De volledige HTML alleen opslaan bij een nieuwe hash (O13) |
| `country` | code (NL, BE, …), currency, default_lang, `active` | |
| `retailer` | id, name, website, `is_brand_store`, countries[], `availability_method` (jsonld/microdata/handmatig) | De merkwinkel is aanbieder #1 per land |
| `availability_observation` | version_id, country, retailer_id, url, `status` (op_voorraad/uitverkocht/onbekend), `colorways_in_stock` (aantal), checked_at, raw_document_id | Eén regel per run. De view `availability_current` geeft per versie per land de laatste status |
| `msrp` | version_id, country, amount, currency, observed_at, source_id, `valid_from`/`valid_to` | Oorspronkelijke prijs, niet de actieprijs |
| `size_chart` | brand, gender, eu, uk, us, `foot_length_mm` | Voor de maatconversie en gewichtsinterpolatie (§5) |
| `text_i18n` | entity, entity_id, field (pro/con/description/jargon), lang (en/nl), text, `origin` (fabrikant/redactie/vertaald), `status` (concept/goedgekeurd) | Vertaalbare teksten. Attribuutlabels en jargon gaan via dezelfde tabel |

### Verkoopstatus
`sales_status` ∈ {`aangekondigd`, `verkrijgbaar`, `beperkt` (in < helft van de actieve landen), `niet_meer_verkrijgbaar`}. Deze status wordt afgeleid uit `availability_current`, met een handmatige override. De regel staat in O10. Schoenen worden nooit verwijderd (archief).

### Zoeken (full-text in de database)
| Veld | Gewicht | Voorbeeld |
|---|---|---|
| model + version_label | A | "pegasus 42" |
| brand.name | B | "nike" |
| shoe_alias.alias | B | "peg 42", "air zoom pegasus 42" |
| model-slug zonder spaties | C | "pegasus42" |

- `search_vector` bevat bovenstaande velden. Gebruik de `simple`-configuratie: merknamen zijn niet taalgebonden, dus geen NL/EN-stemming.
- Trigram-similariteit vangt tikfouten op ("pegassus").
- Versies met `niet_meer_verkrijgbaar` blijven vindbaar, maar komen lager in de ranking.

---

## 3. Kenmerkenlijst (A3)

Schaal voor subjectieve kenmerken: **1–10, gehele getallen**, opgeslagen als bereik (`score_min`–`score_max`). Een enkele score is een bereik met min = max.

### Objectieve kenmerken (fabrikant leidend)
| Kenmerk | Eenheid / waarden | Bron(nen) | Plausibiliteitscheck | Gevonden bij |
|---|---|---|---|---|
| Stack height hiel | mm | fabrikant; lab als fallback (O3) | 15–50 | Puma |
| Stack height voorvoet | mm | fabrikant; lab als fallback | 8–45 | Puma |
| Drop | mm | fabrikant; anders berekend als hiel − voorvoet (`is_estimate`) | 0–15 | Puma, Nike |
| Gewicht | g + referentiemaat/-systeem/-gender | fabrikant | 120–450 g | Puma (EU 42), Nike (dames EU 39) |
| Ondergrond | enum: weg / trail / hybride | fabrikant (categorie op site) | verplicht | alle |
| Gebruik (categorie) | enum: dagelijks / tempo / wedstrijd / herstel-max (zie O14) | fabrikant + redactie | verplicht | Puma, Saucony ("Neutral") |
| Steuntype | enum: neutraal / stabiliteit | fabrikant | verplicht | Saucony ("Neutral") |
| Type foam | merknaam (ReactX, NITROFOAM, PWRRUN+) + **klasse** enum: EVA / TPU / PEBA / supercritical-EVA / blend / onbekend | fabrikant (naam); klasse via een redactionele mapping per foamnaam | naam verplicht | Nike, Puma, Saucony |
| Materiaal upper | enum: engineered mesh / knit / woven / overig + vrije tekst | fabrikant | – | Nike ("mesh") |
| **Voorstel**: plaat | enum: geen / nylon-TPU / carbon | fabrikant | – | Puma (PWRPLATE) |
| **Voorstel**: opgegeven levensduur | km | fabrikant | 200–1500 | Puma (800 km) |
| **Voorstel**: breedte-opties | set: normaal / wide / extra wide | fabrikant | – | Saucony, Puma |

### Subjectieve kenmerken (fabrikant, lab en reviewers wegen even zwaar)
| Kenmerk | Bron(nen) | 2/10 | 5/10 | 8/10 |
|---|---|---|---|---|
| **Demping** (hoeveelheid bescherming) | fabrikantlabel (bijv. Puma "Max" → 9), lab (stack, schokabsorptie), reviewers | Minimaal: je voelt de grond, geschikt voor korte, snelle loopjes | Gemiddeld: comfortabel tot ~15 km, daarna wordt het merkbaar | Veel: beschermd op lange duurlopen, benen blijven fris |
| **Responsiviteit** (energieteruggave, "pop") | fabrikant (claims), lab (energieteruggave %), reviewers | Dood/vlak: de foam absorbeert, geen terugveer | Neutraal: voelt niet traag, maar ook niet levendig | Veerkrachtig: duidelijke terugveer, nodigt uit om te versnellen |
| **Steun/stabiliteit** | fabrikant (steuntype), lab (torsiestijfheid, breedte), reviewers | Instabiel: smalle basis, zachte foam, kantelt makkelijk | Neutraal-stabiel: geen correctie, maar voelt ook niet wiebelig | Duidelijke ondersteuning: brede basis, guide rails of een stevige mediale kant |
| **Zoolduurzaamheid** | fabrikant (km-claim, rubbersoort), lab (slijttest, hardheid, dikte buitenzool), reviewers (km-verslagen) | Slijt snel: zichtbare slijtage na < 300 km, weinig rubber | Normaal: ~500 km zonder grote slijtage | Zeer duurzaam: > 800 km, nauwelijks slijtage aan rubber |
| **Voorstel: zachtheid** (los van de hoeveelheid) | lab (durometer HA), reviewers | Hard en stevig | Gemiddeld | Zeer zacht, "zinkt in" |
| **Voorstel: pasvorm/ruimte voorvoet** | lab (breedte voorvoet mm), reviewers | Smal/krap | Gemiddeld | Ruim |

Rubricregels (ook voor ADR-0001 en de latere job): een score alleen met bewijs (citaat of tijdstempel). Een reviewer zonder uitspraak over een kenmerk = geen score, nooit een gok. Een bereik mag maximaal 3 punten breed zijn per bron.

**Voorstel voor de samenvattingscijfers bovenaan de detailpagina (A3):** demping, responsiviteit, drop, gewicht (in de maat van de gebruiker, "≈"), en ondergrond + gebruik als label.

---

## 4. Likeness v0 (A5, A6)

### Kenmerken en conceptgewichten
| Kenmerk | Gewicht | Normalisatiebereik R | Similariteit |
|---|---|---|---|
| Ondergrond | **filter** | – | Alleen alternatieven met dezelfde ondergrond (hybride telt bij beide) |
| Demping | 20 | 10 (schaalpunten) | 1 − \|Δ\|/R |
| Responsiviteit | 15 | 10 | 1 − \|Δ\|/R |
| Drop | 15 | 12 mm | 1 − \|Δ\|/R |
| Gewicht (genormaliseerd naar heren-EU 42, §5) | 15 | 120 g | 1 − \|Δ\|/R |
| Stack hiel | 10 | 20 mm | 1 − \|Δ\|/R |
| Steun (score, of steuntype als die ontbreekt: gelijk 1 / anders 0) | 10 | 10 | 1 − \|Δ\|/R |
| Gebruik | 10 | – | gelijk 1, buren 0,5 (dagelijks↔tempo, tempo↔wedstrijd, dagelijks↔herstel-max), anders 0 |
| Plaat | 5 | – | ordinaal geen=0, nylon/TPU=0,5, carbon=1 → 1 − \|Δ\| |
| **Totaal** | **100** | | |

Zoolduurzaamheid, foamklasse en upper doen in v0 **niet** mee. Ze zeggen weinig over "voelt hetzelfde". Ze staan wel in de vergelijkingstabel.

### Berekening
1. **Subjectief bereik → één punt**: per brongroep (fabrikant, lab, reviewers) het midden van het gecombineerde bereik. Daarna het gemiddelde van de aanwezige groepen (de groepen wegen even zwaar, databeleid). Alleen `goedgekeurde` scores tellen.
2. **Normalisatie**: vaste R per kenmerk (zie tabel), niet afhankelijk van de dataset. Zo blijft een score stabiel en uitlegbaar als er schoenen bijkomen. sim_i = max(0, 1 − |a − b| / R_i).
3. **Ontbrekende waarden**: een kenmerk dat bij een van beide schoenen ontbreekt, valt weg. De gewichten worden herverdeeld: score = Σ wᵢ·simᵢ / Σ wᵢ (over de aanwezige kenmerken). Is de **dekking** (Σ aanwezige gewichten) < 70, dan tonen we de schoen niet als alternatief. De UI toont "gebaseerd op x van 8 kenmerken".
4. **Score** = afgerond op hele procenten.
5. **Uitlegzin**: "{score}% gelijk: {overeenkomsten}, {verschillen}".
   - Overeenkomsten: de kenmerken met |Δ|/R ≤ 0,05 en het hoogste gewicht (max. 2) → "zelfde drop", "vergelijkbare demping".
   - Verschillen: de kenmerken met een aandeel van ≥ 20% in het verlies (verlies = Σ wᵢ·(1 − simᵢ)), max. 3, met richting en intensiteit: |Δ|/R ≤ 0,20 → "iets", > 0,20 → "duidelijk". Woorden per kenmerk: meer/minder demping, responsiever/minder responsief, hogere/lagere drop, lichter/zwaarder, hogere/lagere stack, "meer een {gebruik}schoen".
   - Een ontbrekend kenmerk dat meetelt voor de dekking wordt benoemd: "steun nog onbekend".

### Voorbeeld 1 (illustratieve waarden, geen echte schoenen)
| Kenmerk | Schoen A | Schoen B | sim | w | w·sim |
|---|---|---|---|---|---|
| Demping (midden) | 6,5 | 7,5 | 0,90 | 20 | 18,0 |
| Responsiviteit | 6,0 | 6,5 | 0,95 | 15 | 14,25 |
| Drop | 10 mm | 10 mm | 1,00 | 15 | 15,0 |
| Gewicht (heren EU 42) | 285 g | 270 g | 0,875 | 15 | 13,125 |
| Stack hiel | 38 mm | 40 mm | 0,90 | 10 | 9,0 |
| Steun | 4 | 4 | 1,00 | 10 | 10,0 |
| Gebruik | dagelijks | dagelijks | 1,00 | 10 | 10,0 |
| Plaat | geen | geen | 1,00 | 5 | 5,0 |
| **Totaal** | | | | 100 | **94,4 → 94%** |

Verlies 5,6 punten. Daarvan demping 2,0 (36%) en gewicht 1,9 (33%); stack 1,0 (18%) blijft onder de drempel. Uitleg: **"94% gelijk: zelfde drop en steun, iets meer demping en iets lichter."**

### Voorbeeld 2 (illustratieve waarden, met een ontbrekend kenmerk)
| Kenmerk | Schoen A | Schoen C | sim | w | w·sim |
|---|---|---|---|---|---|
| Demping | 6,5 | 7,0 | 0,95 | 20 | 19,0 |
| Responsiviteit | 6,0 | 8,5 | 0,75 | 15 | 11,25 |
| Drop | 10 mm | 8 mm | 0,833 | 15 | 12,5 |
| Gewicht | 285 g | 230 g | 0,542 | 15 | 8,125 |
| Stack hiel | 38 mm | 40 mm | 0,90 | 10 | 9,0 |
| Steun | 4 | _ontbreekt_ | – | (10) | – |
| Gebruik | dagelijks | tempo | 0,50 | 10 | 5,0 |
| Plaat | geen | nylon | 0,50 | 5 | 2,5 |
| **Totaal** | | | | 90 (dekking 90) | 67,4 / 90 = **75%** |

Verlies 22,6 punten (van 90). Daarvan gewicht 6,9 (30%) en gebruik 5,0 (22%); responsiviteit 3,75 (17%) blijft onder de drempel. Uitleg: **"75% gelijk: vergelijkbare demping, maar duidelijk lichter en meer een temposchoen. Steun nog onbekend."**

---

## 5. Gewicht per maat (A7)

| Onderdeel | Voorstel |
|---|---|
| Opslag | Alleen de **opgegeven** fabrikantwaarde als `spec_value`: `value_num`=250, `ref_size`=42, `ref_size_system`=EU, `ref_gender`=heren, `is_estimate`=false. Heren en dames apart als de fabrikant beide geeft |
| Maatsysteem | **Intern: voetlengte in mm** (mondopoint) via de `size_chart` per merk en gender, omdat EU/US/UK per merk anders omrekenen. In de UI: **EU-maat** als standaard (Europese markt), US/UK als weergave-optie |
| Interpolatie | Lineair op voetlengte: `w(s) = w_ref × (1 + c × (L(s) − L_ref))`, met `c` ≈ 0,6% per mm (≈ 4% per hele EU-maat). `c` staat in config met een versie (`weight-interp-v1`) en wordt gekalibreerd op merken die meerdere maten publiceren |
| Afronden | Op 5 g, met "≈" in de UI |
| "Schatting" | Niet opslaan maar **berekenen bij het lezen** (view/functie). Het contract levert `{ grams, estimated: true, method: "weight-interp-v1", basedOn: { size: "42", system: "EU", gender: "heren" } }`. Is de gevraagde maat de referentiemaat, dan geldt `estimated: false` |
| Likeness | Vergelijkt altijd op heren-EU 42 (of het dichtstbijzijnde, geïnterpoleerd), zodat merken met verschillende referentiematen vergelijkbaar worden |
| Dames-only referentie (Nike-voorbeeld) | Omrekenen via voetlengte naar heren-EU 42, gelabeld als schatting. Een echte herenwaarde heeft altijd voorrang |

---

## 6. Open vragen voor de PO

| # | Agenda | Vraag | Aanbeveling |
|---|---|---|---|
| O1 | A1 | Welke 2–3 merken eerst? | **Puma, Nike, Saucony** (§1). Saucony onder voorbehoud van een spec-spike; On als reserve |
| O2 | A1 | De scraper op GitHub Actions (datacenter-IP) kan vaker geblokkeerd worden dan deze steekproef. Accepteren we een spike vóór de stack-ADR? | **Ja**: één handmatige workflow-run die per startmerk 1 pagina ophaalt. Uitkomst meewegen in de stack-ADR |
| O3 | A1/A3 | De fabrikant publiceert niet alles (Nike: geen stack; Saucony: specs niet in server-HTML). Mag een labwaarde of een handmatige invoer van de fabrikantpagina dat gat vullen? | **Ja, met label**: eerst handmatige invoer vanaf de fabrikantpagina (`entry_method=handmatig`, bron-URL), dan een labwaarde (gelabeld "labmeting"). De fabrikant overschrijft altijd zodra die publiceert |
| O4 | A1 | Hoe gaan we om met merken die bots blokkeren (Adidas, New Balance, Asics, HOKA)? | **Niet omzeilen.** Opties: (a) het merk om een feed of toestemming vragen, (b) handmatige invoer van specs met bron-URL, (c) beschikbaarheid via aanbieders. Advies: (b) + (c) voor de 2e golf, en (a) parallel proberen |
| O5 | A2 | Is een nieuwe versie (Pegasus 41 → 42) een aparte schoen? | **Ja**: `shoe_version` is de schoen, gekoppeld via `predecessor_id` ("vorige versie"-link en vergelijking) |
| O6 | A2 | Colorways en heren/dames: samen of apart? | **Samen onder één versie**. Colorway alleen voor foto's en het matchen van aanbieders. Heren/dames samen, met gewicht per gender. Een apart damesmodel (andere last of foam) wordt een `variant_of` |
| O7 | A2/A5 | GTX-, Trail- en Wide-uitvoeringen? | GTX/Trail = **aparte versie** met `variant_of` (andere specs en ondergrond). Wide = **breedte-optie** van dezelfde versie |
| O8 | A3 | Schaal en vorm van subjectieve scores? | **1–10, gehele getallen, als bereik**. De rubric uit §3 wordt versie 1 en wordt gedeeld met ADR-0001 en de job |
| O9 | A3 | Welke samenvattingscijfers staan bovenaan? | Demping, responsiviteit, drop, gewicht (≈ in jouw maat), plus de labels ondergrond en gebruik |
| O10 | A4 | Vanaf hoeveel bronnen tonen we een bereik? | **Vanaf 2 bronnen** (uit minimaal 2 verschillende brongroepen óf 2 reviewers). Bij 1 bron: de waarde met "1 bron". "Even zwaar" = per **brongroep** even zwaar, niet per individuele bron |
| O11 | A4 | Welke labbronnen? | Alleen bronnen waarvan de **voorwaarden hergebruik toestaan** of die toestemming geven. Geen labdata scrapen van sites die dat verbieden. Voor de MVP mag lab leeg blijven |
| O12 | A4 | Startlijst reviewers | De PO kiest 5–8 kanalen/sites (EN + NL). Backend legt `subscriber_count` + datum vast. We beginnen met geschreven reviews (ADR-0001) |
| O13 | A1/stack | Bewaren we ruwe pagina's (Nike ~1,3 MB per pagina, dagelijks)? | **Alleen de geëxtraheerde JSON-LD/microdata + het relevante HTML-fragment + de hash**. De volledige HTML alleen als de hash verandert (gratis opslag blijft klein) |
| O14 | A5 | Categorieën en likeness | **Ondergrond als harde filter**, gebruik als gewogen kenmerk (buren 0,5). Stabiliteit is een steuntype, geen categorie |
| O15 | A6 | Gewichten en uitlegzin | De gewichten uit §4 als v0, met 70% minimale dekking en het zinformat "{score}% gelijk: {overeenkomsten}, {verschillen}". Na de startdata herijken op 5–10 paren die de PO intuïtief beoordeelt |
| O16 | A7 | Welke landen in de MVP? | **NL, BE, DE** (+ FR als de parsers per land identiek blijken). Elk land vraagt per merk een eigen run |
| O17 | A7 | Maat voor interpolatie en weergave | Intern voetlengte (mm), in de UI EU-maat. Vergelijken op heren-EU 42 |
| O18 | A8 | Wanneer is een schoen "zeker te koop"? | Een aanbieder toont `InStock` voor ≥ 1 colorway, gecontroleerd **≤ 48 uur** geleden. De merkwinkel eerst, daarna 3–4 aanbieders per land (startlijst via de PO) |
| O19 | A8 | Wat triggert "niet meer verkrijgbaar"? | De productpagina geeft 404 of verdwijnt uit de sitemap, **of** de schoen is ≥ 30 dagen in geen enkel actief land op voorraad. Met een handmatige override |
| O20 | A9 | Welke teksten EN/NL, en wie schrijft ze? | EN/NL: kenmerklabels, jargonuitleg (UX), pros & cons, samenvatting. Fabrikantteksten blijven in de originele taal. Pros & cons via dezelfde flow als ADR-0001 (Claude Code-voorstel → PO keurt goed), met `status` in `text_i18n` |
| O21 | A10 | Eigen schoen van de gebruiker | **In het model** (`shoe_version.origin = gebruiker`, specs met `entry_method=gebruiker`), de UI later. Geen login nodig zolang de schoen alleen lokaal in de browser staat |
