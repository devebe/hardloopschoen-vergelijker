# Status

_Bijgehouden door de PM. Laatst bijgewerkt: 30 november 2026_

## Fase
Repo ingericht; de datamodel-sessie is voorbereid. Nog geen productcode.

## Afgerond
- **Repo openbaar** (ADR-0002) met ruleset `main-protection` op `main`: PR verplicht, geen force push/delete, **alleen squash-merge**. Verplichte CI-checks volgen zodra er CI is.
- **Project-bord**: [Hardloopschoen vergelijker – MVP](https://github.com/users/devebe/projects/2), openbaar, met Backlog / Ready / In progress / In review / Done.
- **Labels** (rol, type, status).

## In review
- **PR #3, repo-inrichting** (Spec Kit 1.4.5, constitution v1.0.1, templates, `docs/ops.md`): **QA goedgekeurd**, klaar om te mergen. Sluit #4 en #5.
- **PR #9, conceptdatamodel** (`docs/data-model-concept.md`): de input voor de sessie. Niet mergen vóór de sessie; wordt na de sessie verwerkt in `docs/data-model.md` + ADR.

## Gepland
- **Datamodel-sessie, 1 december 2026**, mobiel. Zie het [sessieplan](sessions/2026-12-datamodel-sessie.md). 21 open vragen (O1–O21 in PR #9), gebundeld naar de 10 agendapunten.
## Volgende stappen (vastgesteld door de product owner)
1. **Datamodel vastleggen**: aparte sessie (backend + PM). Oplevering: `docs/data-model.md` + ADR. Inclusief een status per reviewer-score (voorgesteld / goedgekeurd), bewijs en bron (zie ADR-0001), en de verfijning van de likeness-gewichten.
2. **Dagelijkse LLM-interpretatie-job uitwerken** (backend + DevOps + QA). Eisen in `docs/interpretation-job.md`; het ontwerp moet elke maatregel tegen een lek in tokenverbruik invullen. Oplevering: een ontwerp + ADR met budget, aanbieder, model en toegestane bronnen.

## Genomen beslissingen
| ADR | Onderwerp | Status |
|---|---|---|
| [0001](decisions/0001-reviewer-scores-mvp.md) | Reviewer-scores in de MVP: halfautomatisch via Claude Code | geaccepteerd |
| [0002](decisions/0002-repo-inrichting-en-zichtbaarheid.md) | Repo-inrichting en zichtbaarheid (openbaar maken voor gratis branch protection) | geaccepteerd |

Detailbesluiten PM: alleen squash-merge; precies één `role:`-label per issue (de eigenaar).

## MVP-onderdelen
| Onderdeel | Status |
|---|---|
| Zoeken | open |
| Detailpagina | open |
| Vergelijking met 3 meest gelijkende schoenen | open |
| EN/NL | open |
| Winkels per locatie | open |
| Startdata (2–3 merken) | open |

## Wacht op de product owner
- **PR #3 mergen.**
- **Issue #6**: e-mailadres afschermen voor nieuwe commits.
- **Webworkflows van het Project-bord aanzetten** (zie issue #10 en `docs/ops.md` §5 stap 5).
- **Datamodel-sessie 1 december**: de beslissingen O1–O21.

## Risico's en open vragen
- **Merken die bots blokkeren** (Adidas, New Balance, Asics, HOKA; On onzeker): automatisch scrapen kan voor de helft van de merken uit de brief mogelijk niet. Niet omzeilen. In de sessie beslissen (O4): handmatige invoer met bron-URL en beschikbaarheid via aanbieders.
- **Scraper vanaf GitHub Actions** (datacenter-IP) wordt mogelijk vaker geblokkeerd dan de steekproef. Voorstel: een spike vóór de stack-ADR (O2).
- **Licentie**: de repo is openbaar zonder licentie; keuze volgt later (geen MVP-blokker).
- **E-mailadres in commits**: oudere commits tonen het persoonlijke adres van de product owner (issue #6).
- **Budget voor de LLM-job**: een automatische job kost geld en botst met €0. Er is een budgetbesluit nodig in de ADR van de interpretatie-job.
- **YouTube-transcripts**: juridisch grijs. Voorlopig geschreven reviews als bron, en de video als link.
- **Gratis database**: pauzeert mogelijk bij inactiviteit. Waarschijnlijk geen probleem, omdat de dagelijkse scraper elke dag schrijft. DevOps verifieert dit in de stack-ADR, samen met de limieten, het voorkomen van lock-in (standaard Postgres) en een vangnet voor de zoekbalk.
