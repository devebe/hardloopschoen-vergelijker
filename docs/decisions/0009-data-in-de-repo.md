# ADR-0009: Geen database in de MVP; data in de repo, dagelijkse data-PR en domein

- **Status:** voorgesteld (ter goedkeuring door de product owner)
- **Datum:** 2026-12-21
- **Betrokken:** product owner (besluiten D37–D40), PM (opsteller), backend, DevOps, frontend, QA
- **Vervangt deels:** ADR-0006 (keuze 3 database, de deploy-hook, RLS en de Supabase-secrets, de back-ups, "geen eigen domein")
- **Past aan:** ADR-0005 (keuze 5b likeness opslaan, keuze 6b zoeken in de database, de views)
- **Onderzoek:** [`docs/spikes/2026-12-data-in-repo.md`](../spikes/2026-12-data-in-repo.md) (backend) en [`docs/spikes/2026-12-data-pr-flow.md`](../spikes/2026-12-data-pr-flow.md) (DevOps), beide gecontroleerd op 21 december 2026

## Context
De product owner heeft drie dingen besloten. Die wegen we hier niet opnieuw af:

1. **Geen database in de MVP (D38).** De dagelijkse scraper schrijft genormaliseerde data als bestanden naar `data/` in de repo. Waarnemingen worden alleen aangevuld, nooit overschreven. Astro bouwt daaruit de pagina's, de likeness en een zoekindex. De zoekbalk zoekt in de browser in die index. De Supabase-accounts waren nog niet aangemaakt, dus er valt niets terug te draaien.
2. **Domein `comparun.devebe.nl` (D37)**, als custom domain op Cloudflare Pages. Het Pages-project komt in het bestaande Cloudflare-account van de PO, waar de DNS van devebe.nl al staat.
3. **Alles via een PR (D39)**, ook de dagelijkse data. Er komt geen bypass op de ruleset `main-protection`.

Daarnaast is **Neo4j** een richting voor na de MVP (D40). Het formaat in `data/` moet zich daarom later makkelijk laten importeren.

Deze ADR legt de uitvoering vast: het formaat van de data, de dagelijkse data-PR, wat er gebeurt als een check faalt, het zoeken, de builds en het domein. Ook staat erin wat er in ADR-0005 en ADR-0006 verandert.

## Opties
Per onderdeel de echte alternatieven. Vetgedrukt is het voorstel.

### 1. Bestandsformaat in `data/`
| | Optie | Voordelen | Nadelen |
|---|---|---|---|
| a | Alles JSON | Typen en geneste data zijn eenvoudig | Diffs van grote bestanden zijn slecht leesbaar. Niet rechtstreeks te laden in Neo4j |
| b | Alles CSV | Leesbare diffs. Neo4j laadt het direct met `LOAD CSV` | Waarnemingen met wisselende velden (bijv. de ruwe schema.org-waarde) passen er slecht in |
| c | **Een mix: CSV voor entiteiten en relaties, JSON Lines (één JSON-object per regel) voor waarnemingen** | Entiteiten en relaties zijn na de MVP direct te laden als nodes en relaties in Neo4j. Waarnemingen zijn per regel append-only, met leesbare diffs. Alles is te valideren met één schema (Zod) dat ook de TypeScript-typen levert | Twee formaten, dus twee lezers (wel klein) |

### 2. Welke token maakt de dagelijkse data-PR?
Een PR die met de standaard `GITHUB_TOKEN` is gemaakt, start de checks pas nadat iemand ze **elke dag handmatig goedkeurt**. Dat is geen automatische flow.

| | Optie | Veiligheid | Eenvoud voor de PO |
|---|---|---|---|
| a | **Een eigen GitHub App**, alleen op deze repo. Rechten: Contents en Pull requests (write), niets anders | Het token verloopt na 1 uur en komt per run uit `actions/create-github-app-token`. De App kan geen workflows wijzigen en geen groene check zetten. Er staat een eigen naam in de geschiedenis | Eenmalig ca. 15 minuten: App aanmaken, installeren en de sleutel als secret zetten |
| b | Fine-grained persoonlijk token (PAT) van de PO | Hoort bij de PO. Verloopt maximaal na een jaar en moet dan vernieuwd worden. Lekt hij, dan werkt hij namens de PO | Vijf minuten, maar elk jaar opnieuw |
| c | Trucs met `workflow_run` of zelf statussen zetten | Omslachtig. Een zelfgezette status is makkelijk te vervalsen | Geen werk voor de PO, wel kwetsbaar |

