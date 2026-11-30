# Status

_Bijgehouden door de PM. Laatst bijgewerkt: 30 november 2026_

## Fase
Repo-inrichting (DevOps) en voorbereiding van de datamodel-sessie. Nog geen productcode.

## In uitvoering
- **Repo-inrichting** (DevOps, PR #3): Spec Kit + constitution, labels, issue- en PR-templates, `docs/ops.md`. QA heeft afgekeurd op één belangrijk punt (ops.md liep achter op ADR-0002); DevOps werkt de PR bij, samen met issues #4 en #5.
- **Repo openbaar + ruleset** `main-protection` actief op `main` (PR verplicht, geen force push/delete). Verplichte CI-checks volgen zodra er CI is.
- **Project-bord**: `project`-scope staat; het aanmaken door de agent werd geweigerd door de rechten. Wacht op de product owner.
- **Datamodel-sessie**: gepland op **1 december 2026**, mobiel. Zie het [sessieplan](sessions/2026-12-datamodel-sessie.md). Backend bereidt voor (`docs/data-model-concept.md`).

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
- **Project-bord**: aanmaken laten doen (rechten toestaan) of zelf de commando's draaien.
- **Squash-only toepassen** op de ruleset en de repo-instellingen (zelfde vraag: toestemming of zelf draaien).
- **Issue #6**: e-mailadres afschermen voor nieuwe commits.

## Risico's en open vragen
- **Licentie**: de repo is openbaar zonder licentie; keuze volgt later (geen MVP-blokker).
- **E-mailadres in commits**: oudere commits tonen het persoonlijke adres van de product owner (issue #6).
- **Budget voor de LLM-job**: een automatische job kost geld en botst met €0. Er is een budgetbesluit nodig in de ADR van de interpretatie-job.
- **YouTube-transcripts**: juridisch grijs. Voorlopig geschreven reviews als bron, en de video als link.
- **Gratis database**: pauzeert mogelijk bij inactiviteit. Waarschijnlijk geen probleem, omdat de dagelijkse scraper elke dag schrijft. DevOps verifieert dit in de stack-ADR, samen met de limieten, het voorkomen van lock-in (standaard Postgres) en een vangnet voor de zoekbalk.
