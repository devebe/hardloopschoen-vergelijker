# Status

_Bijgehouden door de PM. Laatst bijgewerkt: 30 november 2026_

## Fase
Repo-inrichting (DevOps) en voorbereiding van de datamodel-sessie. Nog geen productcode.

## In uitvoering
- **Repo-inrichting** (DevOps, branch `chore/repo-inrichting`): Spec Kit + constitution, labels, issue- en PR-templates, `docs/ops.md`. Repo is openbaar en ruleset `main-protection` staat actief op `main` (PR verplicht, geen force push/delete); verplichte CI-checks volgen zodra er CI is; het Project-bord wacht op de `project`-scope van de token.
- **Datamodel-sessie gepland**: zie [sessieplan](sessions/2026-12-datamodel-sessie.md). Backend bereidt voor (`docs/data-model-concept.md`).

## Volgende stappen (vastgesteld door de product owner)
1. **Datamodel vastleggen**: aparte sessie (backend + PM). Oplevering: `docs/data-model.md` + ADR. Inclusief een status per reviewer-score (voorgesteld / goedgekeurd), bewijs en bron (zie ADR-0001), en de verfijning van de likeness-gewichten.
2. **Dagelijkse LLM-interpretatie-job uitwerken** (backend + DevOps + QA). Eisen in `docs/interpretation-job.md`; het ontwerp moet elke maatregel tegen een lek in tokenverbruik invullen. Oplevering: een ontwerp + ADR met budget, aanbieder, model en toegestane bronnen.

## Genomen beslissingen
| ADR | Onderwerp | Status |
|---|---|---|
| [0001](decisions/0001-reviewer-scores-mvp.md) | Reviewer-scores in de MVP: halfautomatisch via Claude Code | geaccepteerd |
| [0002](decisions/0002-repo-inrichting-en-zichtbaarheid.md) | Repo-inrichting en zichtbaarheid (openbaar maken voor gratis branch protection) | geaccepteerd |

## MVP-onderdelen
| Onderdeel | Status |
|---|---|
| Zoeken | open |
| Detailpagina | open |
| Vergelijking met 3 meest gelijkende schoenen | open |
| EN/NL | open |
| Winkels per locatie | open |
| Startdata (2–3 merken) | open |

## Wacht op beslissing van de product owner

- **Project-bord**: de product owner draait eenmalig `gh auth refresh -s project`.
- **Datamodel-sessie**: datum (de voorbereiding door backend is gestart)

## Risico's en open vragen
- **Licentie**: de repo is openbaar zonder licentie; keuze volgt later (geen MVP-blokker).
- **E-mailadres in commits**: oudere commits tonen het persoonlijke adres van de product owner; voor nieuwe commits kan het noreply-adres worden ingesteld.
- **Mergemethoden**: de ruleset staat nu merge, squash en rebase toe; de PM kiest voor alleen squash. DevOps zet dit recht bij het toevoegen van de CI-checks.
- **Actions-minuten**: een privé-repo heeft een maandlimiet; CI met Playwright en Lighthouse plus de dagelijkse scraper kan die raken.
- **Budget voor de LLM-job**: een automatische job kost geld en botst met €0. Er is een budgetbesluit nodig in de ADR van de interpretatie-job.
- **YouTube-transcripts**: juridisch grijs. Voorlopig geschreven reviews als bron, en de video als link.
- **Gratis database**: pauzeert mogelijk bij inactiviteit. Waarschijnlijk geen probleem, omdat de dagelijkse scraper elke dag schrijft. DevOps verifieert dit in de stack-ADR, samen met de limieten, het voorkomen van lock-in (standaard Postgres) en een vangnet voor de zoekbalk.
