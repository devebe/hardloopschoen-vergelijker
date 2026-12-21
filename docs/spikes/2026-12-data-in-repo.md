# Spike: data in de repo in plaats van een database (december 2026)

_Backend, 21 december 2026. Bijlage bij ADR-0009 (concept). Onderzoek, geen besluit._

## Aanleiding
De product owner heeft besloten: **geen database in de MVP**. Supabase (ADR-0006, keuze 3) vervalt. De dagelijkse scraper (GitHub Actions, TypeScript, geen LLM) schrijft genormaliseerde data als bestanden in `data/`, via een dagelijkse PR. Waarnemingen zijn append-only. Astro bouwt daaruit de pagina's, de likeness en een zoekindex. De zoekbalk zoekt in de browser. Na de MVP is Neo4j een mogelijke richting.

Deze spike beantwoordt zes vragen: bestandsformaat, groei, zoeken, gevolgen voor het datamodel, datakwaliteitschecks en Neo4j. De inrichting van de data-PR zelf (token, auto-merge, één PR per dag) is van DevOps en staat in hun spike.

Alle externe bronnen zijn gecontroleerd op **21 december 2026** (zie [Bronnen](#bronnen)).

---

## 1. Bestandsformaat en mapstructuur van `data/`

### 1.1 Vergelijking

| Criterium | CSV | JSON (één bestand per entiteit) | JSON Lines (één object per regel) |
|---|---|---|---|
| Leesbare diff in een PR | Goed: één regel per rij. Lange tekst met komma's of regeleinden wordt rommelig | Matig: één wijziging raakt vaak meerdere regels (komma's, haakjes). Grote arrays geven grote diffs | Goed: één regel per waarneming |
| Append-only | Goed: regels achteraan | Slecht: toevoegen wijzigt de afsluitende `]` | Goed: regels achteraan, geen afsluiter |
| Schema-validatie in CI | Kan, na parsen (alles is tekst; typen via coercion) | Goed (JSON Schema of Zod) | Goed, per regel (Zod) |
| Typen in TypeScript | Alles is `string`; Zod zet om | Native typen (getal, bool, null, lijst) | Native typen |
| Geneste data (lijsten, citaten) | Lijsten met `;`; geneste objecten niet | Goed | Goed |
| Import in Neo4j | **Direct**: `LOAD CSV WITH HEADERS` en `neo4j-admin database import` lezen CSV, met aparte bestanden voor nodes en relaties | Via APOC of een script | Via APOC of een script |
| Handmatig bewerken | Goed (ook in een spreadsheet) | Matig | Matig |

### 1.2 Voorstel: een mix
- **CSV voor entiteiten en relaties** (de catalogus en redactionele stamgegevens). Klein, mens-bewerkbaar en direct importeerbaar in Neo4j. Eén bestand per entiteit, één bestand per relatie.
- **JSON Lines voor waarnemingen** van de scraper (append-only). Getypt, genest waar nodig, één regel per waarneming.
- **JSON voor configuratie en voor extracties** (rubric-uitvoer per review). Die bestanden worden één keer geschreven en daarna niet meer gewijzigd.
- **Handmatige invoer** (A3.4, P3) als **CSV**, append-only. Mensen typen makkelijker in CSV.
- **Goedkeuring** (ADR-0001) als een **append-only beslissingenlog** (JSONL). De status van een voorstel wordt nooit overschreven; de laatste beslissing geldt.

Eén schemadefinitie in `shared/schema/` (Zod) beschrijft elk bestand. Daaruit volgen de TypeScript-typen voor de build en de frontend en de validatie in CI. Een JSON Schema kan daaruit gegenereerd worden voor andere tools.

### 1.3 Mapstructuur

```
data/
  README.md                         regels: formaat, append-only, wie wat schrijft
  config/                           JSON, gewijzigd via PR, geversioneerd in de naam
    likeness-v0.json                gewichten, bereiken R, drempels (§8)
    weight-interp-v1.json           c = 0,006 per mm (§9)
  entities/                         CSV, stamgegevens; rijen wijzigen mag, id's verwijderen niet
    brands.csv
    shoe_models.csv
    shoe_versions.csv
    shoe_aliases.csv
    product_codes.csv
    foams.csv
    attributes.csv
    countries.csv
    sources.csv                     reviewers, fabrikanten (toelating A4.6)
    source_reach.csv
    brand_pages.csv                 de merkpagina per versie × land × gender (D19)
    size_charts.csv
    manufacturer_label_map.csv
    product_images.csv
  relations/                        CSV, altijd de kolommen from_id,to_id (+ eigenschappen)
    version_predecessor.csv         (versie)-[:PREDECESSOR]->(versie)
    version_variant_of.csv          (GTX)-[:VARIANT_OF {kind}]->(basis)
  manual/                           CSV, append-only, handmatige invoer
    spec_values.csv                 entry_method = handmatig | reviewer_meting (A3.4, P3)
    sales_status_overrides.csv      A8.3; de laatste regel per versie geldt
  observations/                     JSONL, append-only, alleen de scraper schrijft
    specs/{brand}/{YYYY}.jsonl
    msrp/{brand}/{YYYY}.jsonl
    brand_pages/{brand}/{YYYY}/{YYYY-MM}.jsonl   beschikbaarheid + verkoopstatus
    reviews/{source}/{YYYY}.jsonl                gevonden reviews ("te beoordelen")
  reviews/
    extractions/{review_id}.extraction-v1.json   uitvoer van de Claude Code-opdracht (rubric v1)
    decisions.jsonl                              append-only: goedgekeurd / afgewezen per item
  texts/
    {version_id}.json               samenvatting en pros & cons EN/NL (voorstel; status via decisions)
  runs/{YYYY}/{MM}/{run_id}.json    één bestand per run (vervangt scrape_run)
```

De relaties tussen een kind en zijn ouder (model → merk, versie → model) staan als kolom in het node-bestand (`brand_id`, `model_id`). Dat leest makkelijk in TypeScript en `LOAD CSV` maakt er een relatie van. Alle andere relaties staan in `relations/`. Voor `neo4j-admin database import` (aparte headers als `:ID`, `:START_ID`, `:END_ID`) maakt een klein exportscript later de bestanden met die headers; dat hoeft niet in `data/` zelf.

Na de MVP komen er relaties bij die in een graph tot hun recht komen, bijv. `shoe_comparison` (A6.5: "reviewer zegt A lijkt op B") en het likeness-resultaat als `(A)-[:LIKE {score}]->(B)`.

### 1.4 Voorbeelden

`data/entities/shoe_versions.csv`
```csv
id,model_id,version_label,display_name,release_year,genders,origin
nike-vomero-18,nike-vomero,18,Nike Vomero 18,2025,heren;dames,catalogus
nike-vomero-17,nike-vomero,17,Nike Vomero 17,2023,heren;dames,catalogus
```

`data/relations/version_predecessor.csv`
```csv
from_id,to_id
nike-vomero-18,nike-vomero-17
```

`data/entities/brand_pages.csv`
```csv
id,version_id,country,gender,url,matched_via,active
nike-vomero-18.nl.heren,nike-vomero-18,NL,heren,https://www.nike.com/nl/t/...,code,true
```

`data/observations/specs/nike/2026.jsonl` (één regel; hier afgebroken voor de leesbaarheid)
```json
{"version_id":"nike-vomero-18","attribute":"weight_g","gender":"heren","value":325,
 "ref_size":"44","ref_size_system":"EU","ref_gender":"heren","source_id":"nike",
 "source_url":"https://www.nike.com/nl/t/...","entry_method":"parser","is_estimate":false,
 "observed_at":"2026-12-21T04:10:12Z","run_id":"2026-12-21T04-00Z",
 "parser":"nike@1.0.0","extract_hash":"sha256:9f2c41d0a7be35e1"}
```

`data/observations/brand_pages/nike/2026/2026-12.jsonl`
```json
{"page_id":"nike-vomero-18.nl.heren","run_id":"2026-12-21T04-00Z","checked_at":"2026-12-21T04:11:40Z","http_status":200,"result":"ok","schema_availability":["InStock"],"in_stock":true,"parser":"nike@1.0.0","extract_hash":"sha256:1c0e77a2b9f04d3a"}
```

`data/manual/spec_values.csv`
```csv
version_id,attribute,gender,value,ref_size,ref_size_system,ref_gender,source_id,source_url,entry_method,quote,entered_at,entered_by
nike-vomero-18,stack_heel_mm,,46,,,,bitr,https://believeintherun.com/...,reviewer_meting,"...",2026-12-21,backend
```

`data/reviews/decisions.jsonl`
```json
{"item_id":"bitr-nike-vomero-18#cushioning","decision":"goedgekeurd","decided_at":"2026-12-22T10:00:00Z","decided_by":"po","pr":45}
```

### 1.5 Afspraken voor deterministische, idempotente bestanden
- UTF-8, LF, één regel per record, een regeleinde aan het eind.
- Vaste kolomvolgorde (CSV) en vaste sleutelvolgorde (JSONL), met één serializer in `shared/`.
- Entiteitbestanden gesorteerd op `id`; waarnemingen in volgorde van `observed_at`.
- Tijd altijd in UTC, ISO 8601. `run_id` is de starttijd van de run.
- Id's zijn stabiele slugs (er is geen database die id's uitdeelt). Een id wordt nooit hergebruikt of verwijderd.
- De scraper maakt geen catalogus-entiteiten aan. Vindt hij een nieuw product op een merkpagina, dan schrijft hij een waarneming "gevonden"; backend voegt de versie via een gewone PR toe. (Voorstel, zie open punten.)