### 3. Hoe voorkomen we dat de PR-lijst volloopt?
| | Optie | Gevolg |
|---|---|---|
| a | **Eén vaste branch `data/daily` met hooguit één open PR**, die elke dag wordt bijgewerkt | Merget een PR niet (bijv. omdat een check faalt), dan stapelen de waarnemingen op dezelfde branch. Er gaat niets verloren en er staat altijd maar één data-PR open |
| b | Elke dag een nieuwe PR, de oude sluiten | Waarnemingen van een gesloten PR gaan verloren, of moeten worden overgezet. Rommelige lijst |

### 4. Wat als een datakwaliteitscheck faalt?
| | Optie | Gevolg |
|---|---|---|
| a | De hele data-PR tegenhouden | De site blijft op de vorige data. Eén kapotte parser houdt dan ook de goede data van de andere merken tegen |
| b | **De run slaat een kapotte bron over** (die schrijft niets en staat als `fout` in het runbestand). **Faalt daarna nog een blokkerende check, dan wordt de PR niet gemerged** | Goede data komt wel door. De site blijft op de vorige data voor wat niet klopt. Er komt een melding |

### 5. Zoeken zonder database
| | Optie | JS (gzip) | Tikfouten ("vomoro") | "Vomero18" en "peg 42" |
|---|---|---|---|---|
| a | **MiniSearch 7.2** | ca. 6 KB bibliotheek, plus 6–20 KB zoekdata | Ja, fuzzy per woord vanaf 4 tekens | Ja, met een tokenizer die letters en cijfers splitst, plus aliassen en zoeken op een begin van een woord |
| b | Fuse.js | ca. 7–9 KB | Ja, maar trager per toetsaanslag en minder goede ranking op veel velden | Alleen met eigen voorbewerking |
| c | FlexSearch | Light-versie klein | De light-versie heeft geen fuzzy | Ja |

NL en EN hebben geen woordstammen nodig: we zoeken op merk- en modelnamen, aliassen en productcodes. De index wordt tijdens de build gemaakt en pas geladen bij de eerste focus op de zoekbalk. De pagina zelf blijft dus licht.

### 6. Builds en previews op Cloudflare Pages
| | Optie | Builds per maand (schatting) | Opmerking |
|---|---|---|---|
| a | Pages bouwt alles: elke push, elke PR | 320–350 | Previews van data-PR's en docs-PR's heeft niemand nodig |
| b | **Pages via Git-integratie, met twee besparingen**: geen previews voor `data/*`, en geen builds voor wijzigingen die alleen `docs/`, `specs/`, `.claude/` of `.specify/` raken | ca. 230; in een drukke maand ca. 450 | CI in GitHub Actions bouwt en test de data-PR zelf (gratis en onbeperkt bij een openbare repo) |
| c | Zelf bouwen in Actions en uploaden met Wrangler (Direct Upload) | Niet geverifieerd of dit meetelt | Vraagt een account-brede Cloudflare-token als secret. Een Direct Upload-project kan niet meer terug naar Git-integratie |

### 7. Graph database (na de MVP)
| | Optie | Gevolg |
|---|---|---|
| a | **Neo4j AuraDB Free later als kopie voor analyse en kalibratie**, gevuld vanuit `data/` door een job met een secret. De statische site blijft de leesroute | Veilig: de browser heeft geen inloggegevens nodig |
| b | De statische site leest of zoekt rechtstreeks in Neo4j vanuit de browser | **Niet veilig.** De Query API vraagt altijd inloggegevens. Free kent geen eigen alleen-lezen rol, en de Query API heeft geen rate limit. De inloggegevens zouden dan openbaar in de browser staan |

## Beslissing
**Voorgesteld (ter goedkeuring door de PO):** 1c, 2a, 3a, 4b, 5a, 6b en 7a. Concreet:

