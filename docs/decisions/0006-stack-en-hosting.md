# ADR-0006: Stack, hosting en prestatie-eisen

- **Status:** geaccepteerd (akkoord product owner, 1 december 2026)
- **Datum:** 2026-12-01
- **Betrokken:** DevOps (opsteller), frontend, backend, QA, PM, product owner

## Context
De brief laat de stack aan het team, binnen prestatie-eisen die nog vast moeten liggen. Deze ADR kiest de stack en legt de prestatie-eisen vast. Hij beslist over vijf dingen:

1. Rendering en framework van de website.
2. Hosting en preview-deploys.
3. Database.
4. Waar en wanneer de scraper draait.
5. Prestatie-eisen, en hoe CI ze bewaakt.

De eisen:
- **€0** voor de MVP: alleen gratis tiers (constitution II).
- **EU-regio** voor de database en de serverfuncties. Een wereldwijd CDN voor statische bestanden mag (constitution III).
- **Mobile-first, licht, vooraf of server-side gerenderd** (constitution IV). Voorstel uit de brief: Core Web Vitals groen op mobiel, LCP < 2,5 s, < ~100 KB JS per pagina, Lighthouse ≥ 90.
- **EN en NL** onder `/en/` en `/nl/` (constitution V).
- **Datamodel** (ADR-0005): Postgres met full-text (`simple`) en `pg_trgm`, views, append-only waarnemingen. De likeness wordt na elke run opgeslagen, zodat pagina's vooraf gerenderd kunnen worden. Zoeken gebeurt in de database (afspraak PO).
- **Winkels per locatie** (NL, BE, DE) en een **eigen schoen** die alleen in de browser wordt onthouden (A7.1, A10).
- **Een dagelijkse scraper** zonder LLM-tokens. Hij bezoekt de 3 startmerken en 10 aanbieders (A1, D16).
- **Een preview-URL per PR**: de PO bekijkt UI-PR's zelf.

Om te weten of de scraper op GitHub Actions kan draaien, is een spike gedaan: [`docs/spikes/2026-12-actions-ip.md`](../spikes/2026-12-actions-ip.md). Uitkomst: **alle 13 bronnen gaven vanaf Actions HTTP 200, zonder blokkade, met dezelfde gestructureerde data als vanaf het thuis-IP.**

Alle limieten hieronder zijn gecontroleerd op **1 december 2026** (bronnen onderaan).

## Opties

### 1. Rendering en framework

| | Optie | Voordelen | Nadelen |
|---|---|---|---|
| a | **Astro, statisch gebouwd (SSG), met "islands"** | Standaard 0 KB JS; alleen interactieve delen (zoekbalk, landkeuze, eigen schoen) laden JS. Ingebouwde routing per taal (`/en/`, `/nl/`). Beeldoptimalisatie tijdens de build. Geen server nodig | Elke datawijziging vraagt een nieuwe build (bij ~50–150 schoenen × 2 talen: enkele minuten). Minder bekend dan React |
| b | Next.js als statische export | Groot ecosysteem, veel kennis | De React-runtime kost op elke pagina al ~85–100 KB JS (gecomprimeerd). Daarmee zit je bij de start al aan het budget |
| c | SvelteKit, vooraf gerenderd | Kleine runtime (~20–30 KB), prettig om mee te bouwen | Hydrateert standaard de hele pagina; per pagina uitzetten is handwerk. Minder ingebouwd voor i18n |
| d | Eleventy met losse JavaScript | Minimaal en snel | Geen componentmodel of getypte data; meer handwerk voor de tabellen en de vergelijking |

Hoe de overige eisen in optie a passen, **zonder serverfuncties**:
- **Zoeken**: de zoekbalk (island) roept in de browser één databasefunctie aan via de HTTP-API van de database (keuze 3), in de EU. Geen eigen server.
- **Locatie**: in de browser, uit de tijdzone (`Europe/Amsterdam` → NL, `Europe/Brussels` → BE, `Europe/Berlin` → DE) en de browsertaal. Daarna de vraag "We zien dat je in NL bent, wil je overschakelen?". Er wordt geen IP-adres verwerkt; dat is ook beter voor de AVG.
- **Taal**: `/` is een statische pagina die met een paar regels JS doorstuurt naar `/nl/` of `/en/`, met links als terugval.
- **Eigen schoen**: opgeslagen in `localStorage`. De gegevens van die schoen komen uit een JSON-bestand dat tijdens de build per schoen wordt gemaakt. Geen database-aanroep nodig.

