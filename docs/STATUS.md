# Status

_Bijgehouden door de PM. Laatst bijgewerkt: 30 november 2026_

## Fase
Repo-inrichting (DevOps) en voorbereiding van de datamodel-sessie. Nog geen productcode.

## In uitvoering
- **Repo-inrichting** (DevOps, branch `chore/repo-inrichting`): Spec Kit + constitution, labels, issue- en PR-templates, `docs/ops.md`. Branch protection wacht op ADR-0002; het Project-bord wacht op de `project`-scope van de token.
- **Datamodel-sessie gepland**: zie [sessieplan](sessions/2026-12-datamodel-sessie.md). De voorbereiding door backend start na akkoord van de product owner.

## Volgende stappen (vastgesteld door de product owner)
1. **Datamodel vastleggen**: aparte sessie (backend + PM). Oplevering: `docs/data-model.md` + ADR. Inclusief een status per reviewer-score (voorgesteld / goedgekeurd), bewijs en bron (zie ADR-0001), en de verfijning van de likeness-gewichten.
2. **Dagelijkse LLM-interpretatie-job uitwerken** (backend + DevOps + QA). Eisen in `docs/interpretation-job.md`; het ontwerp moet elke maatregel tegen een lek in tokenverbruik invullen. Oplevering: een ontwerp + ADR met budget, aanbieder, model en toegestane bronnen.

## Genomen beslissingen
| ADR | Onderwerp | Status |
|---|---|---|
| [0001](decisions/0001-reviewer-scores-mvp.md) | Reviewer-scores in de MVP: halfautomatisch via Claude Code | geaccepteerd |
| [0002](decisions/0002-repo-inrichting-en-zichtbaarheid.md) | Repo-inrichting en zichtbaarheid (openbaar maken voor gratis branch protection) | voorgesteld |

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
- **ADR-0002**: repo openbaar maken (voorstel), Pro nemen (~$4/mnd) of privé zonder branch protection.
- **Project-bord**: de product owner draait eenmalig `gh auth refresh -s project`.
- **Datamodel-sessie**: datum, en akkoord om backend de voorbereiding te laten doen.

## Risico's en open vragen
- **Branch protection niet mogelijk** op een privé-repo met het gratis plan. Tot ADR-0002 besloten is, berusten "agents mergen nooit" en "CI groen" alleen op afspraak.
- **Actions-minuten**: een privé-repo heeft een maandlimiet; CI met Playwright en Lighthouse plus de dagelijkse scraper kan die raken.
- **Budget voor de LLM-job**: een automatische job kost geld en botst met €0. Er is een budgetbesluit nodig in de ADR van de interpretatie-job.
- **YouTube-transcripts**: juridisch grijs. Voorlopig geschreven reviews als bron, en de video als link.
- **Gratis database**: pauzeert mogelijk bij inactiviteit. Waarschijnlijk geen probleem, omdat de dagelijkse scraper elke dag schrijft. DevOps verifieert dit in de stack-ADR, samen met de limieten, het voorkomen van lock-in (standaard Postgres) en een vangnet voor de zoekbalk.
