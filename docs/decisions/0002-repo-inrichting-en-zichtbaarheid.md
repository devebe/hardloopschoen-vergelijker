# ADR-0002: Repo-inrichting en zichtbaarheid van de repo

- **Status:** geaccepteerd (product owner, 2026-11-30: optie 1)
- **Datum:** 2026-11-30
- **Betrokken:** product owner, PM, DevOps

## Context
De werkwijze (`docs/TEAM.md`) gaat uit van **branch protection op `main`**: CI-checks zijn verplicht en directe pushes kunnen niet. Zo kan alleen de product owner via een PR mergen, en alleen als de checks groen zijn.

De repo `devebe/hardloopschoen-vergelijker` is **privé** en het account heeft het **gratis GitHub-plan**. GitHub weigert branch protection en rulesets dan met de melding "Upgrade to GitHub Pro or make this repository public". Daarnaast geldt voor privé-repo's op het gratis plan een limiet op GitHub Actions-minuten (2.000 per maand; DevOps verifieert dit in `docs/ops.md`). CI met Playwright en Lighthouse plus een dagelijkse scraper kan daar snel doorheen gaan. Voor openbare repo's zijn de standaard-runners gratis en onbeperkt.

Eisen uit de brief: budget €0 voor de MVP; het project is een case om agentic building en GitHub-infrastructuur te leren.

De overige inrichting (Spec Kit, labels, issue- en PR-templates, Project-bord) heeft geen kosten en geen alternatief dat het afwegen waard is. Die zet DevOps hoe dan ook neer. Deze ADR gaat dus vooral over de zichtbaarheid.

## Opties
1. **Repo openbaar maken**
   - Voor: branch protection/rulesets gratis; onbeperkte Actions-minuten; preview-deploys en badges werken zonder gedoe; past bij "leer-case".
   - Tegen: code, specs, ADR's en commitgeschiedenis zijn voor iedereen zichtbaar, ook scraper-logica (welke sites we lezen). Secrets blijven veilig in GitHub Secrets. Geen licentie = standaard "alle rechten voorbehouden"; die keuze kan later.
   - Aandachtspunt: vóór openbaar maken de geschiedenis checken op persoonsgegevens/secrets (nu 3 commits, alleen docs).
2. **Privé houden, GitHub Pro nemen (~$4 per maand)**
   - Voor: alles afgeschermd, branch protection werkt, 3.000 Actions-minuten.
   - Tegen: kost geld en botst daarmee met €0; minutenlimiet blijft.
3. **Privé houden zonder branch protection**
   - Voor: €0, niets zichtbaar.
   - Tegen: "agents mergen nooit" en "CI moet groen zijn" berusten alleen op afspraak en de agentinstructies, niet op techniek. Minutenlimiet kan CI of de scraper laten stilvallen.

## Beslissing
**Optie 1: de repo openbaar maken**, na een korte check door DevOps op secrets en persoonsgegevens in de geschiedenis. Daarna zet DevOps een ruleset op `main`: PR verplicht, geen force push of delete, en verplichte CI-checks zodra CI bestaat. Er komen 0 verplichte approvals, omdat de product owner solo werkt en zijn eigen PR's merget.

Waarom: het is de enige optie die €0 en afdwingbare spelregels combineert. Bovendien haalt het het grootste operationele risico weg, namelijk dat de Actions-minuten opraken.

## Gevolgen
- Scraper-code en de lijst met bronnen zijn publiek. Dat is acceptabel, omdat we robots.txt respecteren en niets verbergen. Ruwe gescrapete pagina's slaan we op in de database of artefacten, **niet** in de repo.
- Er moet later een licentiekeuze komen (geen MVP-blokker).
- Kies je optie 3, dan noteren we het risico in `docs/STATUS.md` en nemen we het opnieuw op zodra CI minuten gaat verbruiken.
- Los van deze keuze: voor het Project-bord moet de product owner eenmalig `gh auth refresh -s project` draaien (de token mist de `project`-scope).