### 2. Hosting en preview-deploys

| | Optie | Gratis tier (1-12-2026) | Preview per PR | EU | Bij overschrijden |
|---|---|---|---|---|---|
| a | **Cloudflare Pages** | 500 builds/maand, 20.000 bestanden per site, 5 gelijktijdige builds; voor statische bestanden noemt de limietenpagina geen verzoeklimiet | Ja, automatisch per PR (unieke URL, blijft bijgewerkt) | Statisch via wereldwijd CDN (mag). We gebruiken geen serverfuncties | Na 500 builds: geen nieuwe builds tot de volgende maand. Er wordt niets in rekening gebracht (geen betaalmethode) |
| b | Vercel Hobby | 100 deploys/dag, 100 GB dataverkeer, 1 M functie-aanroepen; functies in 1 regio (instelbaar, bijv. Frankfurt) | Ja | Functies in de EU instelbaar | Gebruik wordt beperkt tot de reset. Hobby is bedoeld voor persoonlijk, niet-commercieel gebruik (niet nagelezen in de voorwaarden); bij opschalen is Pro nodig (betaald) |
| c | Netlify Free | 300 credits/maand; een productie-deploy kost 15 credits | Ja | Functieregio kiezen alleen op betaalde plannen (standaard VS) | **Valt af**: 30 dagelijkse deploys = 450 credits, meer dan 300 |
| d | GitHub Pages | Gratis voor openbare repo's | **Nee** (geen preview per PR) | CDN | **Valt af**: geen preview-URL voor de PO |

### 3. Database

| | Optie | Gratis tier (1-12-2026) | EU | Pauzeren | Lock-in |
|---|---|---|---|---|---|
| a | **Supabase Free** | 500 MB database, 5 GB egress, 2 actieve projecten, geen automatische back-ups | **Frankfurt (`eu-central-1`)** als specifieke regio. Let op: de algemene regio "Europe" kan in Londen of Zürich landen (niet in de EU) | **Na 1 week zonder activiteit.** Handmatig weer aanzetten in het dashboard | Laag: standaard Postgres, `pg_trgm` beschikbaar. De HTTP-API (PostgREST) is open source |
| b | Neon Free | 1 GB opslag en 100 rekenuren (CU-uur) per maand per project | Frankfurt (`aws-eu-central-1`) | Schaalt na een paar minuten naar nul; start weer in een paar honderd ms. Geen weekpauze | Laag: standaard Postgres. Maar geen HTTP-API voor de browser out of the box: zoeken uit de browser vraagt dan een serverfunctie |
| c | Eigen Postgres op een gratis VM (bijv. Oracle Cloud Always Free, Frankfurt) | Ruim | Ja | Nee | Geen lock-in, maar wij beheren updates, beveiliging en back-ups. Account vraagt een creditcard ter verificatie |

### 4. Scraper: runtime en planning

