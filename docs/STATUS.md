# Status

_Bijgehouden door de PM. Laatst bijgewerkt: 21 december 2026 (geen database in de MVP, ADR-0009 voorgesteld)_

## Fase
Fundament gelegd: datamodel (ADR-0005), stack (ADR-0006) en design system (ADR-0007) zijn geaccepteerd; ADR-0008 (productfoto's) is geaccepteerd (PR #31, gemerged). **Nieuw (21 december):** de PO besloot tot geen database in de MVP (D38), alles via een PR (D39) en Neo4j als richting na de MVP (D40). Het domein wordt `comparun.devebe.nl` (D37). De uitwerking staat in **ADR-0009 (voorgesteld)**. Volgende stap: akkoord op ADR-0009, dan Cloudflare Pages en de GitHub App (PO), daarna CI (DevOps). Nog geen productcode.

## Afgerond
- **Repo openbaar** (ADR-0002) met ruleset `main-protection` op `main`: PR verplicht, geen force push/delete, **alleen squash-merge**. Verplichte CI-checks volgen zodra er CI is.
- **Repo-inrichting** (PR #3, gemerged): Spec Kit 1.4.5, constitution v1.0.1, issue- en PR-templates, `docs/ops.md`.
- **Project-bord**: [Hardloopschoen vergelijker – MVP](https://github.com/users/devebe/projects/2), openbaar, met Backlog / Ready / In progress / In review / Done.
- **Labels** (rol, type, status).
- **Datamodel-sessie** (30 november voorstart via Remote Control, 1 december sessie). Besluiten V1–V12 en A1–A10 in de besluitenlog. Kern:
  - Startmerken Puma, Nike, Saucony (On reserve). **Alleen wegschoenen** in de MVP. Landen **NL, BE, DE** (later FR, ES).
  - Elke versie is een eigen schoen; heren/dames op één pagina met toggle; geen colorways in de MVP; GTX doet mee in de likeness; tabel "wat is nieuw" met de voorganger (alleen specs).
  - 7 subjectieve kenmerken (1–10, als bereik), objectieve kenmerken incl. foam-naam en foam-type apart; samenvattingscijfers: demping, responsiviteit (energieteruggave), drop, gewicht.
  - Reviewer-scores **alleen uit geschreven reviews** (ADR-0004). Drempel 1.000 met kwaliteitslat; startlijst van 6 reviewers goedgekeurd. Geen labdata in de MVP.
  - Likeness-gewichten v0, gekalibreerd op vergelijkingen die reviewers zelf maken.
  - Eigen samenvatting van 4 regels per schoen; citaten zichtbaar met vertaling.
  - Eigen schoen: kiezen uit de database (optioneel MVP-onderdeel).
- **Toestemmingsverzoeken** verstuurd door de PO aan Doctors of Running, Road Trail Run en The Run Testers (1 december).
- **Datamodel** (PR #21): `docs/data-model.md`, ADR-0005, rubric v1; open punten P1–P14 besloten (D1–D15). Brief: tweedehands vinden na de MVP.
- **Bronnenonderzoek reviewers** (PR #15): startlijst van 6 reviewers.
- **Beschikbaarheid** (D19, vervangt D16–D18): in de MVP alleen via de merkwebsite, plus een knop met een kant-en-klare prompt voor de eigen AI-assistent van de bezoeker (winkels en beste prijs). Aanbiedersonderzoek (PR #20) bewaard voor na de MVP.
- **Stack en hosting** (ADR-0006, PR #26): Astro (statisch), Cloudflare Pages met preview per PR, Supabase Free in Frankfurt (vervalt volgens ADR-0009), scraper dagelijks op GitHub Actions, prestatie-eisen met Lighthouse CI. Spike: alle 13 sites bereikbaar vanaf Actions. Constitution 1.1.0.
- **Design system** (ADR-0007, PR #27): font Schibsted Grotesk, accent kobaltblauw 70% (`#255DCF` / `#84A7E9`), tokens, informatiearchitectuur, schermspec en mock van de detailpagina, jargon EN/NL.
- **Naam**: Comparun (D24). **Pagina "Hoe we werken"** in de MVP (D25, brief punt 8). Label "Ondergrond" verborgen in de MVP (D26).
- **Perspakketten** (issue #32, PR #33, gemerged): geen merk levert per versie een foto per gender. Puma (Media Hub) en Nike (newsroom) alleen met toestemming; Saucony niet bruikbaar (`docs/sources/2026-12-perspakketten.md`).
- **Schermen en ADR-0008** (PR #31, gemerged 21 december): schermspecs en mock-ups voor zoeken, vergelijking, "Hoe we werken" en privacy; ADR-0008 (productfoto's: linken naar de merkwebsite); besluiten D27–D37 (o.a. land automatisch, AI-transparantie, iconen van Base Web, hamburgermenu, Cloudflare Web Analytics zonder cookies, geen logo's in de AI-prijszoeker, domein `comparun.devebe.nl`).

## In review
- **PR #34, ADR-0009 geen database** ( wacht op akkoord PO): ADR-0009, spikes van backend en DevOps, besluiten D38–D40.
- **PR #13, pilot Vomero 18**: voorgestelde scores (2 reviewers) en de inventaris van datapunten. Wacht op goedkeuring van de scores door de PO.

## Lopend
- Niets.

## Volgende stappen
1. **Akkoord op ADR-0009** (PO), inclusief de bevestiging over principe III (EU). Daarna werkt de PM de constitution (1.2.0), TEAM.md en de verwijzingen in ADR-0005 en ADR-0006 bij; backend werkt `docs/data-model.md` bij.
2. **Inrichten door de PO** (ca. 45 min, DevOps begeleidt): Cloudflare Pages koppelen in het bestaande account, previews en build-paden instellen, custom domain `comparun.devebe.nl`, GitHub App voor de data-PR, environment `data-bot`. Geen Supabase meer.
3. **CI, Lighthouse CI en de workflow voor de dagelijkse data-PR** (DevOps), verplichte checks in de ruleset, `docs/ops.md` bijwerken.
4. **Spec Kit-spec voor de startdata-feature** (`specs/`), met het formaat van `data/` uit ADR-0009, opgeknipt in issues (backend, QA).
5. **UX en frontend**: controledatum en status "onbekend" bij verouderde beschikbaarheid (ADR-0009).
6. **Dagelijkse LLM-interpretatie-job uitwerken** (backend + DevOps + QA), alleen voor geschreven bronnen (ADR-0004); ADR met budget.

## Genomen beslissingen
| ADR | Onderwerp | Status |
|---|---|---|
| [0001](decisions/0001-reviewer-scores-mvp.md) | Reviewer-scores in de MVP: halfautomatisch via Claude Code | geaccepteerd |
| [0002](decisions/0002-repo-inrichting-en-zichtbaarheid.md) | Repo-inrichting en zichtbaarheid (openbaar maken voor gratis branch protection) | geaccepteerd |
| [0003](decisions/0003-youtube-transcripts-voor-extractie.md) | YouTube-transcripts voor extractie van reviewer-scores | vervangen door ADR-0004 |
| [0004](decisions/0004-alleen-geschreven-reviews.md) | Reviewer-scores alleen uit geschreven reviews | geaccepteerd |
| [0005](decisions/0005-datamodel.md) | Datamodel voor de MVP | geaccepteerd |
| [0006](decisions/0006-stack-en-hosting.md) | Stack, hosting en prestatie-eisen | geaccepteerd; database, deploy-hook en domein worden vervangen door ADR-0009 (na akkoord) |
| [0007](decisions/0007-design-system.md) | Design system: font en accentkleur | geaccepteerd |
| [0008](decisions/0008-productfotos.md) | Productfoto's: linken naar de merkwebsite | geaccepteerd |
| [0009](decisions/0009-data-in-de-repo.md) | Geen database in de MVP; data in de repo, dagelijkse data-PR, domein | **voorgesteld** |

Detailbesluiten PM: alleen squash-merge; precies één `role:`-label per issue (de eigenaar).

## MVP-onderdelen
| Onderdeel | Status |
|---|---|
| Zoeken | open (schermspec klaar; in de browser met MiniSearch, ADR-0009) |
| Detailpagina | open (schermspec en mock klaar) |
| Vergelijking met 3 meest gelijkende schoenen | open (likeness v0 vastgelegd; schermspec klaar) |
| EN/NL | open |
| Beschikbaarheid per land (merkwebsite) + AI-prijszoeker | open (ontwerp klaar) |
| Startdata (Puma, Nike, Saucony; alleen wegschoenen) | open (datamodel vastgelegd) |
| Optioneel: eigen schoen | open (optie b gekozen) |
| Pagina "Hoe we werken" | open (tekst en mock klaar) |

## Wacht op de product owner
- **Pilotscores Vomero 18 goedkeuren** (PR #13).
- **ADR-0009 goedkeuren**, inclusief de bevestiging over constitution III (data op GitHub, buiten de EU; ook reviewernamen en citaten).
- **Inrichten na ADR-0009**: Cloudflare Pages, custom domain, GitHub App (lijst in ADR-0009).
- **Apart projectadres** voor contact aanmaken (D32).
- **Antwoorden op de toestemmingsverzoeken** doorgeven.
- **Issue #6**: e-mailadres afschermen voor nieuwe commits.
- **Webworkflows van het Project-bord aanzetten** (issue #10).

## Risico's en open vragen
- **Weinig reviewer-data**: alleen geschreven reviews (ADR-0004) en meerdere sites sluiten AI uit. De startlijst telt 6 reviewers; per schoen zijn het er mogelijk maar 1–3. Maatregelen: drempel 1.000 met kwaliteitslat, magazines toegestaan, "gebaseerd op 1 bron" tonen, toestemming gevraagd aan drie sites.
- **Merken die bots blokkeren** (Adidas, New Balance, Asics, HOKA; On onzeker): voor de 2e golf handmatige invoer met bron-URL. Niet omzeilen.
- **Scraper vanaf GitHub Actions**: de spike (26 verzoeken) gaf geen blokkades; bij het dagelijkse volume kan dat anders zijn. Terugval zonder omzeilen staat in ADR-0006.
- **Nike publiceert geen stack height**: vulling met een gelabelde reviewermeting (D3).
- **Licentie**: de repo is openbaar zonder licentie; keuze volgt later (geen MVP-blokker).
- **E-mailadres in commits**: oudere commits tonen het persoonlijke adres van de product owner (issue #6).
- **Budget voor de LLM-job**: een automatische job kost geld en botst met €0. Budgetbesluit in de ADR van de interpretatie-job.
- **Gedeelde buildlimiet**: 500 builds per maand en 1 buildplek in het bestaande Cloudflare-account van de PO, gedeeld met andere projecten. Schatting ca. 230 per maand, piek ca. 450 (ADR-0009).
- **Auto-merge door een bot**: zonder review zijn de checks de enige poort voor de data-PR. Maatregelen in ADR-0009 (scope-check, environment, aparte jobs, noodknop).
- **Prijszoeker via AI-assistent**: de kwaliteit hangt af van de assistent van de bezoeker; het paneel waarschuwt dat de bezoeker prijs en voorraad zelf moet controleren. Vooraf ingevulde links (o.a. Claude) moeten nog getest worden.
- **Domein**: `comparun.devebe.nl` (D37), €0. `comparun.com` en `.nl` zijn niet geregistreerd.
- **Werkwijze**: in de Remote Control-sessie van 30 november is één besluit (alleen geschreven reviews) niet vastgelegd. Maatregel: elk besluit krijgt direct een nummer in de besluitenlog en wordt gepusht vóór de volgende vraag.