### Data in `data/`
- **Entiteiten** als CSV in `data/entities/` (merken, modellen, versies, aliassen, productcodes, foams, bronnen, merkpagina's per versie × land × gender, maattabellen, enz.). Rijen mogen wijzigen; een id verdwijnt nooit. Id's zijn stabiele slugs, bijv. `nike-vomero-18`.
- **Relaties** als CSV in `data/relations/`, altijd met de kolommen `from_id,to_id` plus eigenschappen, bijv. `version_predecessor.csv`. Een ouder (versie → model → merk) staat als kolom in het entiteitbestand. Een klein exportscript maakt later de headers voor Neo4j.
- **Waarnemingen** als JSON Lines in `data/observations/`, append-only, alleen geschreven door de scraper. Opgesplitst per merk en per jaar (specs, adviesprijzen), en per maand voor de dagelijkse merkpagina-checks (beschikbaarheid en verkoopstatus).
- **Alleen veranderingen.** Een nieuwe regel komt er alleen bij een gewijzigde waarde. Dat iets "gecontroleerd" is, volgt uit het runbestand van die dag. Geschatte groei: 5–7 MB per jaar bij 3 merken, 15–20 MB bij 8 merken. Ruim binnen de limieten van GitHub (aanbevolen 1 MB per bestand, repo onder 1 GB).
- **Handmatige invoer** (A3.4, D3) als append-only CSV in `data/manual/`, via een gewone PR.
- **Goedkeuring van reviewer-scores en teksten** (ADR-0001) in een append-only `data/reviews/decisions.jsonl`. De laatste beslissing per item geldt.
- **Eén runbestand per run** in `data/runs/` vervangt de tabel `scrape_run`. Daarin staat per bron of het gelukt is.
- **Geen ruwe HTML in de repo.** Per waarneming bewaren we wel de parser en een hash van wat er is uitgelezen. Bij een parserfout gaat de ruwe pagina 7 dagen als artifact mee met de run, om te debuggen. Het gaat om openbare productpagina's.
- **Nieuwe schoenversies** voegt een mens toe via een PR. De scraper meldt alleen dat er een nieuwe is.
- **Oude jaren archiveren** of compacteren is een uitzondering op append-only. Dat is niet nodig in de MVP en gebeurt alleen na akkoord van de PO.
- Het schema staat in `shared/schema/` (Zod) en levert de TypeScript-typen en de validatie in CI.

### Dagelijkse data-PR
- De geplande workflow werkt **één vaste branch `data/daily`** bij en opent hooguit **één PR** met label `data:daily`. Elke run zet de branch eerst bij op `main` en voegt dan de nieuwe waarnemingen toe.
- De PR wordt gemaakt met een token van een **eigen GitHub App**. De workflow zet **auto-merge (squash)** aan. De PR merget vanzelf zodra alle verplichte checks slagen. Er is geen review verplicht (de ruleset vraagt 0 goedkeuringen) en er komt geen bypass.
- Omdat de checks de enige poort zijn, nemen we deze **veiligheidsmaatregelen**:
  1. Een verplichte check `data-pr-scope` faalt als een PR van de App iets wijzigt buiten de data-paden van de scraper. De regels staan in de workflow zelf; die kan de App niet wijzigen.
  2. De sleutel van de App staat als secret in een environment `data-bot` dat alleen workflows op `main` mogen gebruiken.
  3. Scrapen en pushen zijn aparte jobs. De scraper zelf (en elk npm-pakket) ziet het token van de App nooit.
  4. Verplichte checks tellen alleen als ze van GitHub Actions komen. De App mag zelf geen checks of statussen zetten.
  5. Een **noodknop**: de repository-variabele `DATA_PR_ENABLED`. Staat die niet op `true`, dan maakt de workflow geen PR.
  6. Zolang er geen verplichte checks op `main` staan, zet de workflow geen auto-merge aan. Anders zou de PR direct mergen.
- `concurrency` op de workflow: nooit twee runs tegelijk.
- **Uitzondering op "de product owner merget"** (constitution VIII, TEAM.md): alleen de dagelijkse data-PR van de App merget vanzelf, en alleen als alle checks slagen. Alle andere PR's merget de PO.

### Als een check faalt
- **Een kapotte bron** wordt overgeslagen. Die staat als `fout` in het runbestand, en de oude waarnemingen blijven gelden.
- **Een blokkerende check faalt**, bijvoorbeeld het schema, append-only (oude regels gewijzigd of verwijderd), verwijzingen die niet kloppen, waarden buiten het bereik, of meer dan 30% wijzigingen bij één merk. Dan wordt er niet gemerged en blijft de PR open. De volgende dag komt er een nieuwe run bij op dezelfde branch.
- **De site blijft op de vorige data**, want productie bouwt alleen vanaf `main`. Gaat er toch iets mis, dan kan de PO in Cloudflare met één klik terug naar de vorige deploy.
- **Meldingen.** Runs die de App start, sturen de PO geen e-mail. Daarom:
  1. De geplande workflow wacht op de checks en faalt zelf als die falen. Daarvan krijgt de PO wel de standaard e-mail van GitHub.
  2. Na 3 dagen achter elkaar zonder merge opent de workflow een Issue voor de PM.
  3. Een versheidscheck faalt als de laatste geslaagde data-merge ouder is dan 36 uur. Dat is ook het vangnet als `schedule` stilvalt.
- Waarschuwingen (geen blokkade): bijv. een afwijkende drop, ontbrekende verplichte velden of een bron in `fout`. Die staan in de beschrijving van de PR.
- **"Zeker te koop ≤ 48 uur"** (A8.1) wordt nu tijdens de build berekend. Vallen builds een paar dagen uit, dan zou de pagina nog "op voorraad" kunnen tonen. Daarom tonen we de controledatum, en een kleine controle in de browser vervangt een verouderd "op voorraad" door "onbekend" (taak voor UX en frontend).

### Zoeken
- **MiniSearch** in de browser. De zoekdata (namen, aliassen, productcodes, merk) wordt tijdens de build gemaakt. Bibliotheek en data worden pas geladen bij de eerste focus op de zoekbalk. Verwachte kosten: ca. 9 KB JS plus 6–20 KB data, ruim binnen het budget van 100 KB.
- Zonder JavaScript of bij een fout blijft de pagina "Alle schoenen" het vangnet (D30).
- De eis "zoekresultaat ≤ 500 ms" (ADR-0006) wordt getest tegen de lokale build in CI in plaats van tegen de preview.

### Builds, previews en domein
- **Cloudflare Pages met Git-integratie.** Productie bouwt vanzelf na elke merge op `main`. De **deploy-hook vervalt**.
- Geen previews voor de branch `data/*`. Geen builds voor wijzigingen die alleen `docs/`, `specs/`, `.claude/` of `.specify/` raken. Verwacht verbruik: ca. 230 builds per maand; in een drukke maand ca. 450, onder de 500. `docs/ops.md` houdt het verbruik bij.
- **Custom domain `comparun.devebe.nl`.** Omdat de zone in hetzelfde Cloudflare-account staat, maakt Cloudflare zelf de CNAME `comparun` → `<project>.pages.dev` aan, met een automatisch HTTPS-certificaat. Kosten: €0. Previews blijven op `*.pages.dev` en krijgen standaard `noindex`. Ook het adres `<project>.pages.dev` van de productieversie krijgt `noindex` via `_headers`, zodat zoekmachines alleen het eigen domein tonen.

### Neo4j (richting na de MVP, geen MVP-onderdeel)
- Bevindingen op 21 december 2026:
  - AuraDB Free: 1 instance per account, tot 200.000 nodes en 400.000 relaties. Wij verwachten later ca. 600 versies en enkele duizenden relaties.
  - Na 72 uur zonder activiteit wordt de instance gepauzeerd. Na meer dan 30 dagen pauze wordt hij verwijderd. De FAQ zegt "30 dagen zonder activiteit", dus dat is tegenstrijdig.
  - Wat als activiteit telt, staat niet in de documentatie. Of een dagelijkse schrijfactie de pauze voorkomt, is dus niet zeker.
  - Een EU-regio noemt de documentatie alleen voor betaalde tiers; voor Free is dat niet te verifiëren.
- Daarom: Neo4j wordt een **kopie** voor analyse en kalibratie van de likeness (A6.3), gevuld vanuit `data/`. **De statische site leest nooit rechtstreeks vanuit de browser uit Neo4j.** Gaat een pagina later toch uit Neo4j lezen, dan tijdens de build met een secret, niet in de browser.
- Omdat `data/` de bron van waarheid blijft, kan een verwijderde instance altijd opnieuw gevuld worden.
- Een besluit om Neo4j te gebruiken volgt na de MVP, in een eigen ADR. De PO controleert dan in de console de regio en de regels voor pauzeren.

## Gevolgen

### Wijzigingen in andere ADR's (na akkoord)
| Waar | Wat verandert |
|---|---|
| ADR-0006, keuze 3 (database) | **Vervalt.** Geen Supabase, geen RLS, geen `search_shoes`, geen migraties, geen `pg_dump`, geen pauzerisico, geen Supabase-secrets |
| ADR-0006, keuze 2 (hosting) | Geen deploy-hook. Custom domain `comparun.devebe.nl` (D37). Correctie: Free heeft **1** gelijktijdige build per account, niet 5 |
| ADR-0006, prestatie-eisen | De zoektest (≤ 500 ms) draait tegen de lokale build in CI |
| ADR-0006, mapstructuur | `db/migrations/` vervalt; `data/` en `shared/schema/` komen erbij |
| ADR-0005, keuze 5b | De likeness wordt **tijdens de build berekend**, niet opgeslagen. Hij blijft deterministisch met de geversioneerde config in `data/config/`. Optioneel staan de wijzigingen in de top 3 als samenvatting in de data-PR |
| ADR-0005, keuze 6b | Zoeken in de browser met een statische index (zie hierboven). Logisch gelijk: dezelfde velden en gewichten (data-model §6) |
| ADR-0005, views | De views (data-model §5) worden **build-functies in TypeScript, met tests**. De regels blijven precies gelijk |
| ADR-0002 | De tekst over "ruwe pagina's in de database" vervalt |

Het datamodel blijft **logisch hetzelfde**: dezelfde entiteiten, regels en prioriteiten. Wat verandert, is de opslag.

### Per rol
- **Backend**: werkt `docs/data-model.md` bij. In de spike staan 11 concrete wijzigingen (§4.3), onder andere: `superseded_at` en `search_vector` vervallen, `scrape_run` wordt een runbestand, `raw_document` vervalt, en de status volgt uit de beslissingenlog. Backend bouwt ook het schema (Zod), de schrijfregels van de scraper, de build-functies en de datakwaliteitschecks.
- **DevOps**: CI, de workflow voor de dagelijkse data-PR met de veiligheidsmaatregelen, het environment `data-bot`, de verplichte checks in de ruleset (inclusief `data-quality` en `data-pr-scope`), het label `data:daily` en de instellingen van Pages. Werkt `docs/ops.md` bij: §4.3 (database) vervalt, plus secrets, limieten en de noodknop.
- **Frontend**: leest tijdens de build uit `data/`, niet uit een database. Bouwt de zoekbalk met MiniSearch, met lazy laden. Bouwt de controle in de browser voor "≤ 48 uur".
- **UX**: toont de controledatum bij de beschikbaarheid, en de status "onbekend" als die verouderd is.
- **QA**: de datakwaliteitschecks worden verplichte checks op de data-PR. Daarnaast de versheidscheck en de zoektests (tikfouten, aliassen, codes) tegen de lokale build.
- **PM**: constitution 1.2.0 (principes III en VIII), TEAM.md ("zoeken via de database" en de uitzondering op mergen), en ADR-0005 en ADR-0006 krijgen een verwijzing naar deze ADR.

### Constitution, principe III (EU): ter bevestiging door de PO
De data staat op GitHub, dus buiten de EU. Voorstel voor de nieuwe tekst:

> Serverfuncties en databases met persoonsgegevens draaien in de EU. De MVP heeft geen database en geen serverfuncties. De data in de repo (op GitHub, buiten de EU) is openbare informatie: productdata, en van reviewers alleen hun naam of kanaal, links en korte citaten uit hun openbare reviews. Er staan geen gegevens van bezoekers in. De scraper mag op GitHub-runners buiten de EU draaien.

Let op: naast productdata staan er ook **namen van reviewers** in de repo, en citaten uit hun reviews. Een deel van die reviewers zijn personen die publiek publiceren. Het gaat om een kleine hoeveelheid openbare gegevens, die we ook op de site tonen. Ze vallen onder de opt-out die al geregeld is (A4.8, D30).

### Wat we uitsluiten
- Een database in de MVP.
- Lezen uit Neo4j (of een andere database) vanuit de browser.
- Een bypass op `main-protection`.
- Ruwe HTML in de repo.
- Direct Upload met Wrangler. Dat kan alleen als terugval, als de builds opraken, en na akkoord van de PO.

### Risico's
| Risico | Kans | Maatregel |
|---|---|---|
| **Gedeelde limiet van 500 builds** in het account van de PO (ook voor andere projecten) en 1 buildplek | Middel | De besparingen uit 6b. Het verbruik staat in `docs/ops.md`. Bij krapte eerst minder pushes per PR. Niet geverifieerd of de 500 per account geldt: we gaan daar wel van uit |
| **Een App-sleutel lekt**, waarna iemand een PR laat mergen | Laag | De maatregelen 1–6 hierboven. Een lek kan alleen data-paden raken. De sleutel intrekken kan direct |
| **Data-PR blijft hangen** (strenge checks, of `main` is intussen verder) | Middel | De volgende run zet de branch bij. Na 3 dagen een Issue. Versheidscheck van 36 uur |
| **Verkeerde data merget** omdat de checks iets missen | Laag–middel | De check op meer dan 30% wijzigingen per merk. Terugdraaien kan via een PR; terug naar de vorige deploy kan met één klik |
| **Groei van de repo** | Laag | Alleen veranderingen, geen HTML, opgesplitst per merk en per maand of jaar. Na de MVP eventueel archiveren (met akkoord) |
| **Niet geverifieerd**: of Pages bouwt na een merge door een App, en of pushes buiten `main` meetellen voor de 60-dagenregel van `schedule` | Laag | DevOps test dit bij het inrichten. Dagelijkse merges op `main` tellen in elk geval als activiteit |

### Wat de PO zelf doet (na akkoord, ca. 45 minuten; DevOps begeleidt per stap)
1. **Cloudflare Pages koppelen** aan deze repo, in het bestaande account. Geef de Cloudflare-app op GitHub alleen toegang tot deze repo. Productiebranch: `main`.
2. **Instellingen van Pages**: previews voor alle branches behalve `data/*`, en paden uitsluiten zodat `docs/`, `specs/`, `.claude/` en `.specify/` geen build starten.
3. **Custom domain** `comparun.devebe.nl` toevoegen (Pages → Custom domains). Cloudflare maakt de CNAME zelf aan.
4. **GitHub App aanmaken** (GitHub → Settings → Developer settings → GitHub Apps), met de rechten Contents en Pull requests (write), en een private key maken.
5. De App **installeren op alleen deze repo**.
6. **Environment `data-bot`** maken (repo → Settings → Environments), beperkt tot `main`, met de secret (private key) en de variabele (Client ID van de App).
7. **Verplichte checks** toevoegen aan de ruleset `main-protection`, zodra CI bestaat. DevOps geeft de namen.
8. **"Allow auto-merge"** aanzetten (Settings → General → Pull Requests). Pas na stap 7.
9. De variabele **`DATA_PR_ENABLED` = `true`** zetten zodra de scraper klaar is.
10. **Meldingen**: de repo volgen (Watch), zodat Issues en mislukte runs per e-mail binnenkomen.

Een Supabase-account is niet meer nodig.

### Bronnen
Alle bronnen zijn gecontroleerd op 21 december 2026 en staan per feit in de twee spikes:
- [`docs/spikes/2026-12-data-in-repo.md`](../spikes/2026-12-data-in-repo.md): formaat, groei, limieten van GitHub, zoekbibliotheken, Neo4j.
- [`docs/spikes/2026-12-data-pr-flow.md`](../spikes/2026-12-data-pr-flow.md): `GITHUB_TOKEN`, GitHub App, auto-merge, rulesets, environments, limieten en custom domains van Cloudflare Pages.