| | Optie | Voordelen | Nadelen |
|---|---|---|---|
| a | **GitHub Actions met `schedule`** (dagelijks) | Gratis en onbeperkt in minuten voor een openbare repo. **Spike: alle bronnen bereikbaar**. Zelfde plek als CI; e-mail bij falen is er al | Planning kan bij drukte vertraagd zijn. In een openbare repo wordt een `schedule` **uitgeschakeld na 60 dagen zonder activiteit in de repo**. Runners draaien bij Microsoft Azure, regio niet te kiezen (zie Risico's) |
| b | Supabase Edge Functions + `pg_cron` | Dicht bij de database | Korte maximale looptijd per aanroep; met een crawl-delay van 20 s moet het werk in stukken. Andere runtime (Deno) |
| c | Cloudflare Workers met cron | Gratis, snel | Weinig CPU-tijd per aanroep voor het parsen van grote HTML; niet aan de EU te binden |
| d | De machine van de PO (cron/launchd) | Thuis-IP, wordt minder snel geblokkeerd | Mac moet aanstaan; installatie nodig; handwerk. Alleen geschikt als terugval |

**Taal**: TypeScript op Node.js (LTS), dezelfde taal als de frontend. Zo delen frontend en backend de getypte types van het datacontract. HTML lezen met een lichte parser (geen browser). Alternatief: Python; dat geeft twee toolchains in één repo.

**Terugval als een bron later geblokkeerd wordt (niet omzeilen):**
1. De run markeert de bron als `geblokkeerd` (403, 429, challenge) en **faalt**; de PO krijgt e-mail. Oude waarnemingen blijven; "≤ 48 uur" (A8.1) loopt dan vanzelf af.
2. Bron overslaan tot de volgende dag. Na 3 dagen achter elkaar: een Issue voor de PM.
3. De PO draait dezelfde scraper voor die bron op zijn eigen machine (thuis-IP). Vraagt Node.js op de Mac; dat beslist de PO pas als het nodig is.
4. Handmatige invoer (bijv. een CSV in de repo, via een PR), zoals al voor fabrikantwaarden (A3.4).
5. De bron vragen om toestemming of een feed, of de bron laten vallen.

### 5. Prestatie-eisen

| | Optie | Voordelen | Nadelen |
|---|---|---|---|
| a | **Het voorstel uit de brief, concreet gemaakt als budgetten per pagina, bewaakt door Lighthouse CI als verplichte check** | Meetbaar per PR; een overschrijding blokkeert de merge | Labmeting, geen echte gebruikers. Kleine variatie per run |
| b | Alleen meten na de livegang (veldgegevens van echte bezoekers) | Echte data | Te laat; vraagt extra meetscripts of bezoekers die we nog niet hebben |
| c | Geen vaste eisen | Snel | Botst met de constitution (licht, mobile-first) |

## Beslissing
**Voorgesteld (ter goedkeuring door de PO):**

1. **Rendering en framework: 1a, Astro met statische build (SSG) en islands, TypeScript.** Na elke dagelijkse datarun wordt de site opnieuw gebouwd. Geen serverfuncties in de MVP.
2. **Hosting: 2a, Cloudflare Pages.** Productie vanaf `main`, een preview-URL per PR. Na de scraper start een deploy-hook de nieuwe build. Vercel Hobby (2b) is de reserve.
3. **Database: 3a, Supabase Free in Frankfurt (`eu-central-1`, als specifieke regio gekozen).** Alleen Postgres-functies; geen Supabase Auth of Storage in de MVP. Migraties als gewone SQL in de repo. Neon (3b) is de uitwijk bij lock-in of pauzeproblemen.
4. **Scraper: 4a, GitHub Actions, dagelijks**, in TypeScript op Node.js. Terugval zoals hierboven, zonder iets te omzeilen.
5. **Prestatie-eisen: 5a**, met deze budgetten:

| Eis (mobiel, Lighthouse-profiel "mobile": trage 4G, tragere CPU) | Budget | Hoe bewaakt |
|---|---|---|
| Lighthouse Performance | ≥ 90 | Lighthouse CI, fout bij lager |
| Lighthouse Accessibility | ≥ 95 (plus axe in Playwright: 0 fouten) | Lighthouse CI + axe |
| Lighthouse Best Practices en SEO | ≥ 90 | Lighthouse CI |
| Largest Contentful Paint (LCP) | ≤ 2,5 s | Lighthouse CI |
| Cumulative Layout Shift (CLS) | ≤ 0,1 | Lighthouse CI |
| Total Blocking Time (labmaat voor INP ≤ 200 ms) | ≤ 200 ms | Lighthouse CI |
| JavaScript per pagina (gecomprimeerd) | ≤ 100 KB; streefwaarde ≤ 50 KB | Lighthouse CI (`resource-summary`) |
| CSS per pagina (gecomprimeerd) | ≤ 50 KB | Lighthouse CI |
| Lettertypen | ≤ 2 bestanden, samen ≤ 100 KB (WOFF2) | Lighthouse CI |
| Totaal per pagina bij eerste weergave | ≤ 500 KB | Lighthouse CI |
| Zoekresultaat na typen | ≤ 500 ms (database wakker) | Playwright-test op de preview |

**Hoe Lighthouse CI dit bewaakt.** Een job `lighthouse` draait op elke PR tegen de gebouwde site, met vaste testdata. Pagina's: de startpagina, een zoekresultaat, een detailpagina en een vergelijking, in `/nl/` (en één in `/en/`). Per pagina 3 runs; de mediaan telt. De budgetten staan in `lighthouserc.json` als `assertions` met niveau `error`. Gaat een waarde over het budget, dan faalt de job (exit-code ≠ 0), is de merge geblokkeerd en krijgt de PO e-mail. Het rapport wordt een artifact van de run; het gaat niet naar een externe opslag.

**Kosten.** Alles is €0. Bij geen enkele dienst wordt een betaalmethode gekoppeld. Een overschrijding kost dus geen geld, maar zet een dienst stil:

| Dienst | Wat gebeurt er bij overschrijden |
|---|---|
| Cloudflare Pages | Meer dan 500 builds/maand: geen nieuwe deploys tot de volgende maand. De site blijft wel online |
| Supabase | Eerst een melding, daarna beperkingen. Database vol: alleen lezen (de scraper kan niet meer schrijven). 1 week geen activiteit: gepauzeerd (zoeken werkt niet) |
| GitHub Actions | Openbare repo: geen minutenlimiet op standaard-runners |

Opschalen naar een betaald plan gaat altijd via de PM naar de PO.

## Gevolgen
- **Frontend**: bouwt in Astro + TypeScript. Interactie alleen als island: zoekbalk, landkeuze, gender-toggle, eigen schoen. Standaard geen clientframework; is er een nodig, dan een kleine (bijv. Preact) binnen het budget. Data komt tijdens de build uit de database (alleen-lezen sleutel). Zoeken via één databasefunctie; bij een fout valt de zoekbalk terug op een statische index (namen en aliassen) uit de build. Locatie uit tijdzone en browsertaal.
- **Backend**: migraties als gewone SQL. Een databasefunctie `search_shoes` voor de zoekbalk. Rijbeveiliging (RLS): de publieke sleutel mag alleen views lezen en die ene functie aanroepen. De scraper in TypeScript; per run: waarnemingen schrijven, likeness opslaan, `scrape_run` vastleggen, dan de deploy-hook aanroepen. Per land de juiste `Accept-Language` (spike: Zalando DE schakelde naar Engels).
- **DevOps**: CI-workflows (lint, typecheck, tests, build, Playwright + axe, Lighthouse CI), de dagelijkse scraper-workflow met `timeout-minutes` en `concurrency`, deploy-hook, back-ups (wekelijks `pg_dump`), en `docs/ops.md` bijwerken (secrets, limieten, pauzeren). Migratietests in CI tegen een tijdelijke Postgres-container, niet tegen productie.
- **QA**: Lighthouse CI en axe zijn verplichte checks. Datakwaliteitschecks na elke scraper-run; ook een check die faalt als de laatste geslaagde run ouder is dan 36 uur.
- **UX**: de budgetten sturen het design system: maximaal 2 lettertypebestanden, beelden met vaste afmetingen (geen CLS) en een licht LCP-beeld.
- **PM**: de constitution verwijst naar deze ADR voor de prestatie-eisen (principe IV) zodra hij geaccepteerd is.
- **Mapstructuur** (TEAM.md): `web/` (Astro), `scraper/`, `db/migrations/`, `shared/` (getypte types van het datacontract), `.github/workflows/`. Eén repo, npm-workspaces.

**Wat we uitsluiten**: serverfuncties en server-side rendering op verzoek in de MVP; Next.js; Netlify en GitHub Pages als host; headless browsers in de scraper; IP-locatie op de server; een eigen domeinnaam (kost geld; we gebruiken `*.pages.dev`).

### Risico's
| Risico | Kans | Maatregel |
|---|---|---|
| **Database gepauzeerd** (1 week geen activiteit) | Laag zolang de scraper dagelijks schrijft | Dagelijkse run is activiteit. Zoekbalk valt terug op de statische index. De versheidscheck faalt na 36 uur en stuurt e-mail |
| **Schedule uitgeschakeld** na 60 dagen zonder repo-activiteit | Laag tijdens de bouw; reëel daarna | Versheidscheck (hierboven). In `docs/ops.md`: hoe je de workflow weer aanzet |
| **Datacenter-IP's later geblokkeerd** | Middel. De spike was één run met 26 verzoeken; dagelijks worden het er honderden | Pauzes per host, `Crawl-delay`, run faalt per bron met een duidelijke status; terugval uit keuze 4 |
| **Scraper-runner buiten de EU.** GitHub kiest de regio van de runner (meestal VS) | Zeker | De scraper verwerkt alleen openbare productdata, geen persoonsgegevens, en schrijft naar de database in de EU. **Ter bevestiging door de PO**: valt de scraper onder "serverfuncties in de EU"? |
| **Lock-in** bij Supabase | Laag | Gewone Postgres en SQL-migraties; de browser roept één functie aan. Overstappen = database dumpen en die ene functie elders aanbieden |
| **Limieten bereikt** (500 MB, 500 builds) | Laag in de MVP | Waarnemingen zijn append-only: oude ruwe HTML niet bewaren, alleen kenmerken. Builds: ~30 per maand voor de dagelijkse run, plus PR-builds. `docs/ops.md` houdt het verbruik bij |
| **Geen back-ups** op Supabase Free | Zeker | Wekelijkse `pg_dump` via Actions als artifact. Artifacts van een openbare repo zijn voor iedereen met een GitHub-account te downloaden: dit kan alleen zolang de database geen persoonsgegevens of geheimen bevat |
| **Cloudflare** raadt voor nieuwe projecten Workers aan in plaats van Pages | Laag | De site is statisch; verhuizen naar Workers (statische bestanden) of Vercel is eenvoudig |
| **Lighthouse-variatie** laat een check af en toe ten onrechte falen | Middel | Mediaan van 3 runs; budgetten met marge. Bij herhaald vals alarm: drempel bijstellen via een PR |

### Buiten scope
- Login en opgeslagen voorkeuren (na de MVP; dan opnieuw kijken naar auth en serverfuncties in de EU).
- De LLM-interpretatie-job (na de MVP, `docs/interpretation-job.md`). Wel: hij kan op dezelfde Actions-infrastructuur draaien, met de begrenzing uit dat document.
- Veldmetingen bij echte bezoekers (RUM).
- Beeldrechten van productfoto's.

### Na goedkeuring: wat de PO doet
1. Een gratis **Cloudflare**-account aanmaken (zonder betaalmethode) en een Pages-project koppelen aan deze repo. Dat installeert de Cloudflare-app op GitHub.
2. Een gratis **Supabase**-account en -project aanmaken in **Central EU (Frankfurt), `eu-central-1`**, als specifieke regio (niet de algemene regio "Europe").
3. Secrets en variabelen zetten (DevOps geeft per stap de opdracht; niets in de repo):

| Naam | Soort | Waar | Doel |
|---|---|---|---|
| `SUPABASE_DB_URL` | secret | GitHub Actions | Scraper en migraties schrijven naar de database |
| `CLOUDFLARE_DEPLOY_HOOK` | secret | GitHub Actions | Nieuwe build na de scraper |
| `PUBLIC_SUPABASE_URL`, `PUBLIC_SUPABASE_ANON_KEY` | variabele (openbaar bedoeld) | Cloudflare Pages en GitHub | Lezen tijdens de build en zoeken in de browser. Beveiligd door RLS, niet door geheimhouding |

### Bronnen (gecontroleerd op 1 december 2026)
- Supabase prijzen en Free-limieten (500 MB, 5 GB egress, 2 projecten, pauze na 1 week): https://supabase.com/pricing
- Supabase overschrijden en pauzeren: https://supabase.com/docs/guides/platform/billing-faq
- Supabase alleen-lezen bij volle database: https://supabase.com/docs/guides/platform/database-size
- Supabase regio's (algemene regio "Europe" kan Londen of Zürich zijn): https://supabase.com/docs/guides/platform/regions
- Neon Free (1 GB, 100 CU-uur, schalen naar nul): https://neon.com/pricing
- Neon regio's (`aws-eu-central-1`): https://neon.com/docs/introduction/regions
- Cloudflare Pages limieten (500 builds, 20.000 bestanden): https://developers.cloudflare.com/pages/platform/limits/
- Cloudflare Pages previews per PR: https://developers.cloudflare.com/pages/configuration/preview-deployments/
- Cloudflare Workers limieten (100.000 verzoeken/dag): https://developers.cloudflare.com/workers/platform/limits/
- Vercel limieten (Hobby: 100 deploys/dag, 100 GB): https://vercel.com/docs/limits en https://vercel.com/docs/plans/hobby
- Vercel functieregio's (Hobby: 1 regio): https://vercel.com/docs/functions/configuring-functions/region
- Netlify prijzen (300 credits, 15 per productie-deploy): https://www.netlify.com/pricing/
- Netlify functieregio (alleen betaalde plannen): https://docs.netlify.com/build/functions/optional-configuration/
- GitHub Actions `schedule` (vertraging, uitschakelen na 60 dagen): https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows
- GitHub Actions gratis voor openbare repo's: `docs/ops.md` §4.2
- Spike: [`docs/spikes/2026-12-actions-ip.md`](../spikes/2026-12-actions-ip.md), run https://github.com/devebe/hardloopschoen-vergelijker/actions/runs/46684332929