## 2. Groei van de repo

### 2.1 Wat we niet bewaren
- **Geen ruwe HTML in de repo.** Een merkpagina is enkele honderden KB; 900 pagina's per dag zou honderden MB per dag zijn. Bewaard wordt alleen wat de parser eruit haalt, plus `extract_hash` (hash van de genormaliseerde gestructureerde data, niet van de HTML: de HTML verandert elke dag door tokens en tracking) en de parserversie.
- **Ruwe pagina's alleen bij een parserfout**, als Actions-artifact met korte bewaartijd (voorstel 7 dagen), om te debuggen. Let op: artifacts van een openbare repo zijn te downloaden voor iedereen met een GitHub-account. Testfixtures worden bewust gekozen en ingekort in de repo gezet (geen live calls in tests).
- **Alleen een nieuwe regel als de waarde verandert** (change-only). Geen "laatst gezien"-kolom die elke dag wordt overschreven: dat breekt append-only en geeft elke dag een diff op elke rij.
- **"Laatst gecontroleerd" komt uit het runbestand.** Per run en per bron staat daar de status, het aantal pagina's en de lijst pagina's die faalden. Een pagina is in een run gecontroleerd als haar bron `ok` was en de pagina niet in de foutenlijst staat. Zo blijven "≤ 48 uur" (A8.1) en "3 runs achter elkaar weg" (A8.3) berekenbaar.
- **Verdwijnt een waarde** bij de fabrikant, dan schrijft de parser een expliciete regel met `"value": null, "removed": true`. Er wordt niets weggehaald.

`raw_document` uit het model hoort dus **niet** meer in de repo. Wat ervan overblijft (`parser`, `extract_hash`, `observed_at`) staat in elke waarneming.

### 2.2 Schatting
Aannames voor de MVP: 3 merken, tot 150 versies, 3 landen, 2 genders. Dat zijn tot 900 merkpagina's per dag. Een JSONL-regel is ca. 200–250 bytes.

| Stroom | Elke dag alles schrijven | Change-only (voorstel) |
|---|---|---|
| Merkpagina's (beschikbaarheid + verkoopstatus) | 900 × 200 B = 180 KB/dag ≈ **66 MB/jaar** | ca. 3% wijzigt per dag: 27 regels ≈ 5 KB/dag ≈ **2 MB/jaar** |
| Runbestand | – | ca. 3 KB/dag ≈ 1 MB/jaar |
| Specs | – | eenmalig ca. 3.000 regels ≈ 0,8 MB, daarna ca. 0,3 MB/jaar (nieuwe versies) |
| Adviesprijzen | – | eenmalig ca. 150 KB, daarna enkele KB/jaar |
| Reviews en extracties | – | ca. 300 reviews × 8 KB ≈ 2,4 MB/jaar |
| **Totaal (3 merken)** | ca. 70 MB/jaar | **ca. 5–7 MB/jaar** |
| **Totaal (8 merken, ca. 400 versies)** | ca. 180 MB/jaar, en een dagelijkse diff van ca. 500 KB | **ca. 15–20 MB/jaar** |

Git comprimeert JSON-tekst sterk (zlib en delta's); de `.git`-map groeit naar verwachting met een fractie hiervan. Dit zijn schattingen; de eerste maand meten we het echt (`git count-objects -vH` in de wekelijkse ops-check).

**Belangrijk bijeffect van change-only**: GitHub toont per PR maximaal 1 MB diff en 500 KB per bestand. Met "elke dag alles" zitten we bij 8 merken op die grens; met change-only blijft de dagelijkse PR klein en leesbaar.

### 2.3 GitHub-limieten (gecontroleerd 21 december 2026)
| Limiet | Waarde | Gevolg voor ons |
|---|---|---|
| Waarschuwing per bestand | 50 MiB | Nooit in de buurt |
| Blokkade per bestand | 100 MiB | Nooit in de buurt |
| Aanbevolen grootte per object | ≤ 1 MB | Daarom opsplitsen per maand (merkpagina's) en per jaar (specs, prijzen) |
| Repo-grootte | idealiter < 1 GB, sterk aanbevolen < 5 GB; op schijf (`.git`) max. 10 GB aanbevolen | Ruim binnen, ook na jaren |
| Bestanden per map | 3.000 | Runbestanden per maand in een eigen map (≤ 31) |
| Diff per PR | 1 MB, 500 KB per bestand, 300 bestanden | Change-only houdt de dagelijkse PR klein |

### 2.4 Opsplitsen, compacteren, archiveren
- **Opsplitsen**: per bron (merk) en per tijdvak. Merkpagina's per maand; specs, prijzen en reviews per jaar. Een bestand wordt alleen aangevuld zolang zijn tijdvak loopt; daarna is het bevroren.
- **Compacteren** is met change-only in de MVP niet nodig. Signalen om het opnieuw te bekijken: één bestand > 1 MB, `data/` > 100 MB in de werkmap, of `.git` > 500 MB.
- **Archiveren** (oude jaren uit de werkmap halen, bijv. als gzip in een GitHub Release) verkleint `.git` niet en is een uitzondering op append-only. Dat beslist de PO, op zijn vroegst na 1–2 jaar. Niet in de MVP.

## 3. Zoekkwaliteit zonder `pg_trgm`

### 3.1 Kandidaten (gemeten 21 december 2026)
Grootte: het geminificeerde ES-bestand van jsDelivr, gecomprimeerd met `gzip -9`. Cloudflare levert met Brotli, dat is meestal iets kleiner.

| Bibliotheek | Versie | Gzip | Tikfouten | Prefix ("peg") | Velden en boosts | Index vooraf maken | Opmerking |
|---|---|---|---|---|---|---|---|
| **MiniSearch** | 7.2.0 | **6,3 KB** | Ja: edit distance, als getal of functie per term | Ja | Ja (`boost`, `boostDocument`) | Ja (`toJSON` / `loadJSON`) | Geen afhankelijkheden. `tokenize(text, field)` per veld instelbaar |
| FlexSearch | 0.8.212 | light 4,5 KB; compact 10,7 KB; bundle 17,6 KB | Alleen in compact/bundle, via fonetische encoders en "tolerant" tokenizer | Ja | Document search alleen in compact/bundle | Export/import alleen in compact/bundle | Light mist juist tikfouten en meerdere velden. Meer instellingen om goed te krijgen |
| Fuse.js | 7.5.0 | basic 7,3 KB; full 9,2 KB | Ja (bit-parallel, op de hele string) | Impliciet | Ja (gewichten per key) | Ja (`createIndex` / `parseIndex`) | Geen termindex: scoort de hele string. Bij meerdere woorden en getallen minder voorspelbaar |
| uFuzzy | 1.0.19 | 4,0 KB | Beperkt (één fout per term) | Ja | Nee (één lijst met strings) | n.v.t. | Gemaakt voor korte lijsten namen. Ranking zelf bouwen |
| Eigen fuzzy match | – | ca. 1–2 KB | Damerau-Levenshtein per term | Zelf | Zelf | n.v.t. | Klein, maar ranking, tests en randgevallen zijn eigen onderhoud |

### 3.2 Hoe de lastige gevallen werken met MiniSearch

| Query | Verwacht | Hoe |
|---|---|---|
| `vomoro` | Vomero 18 | `fuzzy` 0,2 × 6 letters = 1 fout. Fuzzy alleen voor termen ≥ 4 tekens, zodat "41" niet "42" vindt |
| `Vomero18` en `Vomero 18` | Vomero 18 | Eigen tokenizer splitst op de grens letter–cijfer: beide worden `vomero`, `18` |
| `peg 42` | Pegasus 42 | Alias "Peg 42" in `shoe_aliases.csv` en `prefix: true` ("peg" → "pegasus") |
| `gelnimbus 27`, `gel nimbus` | Gel-Nimbus 27 | Extra veld `compact`: de modelnaam zonder spaties en streepjes ("gelnimbus") |
| `HM6803` | Vomero 18 heren | Veld `codes` met een eigen tokenizer die niet splitst; alleen stijlcodes, geen SKU per kleur |
| `endorphin spd` | Endorphin Speed 5 | `prefix` + alias "Speed" |
| `Glycérin` | Glycerin 22 | Normaliseren: kleine letters, accenten weg (NFD) |

**NL/EN**: merk- en modelnamen zijn taalneutraal; stemming is niet nodig (gelijk aan het eerdere `simple`-voorstel in data-model §6). Woorden als "heren"/"men" zijn geen zoekterm in de MVP.

Ranking (vertaling van de gewichten A/B/C uit data-model §6): `boost: { name: 3, brand: 2, aliases: 2, codes: 1, compact: 1 }`, `combineWith: 'AND'` met terugval op `OR` als er niets gevonden wordt, en `boostDocument` 0,5 voor gearchiveerde schoenen (vindbaar, maar lager).

```ts
const norm = (s: string) =>
  s.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase()
   .replace(/(\p{L})(\d)/gu, '$1 $2').replace(/(\d)(\p{L})/gu, '$1 $2');
const tokenize = (text: string, field?: string) =>
  field === 'codes' ? text.toLowerCase().split(/\s+/) : norm(text).split(/[^\p{L}\d+]+/u).filter(Boolean);
const fuzzy = (term: string) => (term.length >= 4 ? 0.2 : false);
```

QA krijgt een vaste lijst queries met de verwachte eerste treffer als test.

### 3.3 JS-kosten en index
| Onderdeel | Gzip | Wanneer geladen |
|---|---|---|
| Zoekbalk-island (input, luisteraar) | < 1 KB | Met de pagina |
| MiniSearch + zoeklogica | ca. 8–9 KB | Pas bij de eerste focus, toetsaanslag of tik op de zoekbalk (dynamische `import()`) |
| Zoekdata (JSON, geen JS) | **schatting** ca. 6 KB (150 versies) tot ca. 20 KB (600 versies) | Tegelijk met MiniSearch, bestand met hash in de naam, lang te cachen |

Daarmee blijft de JS per pagina ruim onder de streefwaarde van 50 KB (ADR-0006). De zoekdata telt mee in het totaal van 500 KB per pagina, maar pas na interactie.

**Hoe de index ontstaat**: een build-functie leest `data/` en schrijft een compacte lijst documenten (`id`, naam, merk, aliassen, stijlcodes, compactnaam, verkoopstatus). De browser bouwt daar de MiniSearch-index van (150–600 documenten: enkele milliseconden). Dat is kleiner dan een geserialiseerde index meesturen. De foto-URL zit niet in de zoekdata; de thumbnail volgt uit de slug. Een CI-budget bewaakt de grootte (voorstel: ≤ 30 KB gzip).

Zonder JS werkt een link naar een statische lijst van alle schoenen per merk.

**Aanbeveling**: MiniSearch. Terugval als het budget ooit knelt: uFuzzy of een eigen fuzzy match.

## 4. Gevolgen voor ADR-0005 en `docs/data-model.md`

### 4.1 Wat logisch gelijk blijft
- Alle entiteiten en velden, met hun betekenis (§3), behalve de technische velden hieronder.
- De regels: fabrikant leidend, de volgorde fabrikant → handmatig → reviewermeting (P3), de consensus over drie groepen (§5.2), de beschikbaarheid (§5.3), de verkoopstatus (§5.5), likeness v0 (§8), de gewichtsinterpolatie (§9) en de checks (§10).
- Het logische datacontract (§11): ShoeSummary, ShoeDetail, ComparisonRow, eigen schoen.

### 4.2 Wat uitging van Postgres, en wat het wordt

| Onderdeel (data-model) | Ging uit van | Wordt |
|---|---|---|
| Kop: "Waar Postgres staat …" | Postgres als richting | Bestanden in `data/` (ADR-0009) |
| §1, §5 views (`current_spec`, `subjective_consensus`, `availability_current`, `fit_length_consensus`, `sales_status`) | SQL-views | **Build-functies in TypeScript** in `shared/`, met unit-tests op fixtures. Dezelfde regels |
| `superseded_at` (`spec_value`, `msrp`) | Een UPDATE sluit de oude rij af | **Vervalt.** Geldend = de nieuwste regel per sleutel (versie, kenmerk, gender, bron). Verdwenen waarde = expliciete regel met `removed` |
| `raw_document`, `raw_document_id` | Tabel met HTML-opslag | **Niet in de repo.** `parser` en `extract_hash` per waarneming; HTML alleen als artifact bij een fout (§2.1) |
| `scrape_run` | Tabel | **Runbestand** `data/runs/{YYYY}/{MM}/{run_id}.json` |
| `availability_observation` + `brand_page_check` | Twee tabellen, elke run een rij | **Eén stroom** `observations/brand_pages/` (één fetch van de merkpagina levert beide, D19), change-only |
| `retailer`, `retailer_page` | Tabellen voor 10 aanbieders | In de MVP alleen `brand_pages.csv` (D19). `retailer` blijft logisch bestaan voor na de MVP |
| `status`, `proposed_at`, `decided_at` (scores, citaten, teksten, vergelijkingen) | Kolom die wordt bijgewerkt | **Afgeleid** uit `reviews/decisions.jsonl` (append-only); `proposed_at` uit de extractie |
| `review.queue_status` | Kolom | Afgeleid: gevonden (waarneming) → extractie bestaat → beslissing |
| `sales_status_override` | Kolom op `shoe_version` | `manual/sales_status_overrides.csv`, append-only, laatste regel wint |
| `search_vector`, §6 full-text + trigram, `search_shoes` | Postgres FTS, `pg_trgm`, databasefunctie | **Zoekdata uit de build + MiniSearch in de browser** (§3). Gewichten A/B/C → boosts |
| `likeness_config` | Tabel | `data/config/likeness-v0.json` |
| `likeness_result` (opgeslagen na elke run, ADR-0005 keuze 5b) | Tabel | **Voorstel: tijdens de build berekenen**, niet opslaan. Deterministisch en vooraf gerenderd blijft gelijk. Optioneel een snapshot als PR-samenvatting (zie open punten) |
| Numerieke id's | Database deelt uit | Stabiele slugs als id |
| RLS, publieke sleutel | Rijbeveiliging | **Vervalt.** Alles in `data/` is openbaar, net als de repo |
| §8.3 regel 6 "na elke datarun" | Job na de run | Bij elke build (na elke merge op `main`) |
| §10 "na elke run" | Job na de run | Op elke data-PR, als verplichte check (§5 hieronder) |
| §11 "getypte schemadefinitie volgt" | – | Zod-schema's in `shared/schema/`, voor de bestanden en de build-uitvoer |

**Let op, "≤ 48 uur" (A8.1)**: dit werd bij elke query berekend. Nu wordt het tijdens de build berekend. Valt de build een paar dagen uit (bijv. omdat checks falen), dan blijft een pagina "op voorraad" tonen. Voorstel: de datum "gecontroleerd op …" altijd tonen, en een paar regels JS die de status in de browser naar "onbekend" zetten als `checked_at` ouder is dan 48 uur. Dat is een frontend-keuze; zie open punten.

### 4.3 Concreet te wijzigen in `docs/data-model.md` (na akkoord PO)
1. Kop en §1: "views" → "build-functies"; Postgres-zin vervangen door een verwijzing naar ADR-0009.
2. §2 diagram: `raw_document` eruit; `brand_page_check` en `availability_observation` samenvoegen; `likeness_result` als afgeleide (niet opgeslagen); `decision` toevoegen.
3. §3.1: `search_vector` weg; id's als slug; `sales_status_override` naar handmatige invoer.
4. §3.2: `superseded_at` en `raw_document_id` weg; `parser`, `extract_hash`, `run_id`, `removed` erbij; `status` afgeleid uit beslissingen.
5. §3.3: `queue_status` afgeleid; beslissingenlog beschrijven.
6. §3.4: samengevoegde merkpagina-waarneming (change-only); `msrp.superseded_at` weg.
7. §3.5: `scrape_run` → runbestand (velden: per bron status, aantallen, foutenlijst, parserversie); `raw_document` vervalt; `likeness_result` niet opgeslagen.
8. §5: titel "Build-functies"; regel 1 van §5.1 wordt "de nieuwste regel per sleutel"; §5.3 en §5.5 gebruiken het runbestand voor "gecontroleerd" en "3 runs achter elkaar".
9. §6: helemaal herschrijven naar de zoekdata en MiniSearch (§3).
10. §8.3 regel 6 en §10: moment van berekenen en checken.
11. Nieuw: een paragraaf "Opslag in `data/`" met de mapstructuur, de append-only-regels en de serialisatie-afspraken (§1.5).

Ook ADR-0005 (keuzes 4b, 5b en 6b noemen views, opslag en zoeken in de database) en ADR-0006 (keuze 3, `search_shoes`, RLS, migraties, `pg_dump`, `db/migrations/`, Supabase-secrets) moeten worden aangepast. Dat gaat via ADR-0009.

## 5. Datakwaliteitschecks in de data-PR

Eén CI-job `data-checks` draait op elke PR die `data/` raakt, dus op de dagelijkse data-PR én op handmatige PR's. Hij is een verplichte check voor de merge.

| Check | Bron | Niveau |
|---|---|---|
| Elk bestand valideert tegen zijn Zod-schema (ook CSV, na parsen) | §10, nieuw | **Blokkerend** |
| **Append-only**: in `observations/`, `manual/`, `runs/` en `reviews/decisions.jsonl` is de oude inhoud een prefix van de nieuwe; geen gewijzigde, verwijderde of hernoemde bestanden; extracties worden niet gewijzigd | nieuw | **Blokkerend** |
| Geen id verwijderd uit `entities/` (niets wordt verwijderd) | §1 | **Blokkerend** |
| Referentiële integriteit: elke `version_id`, `source_id`, `attribute`, `page_id`, `item_id` bestaat | nieuw | **Blokkerend** |
| Elke waarde heeft een bron (`source_id` + `source_url`) | §10 | **Blokkerend** |
| Waarden binnen `plausible_min`–`plausible_max` (bijv. drop 0–15 mm) | §10 | **Blokkerend** |
| Gepubliceerde score: `goedgekeurd`, met citaat; `score_max − score_min ≤ 2`; `outsole_durability` alleen `ervaring`/`meting` | §10 | **Blokkerend** |
| Elke foam heeft een type (eventueel `onbekend`) | §10 | **Blokkerend** |
| Er is een geldig runbestand voor deze run | nieuw | **Blokkerend** |
| Geen dubbele waarneming (zelfde sleutel en waarde direct na elkaar) | idempotentie | **Blokkerend** |
| **Massawijziging**: > 30% van de pagina's van één merk slaat in één run om naar `weg` of "niet op voorraad", of > 30% van de specs van één merk wijzigt | nieuw (vangt structuurwijziging of blokkade) | **Blokkerend** |
| Bestand > 1 MB | GitHub-advies | Waarschuwing (> 5 MB blokkerend) |
| Drop ≠ hiel − voorvoet (> 1 mm) | §10 | Waarschuwing |
| Versie mist verplichte velden → wordt niet gepubliceerd | §10 | Waarschuwing (in de PR-samenvatting) |
| Bron `fout` of `geblokkeerd` in de run | ADR-0006 | Waarschuwing + Issue na 3 dagen (ADR-0006) |
| Schoenen die naar "niet meer verkrijgbaar" gaan, gewijzigde specs en adviesprijzen | nieuw | Informatie in de samenvatting van de job |
| Uitschieter / tegenspraak (§5.2) | V3 | Informatie |

Versheid (laatste geslaagde run ≤ 36 uur, ADR-0006) is geen PR-check: als er geen PR komt, draait die check niet. Die blijft een geplande workflow op `main` (DevOps).

**Een parser die een verwacht veld niet vindt**, faalt hard voor die bron (§10). Voorstel: de scraper schrijft dan **niets** voor die bron, alleen de fout in het runbestand. De data van de andere bronnen gaat wel door. Die bron blijft op de vorige data staan. Faalt een blokkerende check in CI, dan merget de hele PR niet en blijft de site op de vorige data. De melding regelt DevOps.

Change-only maakt herstel eenvoudig: als de PR van vandaag niet merget en morgen opnieuw vanaf `main` wordt gemaakt, vindt de scraper dezelfde wijzigingen opnieuw. Alleen het moment van eerste waarneming schuift een dag op.

Schets van de append-only-check:
```sh
base=$(git merge-base origin/main HEAD)
git diff --name-status "$base" HEAD -- data/observations data/manual data/runs data/reviews \
  | grep -vE '^A\s|^M\s' && fail "verwijderd of hernoemd"
for f in $(git diff --name-only --diff-filter=M "$base" HEAD -- <zelfde paden>); do
  git show "$base:$f" | cmp -s - <(head -c "$(git cat-file -s "$base:$f")" "$f") || fail "$f gewijzigd"
done
```

## 6. Neo4j AuraDB Free (richting na de MVP)

Gecontroleerd op **21 december 2026** op de officiële Neo4j-sites.

| Vraag | Bevinding | Bron |
|---|---|---|
| Limieten | **1 database, tot 200.000 nodes en 400.000 relaties.** Geheugen en CPU "beperkt", zonder getallen; opslag niet los genoemd | https://neo4j.com/pricing/ (FAQ); https://neo4j.com/cloud/platform/aura-graph-database/faq/ |
| Instances per account | **1 Free-instance per account** | https://neo4j.com/docs/aura/getting-started/create-instance/ |
| Pauzeren | Free wordt **automatisch gepauzeerd na 72 uur zonder activiteit**; handmatig pauzeren kan niet. Hervatten met de Play-knop; geen automatisch hervatten | https://neo4j.com/docs/aura/managing-instances/instance-actions/ |
| Verwijderen | **Na meer dan 30 dagen gepauzeerd: verwijderd, alle data weg.** De FAQ zegt het anders: "zonder activiteit gedurende 30 dagen verwijderd" | instance-actions (hierboven); FAQ (hierboven) |
| Wat telt als activiteit | **Niet gedefinieerd** in de documentatie. Een dagelijkse schrijfactie vanaf Actions voorkomt de pauze waarschijnlijk, maar dat is **niet te verifiëren** | – |
| Back-ups | Eén snapshot tegelijk te exporteren, geen rollende back-ups | FAQ (hierboven) |
| EU-regio in Free | **Niet te verifiëren.** De regiopagina noemt EU-regio's (o.a. Frankfurt, België, Nederland, Parijs), maar alleen voor betaalde tiers; Free wordt niet genoemd. Te controleren in de console bij het aanmaken | https://neo4j.com/docs/aura/managing-instances/regions/ |
| Lezen vanuit de browser | De **Query API** (HTTPS, `https://<id>.databases.neo4j.io/db/<db>/query/v2`) vraagt altijd inloggegevens (Basic of Bearer via SSO); anoniem alleen als authenticatie uit staat. "There is no rate limit for the Query API". CORS wordt niet beschreven | https://neo4j.com/docs/query-api/current/authentication-authorization/; https://neo4j.com/docs/query-api/current/query/; https://neo4j.com/docs/aura/connecting-applications/query-api/ |
| Alleen-lezen gebruiker | **Eigen rollen (custom roles) staan alleen bij Business Critical en Virtual Dedicated Cloud**, niet bij Free. Free kent alleen vaste, aan de console gekoppelde rollen. Een database-gebruiker met alleen leesrecht voor publiek gebruik is in Free dus niet aantoonbaar mogelijk | https://neo4j.com/docs/aura/user-management/ |
| Import | `LOAD CSV` leest HTTPS-URL's; `file:///` werkt niet op Aura. Of HTTPS-URL's op Aura werken (bijv. raw-bestanden van GitHub), staat er niet expliciet. `neo4j-admin database import` vraagt servertoegang en een lege database: niet voor Aura. Alternatieven: de import-tool in de Aura-console (CSV) of een Node-script met de driver vanuit Actions | https://neo4j.com/docs/cypher-manual/current/clauses/load-csv/; https://neo4j.com/docs/operations-manual/current/import/ |

**Conclusie.** Neo4j past later goed bij de relaties ("lijkt op" uit reviews, voorganger/opvolger, likeness, reviewer → schoen). Met ca. 600 versies en enkele duizenden relaties zitten we ver onder 200.000 nodes. Een statische site kan Aura Free niet veilig rechtstreeks bevragen: elke aanroep vraagt inloggegevens, Free heeft geen alleen-lezen rol, en de Query API kent geen rate limit. **De statische site blijft dus de primaire leesroute.** Neo4j wordt een kopie voor analyse en kalibratie (A6.3), gevuld vanuit `data/` door een job met een secret in GitHub. Gaat een pagina ooit uit Neo4j lezen, dan tijdens de build (server-side, secret in Cloudflare of Actions), niet in de browser. EU-regio en de precieze inactiviteitsregel moet de PO in de console bevestigen.

## Open punten voor de PM (en de PO)
1. **Bij een kapotte parser**: alleen die bron overslaan (voorstel) of de hele data-PR tegenhouden? De PO vroeg "de site blijft op de vorige data"; beide voldoen daaraan, op een ander niveau.
2. **`likeness_result` tijdens de build berekenen** in plaats van opslaan. Dat wijzigt ADR-0005 keuze 5b. Optioneel: de wijzigingen in de top 3 als samenvatting in de data-PR.
3. **"≤ 48 uur" bij uitgevallen builds**: datum tonen en een kleine controle in de browser (frontend en UX).
4. **EU (constitution III)**: de data staat op GitHub (VS). Het is openbare productdata, maar `sources.csv` en de citaten bevatten ook **namen van reviewers** (een deel zijn personen die publiek publiceren). Dat is een kleine hoeveelheid openbare gegevens; de PO moet dit expliciet meenemen in zijn bevestiging.
5. **Ruwe HTML** alleen als artifact bij een parserfout, 7 dagen, openbaar downloadbaar voor GitHub-gebruikers. Akkoord?
6. **Nieuwe versies** voegt een mens toe via een PR; de scraper meldt ze alleen. Akkoord?
7. **Archiveren** van oude jaren is een uitzondering op append-only; pas na de MVP en alleen met akkoord van de PO.
8. **Neo4j**: EU-regio voor Free en wat als activiteit telt zijn niet te verifiëren in de documentatie; controleren in de console.

## Bronnen
Alle gecontroleerd op 21 december 2026.
- GitHub, grote bestanden (50 MiB waarschuwing, 100 MiB blokkade, repo < 1 GB ideaal, < 5 GB sterk aanbevolen): https://docs.github.com/en/repositories/working-with-files/managing-large-files/about-large-files-on-github
- GitHub, repo-limieten (10 GB op schijf, 1 MB per object aanbevolen, 3.000 items per map, diff 1 MB per PR en 500 KB per bestand): https://docs.github.com/en/repositories/creating-and-managing-repositories/repository-limits
- MiniSearch (fuzzy, prefix, boost, autoSuggest, geen afhankelijkheden): https://lucaong.github.io/minisearch/ en https://github.com/lucaong/minisearch. `loadJSON`, `toJSON`, `combineWith` en `fuzzy` als functie zijn gecontroleerd in de broncode van 7.2.0 (`dist/es/index.js`), omdat de pagina's ze niet noemen
- FlexSearch (builds light/compact/bundle en wat light mist): https://github.com/nextapps-de/flexsearch
- Fuse.js (gewichten per key; eigen opgave ca. 8,6 KB full / 6,8 KB basic gzip): https://www.fusejs.io/
- Versies via https://registry.npmjs.org/ en bestanden via https://cdn.jsdelivr.net/npm/ (MiniSearch 7.2.0, FlexSearch 0.8.212, Fuse.js 7.5.0, uFuzzy 1.0.19); groottes zelf gemeten met `gzip -9`. Bundlephobia was niet bereikbaar (Cloudflare-challenge)
- Neo4j: zie de tabel in §6
