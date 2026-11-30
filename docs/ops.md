# Ops — Hardloopschoen vergelijker

_Eigenaar: DevOps. Laatst bijgewerkt: 30 november 2026._

Dit document beschrijft hoe de repo, CI, hosting en secrets zijn ingericht, welke grenzen de gratis tiers hebben, en welke stappen nog op een beslissing van de product owner (PO) wachten.

## 1. Wat is ingericht

| Onderdeel | Status | Waar |
|---|---|---|
| Spec Kit 1.4.5 voor Claude Code (shell-scripts, `sh`) | ingericht | `.specify/`, `.claude/skills/speckit-*` |
| Constitution (verwijst naar brief en ADR's) | ingericht, review door PM | `.specify/memory/constitution.md` |
| Feature-specs | map `specs/NNN-naam/` (Spec Kit-standaard, aangemaakt bij de eerste `/speckit-specify`) | `specs/` |
| Issue-templates (taak, bug; lege issues uit) | ingericht | `.github/ISSUE_TEMPLATE/` |
| PR-template met checklist | ingericht | `.github/pull_request_template.md` |
| Labels `role:*`, `type:*`, `status:blocked`, `needs:po-decision` | aangemaakt op GitHub | zie §3 |
| GitHub Project-bord | **nog niet**: token mist de scope `project` | zie §5 |
| Branch protection / ruleset op `main` | **nog niet**: niet beschikbaar op een privé-repo met het gratis plan | zie §4 en ADR-0002 |
| CI (GitHub Actions) | nog niet: volgt na de stack-ADR | — |
| Hosting en preview-deploys | nog niet: volgt na de stack-ADR | — |

## 2. Spec Kit gebruiken

Spec Kit is geïnstalleerd als Claude Code-skills. In een Claude Code-sessie in de repo:

| Skill | Wat het doet |
|---|---|
| `/speckit-constitution` | Constitution bijwerken (alleen de PM, via een PR) |
| `/speckit-specify` | Nieuwe feature-spec in `specs/NNN-naam/spec.md` |
| `/speckit-clarify` | Open vragen in een spec uitwerken (optioneel) |
| `/speckit-plan` | Technisch plan bij een spec |
| `/speckit-tasks` | Takenlijst; de PM zet de taken om naar GitHub Issues |
| `/speckit-analyze`, `/speckit-checklist` | Consistentie- en kwaliteitschecks (optioneel) |
| `/speckit-implement` | Taken uitvoeren (door de uitvoerende rol, op een eigen branch) |

De CLI zelf is alleen nodig om Spec Kit te upgraden of opnieuw te initialiseren:

```bash
brew install uv                                   # eenmalig
uv tool install specify-cli --from git+https://github.com/github/spec-kit.git@v1.4.5
specify version
# Upgraden: nieuwe tag kiezen en opnieuw initialiseren (houdt constitution en specs):
# specify init --here --force --non-interactive --integration claude --script sh
```

Let op (macOS): de scripts in `.specify/scripts/bash/` gebruiken `jq` of `python3` als die er zijn en vallen anders terug op `grep`/`sed`. Op een Mac zonder Xcode Command Line Tools kan `/usr/bin/python3` een installatievenster openen; dat kan genegeerd worden, de scripts werken ook zonder.

Spec Kit maakt bij een nieuwe feature een map `specs/NNN-naam/` aan. Wij houden ons eigen branch-schema aan (één branch per Issue, bijv. `feat/12-zoekbalk`); de `NNN` van Spec Kit is alleen de mapnummering.

## 3. Labels

| Label | Gebruik |
|---|---|
| `role:pm`, `role:ux`, `role:frontend`, `role:backend`, `role:devops`, `role:qa` | Welke agent de taak uitvoert (precies één per Issue) |
| `type:feature`, `type:bug`, `type:chore`, `type:adr` | Soort werk |
| `status:blocked` | Wacht op een ander Issue of een externe factor |
| `needs:po-decision` | Wacht op een beslissing van de product owner |

De standaardlabels van GitHub (`bug`, `enhancement`, enz.) zijn blijven staan.

## 4. Gratis plan: beperkingen

### 4.1 Branch protection en rulesets
De repo is **privé** en het account heeft **GitHub Free**. Branch protection en rulesets zijn op GitHub Free alleen beschikbaar voor **openbare** repo's; voor privé-repo's is GitHub Pro (betaald) nodig. De API geeft nu:

```
GET /repos/devebe/hardloopschoen-vergelijker/branches/main/protection
-> 403 "Upgrade to GitHub Pro or make this repository public to enable this feature."
```

Gevolg: tot er een besluit is (ADR-0002, PM/PO), wordt de afspraak "geen directe pushes op `main`, de PO merget" **alleen door afspraak** geborgd, niet technisch. Agents pushen nooit naar `main`.

Opties (ter beslissing in ADR-0002):
1. Repo openbaar maken → branch protection en rulesets gratis, Actions-minuten onbeperkt. Vereist dat er nooit secrets of persoonsgegevens in de repo of de git-historie staan (dat is al de regel).
2. Privé houden → geen technische bescherming, beperkte Actions-minuten.
3. GitHub Pro → kost geld, botst met €0.

### 4.2 GitHub Actions
Gecontroleerd op 30-11-2026 in de GitHub-documentatie ("GitHub Actions billing"):

| | Privé-repo (GitHub Free) | Openbare repo |
|---|---|---|
| Rekentijd | **$12 USD per maand** inbegrepen. Linux-runner kost $0,006/min, dus **≈ 2.000 Linux-minuten per maand**. Windows en macOS zijn duurder per minuut en tellen dus zwaarder. | **Gratis en onbeperkt** op standaard GitHub-hosted runners |
| Artifact-opslag | 500 MB | gratis |
| Cache | 10 GB per repo | 10 GB per repo |
| Na het tegoed | Zonder betaalmethode wordt het gebruik **geblokkeerd** (geen kosten); workflows draaien dan niet meer tot de volgende maand | n.v.t. |

GitHub stuurt een e-mail bij 90% en 100% van het inbegrepen tegoed.

Gevolgen voor de planning (privé-repo): een CI-run met build, Playwright, axe en Lighthouse CI kost al snel 5–10 minuten. Met de dagelijkse scraper (± 30 runs per maand) erbij is 2.000 minuten krap bij veel PR's. Maatregelen die we sowieso nemen: alleen Linux-runners, caching van dependencies, `concurrency` met `cancel-in-progress` voor PR-workflows, `timeout-minutes` op elke job, en geen betaalmethode koppelen zonder akkoord van de PO.

### 4.3 Gratis database (volgt in de stack-ADR)
Gratis databasetiers (bijv. Supabase Free) pauzeren een project na een periode zonder activiteit. Als de database gepauzeerd is, werkt de zoekfunctie niet. Verwachting: de dagelijkse scraper schrijft elke dag en houdt de database actief. DevOps verifieert in de stack-ADR de actuele limieten en de pauzeerregel, de EU-regio, het voorkomen van lock-in (standaard Postgres) en een vangnet voor de zoekbalk (bijv. een statische fallback-index).

## 5. GitHub Project-bord (door de PO uit te voeren)

De `gh`-token heeft nu de scopes `repo, read:org, gist, admin:public_key`. Voor Projects is de scope `project` nodig. Een agent kan die scope niet zelf toevoegen, want er moet in de browser worden ingelogd.

**Stap 1: scope toevoegen** (de PO, eenmalig, opent de browser):
```bash
gh auth refresh -h github.com -s project
gh project list --owner devebe   # moet nu werken
```

**Stap 2: bord aanmaken en koppelen** (kan daarna ook door DevOps):
```bash
OWNER=devebe
REPO=devebe/hardloopschoen-vergelijker

# Bord aanmaken en het nummer onthouden
NUM=$(gh project create --owner "$OWNER" --title "Hardloopschoen vergelijker" --format json --jq '.number')

# Bord aan de repo koppelen
gh project link "$NUM" --owner "$OWNER" --repo "$REPO"

# ID's van het bord en het Status-veld ophalen
PROJECT_ID=$(gh project view "$NUM" --owner "$OWNER" --format json --jq '.id')
STATUS_FIELD_ID=$(gh project field-list "$NUM" --owner "$OWNER" --format json \
  --jq '.fields[] | select(.name=="Status") | .id')

# Status-kolommen instellen: Backlog, Ready, In progress, In review, Done
gh api graphql -f fieldId="$STATUS_FIELD_ID" -f query='
mutation($fieldId: ID!) {
  updateProjectV2Field(input: {
    fieldId: $fieldId
    singleSelectOptions: [
      {name: "Backlog",     color: GRAY,   description: "Nog niet klaar om op te pakken"}
      {name: "Ready",       color: BLUE,   description: "Spec en acceptatiecriteria compleet"}
      {name: "In progress", color: YELLOW, description: "Wordt gebouwd op een eigen branch"}
      {name: "In review",   color: PURPLE, description: "PR open: CI, QA en eventueel preview door de PO"}
      {name: "Done",        color: GREEN,  description: "Gemerged door de product owner"}
    ]
  }) {
    projectV2Field { ... on ProjectV2SingleSelectField { options { name } } }
  }
}'

# Optioneel: een Rol-veld zodat het bord per rol gefilterd kan worden (labels werken ook)
gh project field-create "$NUM" --owner "$OWNER" --name "Rol" \
  --data-type SINGLE_SELECT --single-select-options "pm,ux,frontend,backend,devops,qa"

# Bestaande open issues toevoegen
gh issue list -R "$REPO" --state open --json url --jq '.[].url' | \
  xargs -I{} gh project item-add "$NUM" --owner "$OWNER" --url {}
```

**Stap 3: ingebouwde workflows aanzetten** (alleen via de web-UI: Project → `...` → Workflows):
- *Auto-add to project*: filter `is:issue,pr is:open repo:devebe/hardloopschoen-vergelijker`, zet nieuwe items op **Backlog**.
- *Item closed* en *Pull request merged*: zet de status op **Done**.
- *Pull request linked to issue* (indien beschikbaar): zet het issue op **In review**.

## 6. Branch protection op `main` (klaar om toe te passen na ADR-0002)

Gekozen vorm: een **ruleset** (de opvolger van klassieke branch protection). Afspraken:
- Wijzigingen op `main` alleen via een PR.
- 0 verplichte approvals: de PO werkt solo en merget zijn eigen PR's. QA-goedkeuring loopt via de PR-checklist.
- Geen force push, geen verwijderen van `main`.
- Verplichte status checks zodra CI bestaat.
- Geen bypass, ook niet voor de admin. Zo geldt de regel ook voor de PO-account (waarmee de agents werken).

### Stap A: direct na acceptatie van ADR-0002 (nog zonder CI)

```bash
cat > /tmp/ruleset-main.json <<'JSON'
{
  "name": "main",
  "target": "branch",
  "enforcement": "active",
  "conditions": {
    "ref_name": { "include": ["~DEFAULT_BRANCH"], "exclude": [] }
  },
  "bypass_actors": [],
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 0,
        "dismiss_stale_reviews_on_push": false,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": false,
        "allowed_merge_methods": ["squash"]
      }
    }
  ]
}
JSON

gh api -X POST repos/devebe/hardloopschoen-vergelijker/rulesets \
  -H "Accept: application/vnd.github+json" --input /tmp/ruleset-main.json

# Controleren
gh api repos/devebe/hardloopschoen-vergelijker/rulesets --jq '.[] | {id, name, enforcement}'
```

`allowed_merge_methods: ["squash"]` geeft één commit per PR op `main` (zoals PR #1). Andere methodes kunnen worden toegevoegd (`"merge"`, `"rebase"`).

### Stap B: zodra CI bestaat, verplichte checks toevoegen

Voeg aan `rules` toe (de `context` is de **jobnaam** zoals die in de PR-checks staat; die vullen we in bij de CI-PR):

```json
{
  "type": "required_status_checks",
  "parameters": {
    "strict_required_status_checks_policy": true,
    "do_not_enforce_on_create": false,
    "required_status_checks": [
      { "context": "lint-typecheck-test" },
      { "context": "build" },
      { "context": "e2e-a11y" },
      { "context": "lighthouse" }
    ]
  }
}
```

```bash
RULESET_ID=$(gh api repos/devebe/hardloopschoen-vergelijker/rulesets --jq '.[] | select(.name=="main") | .id')
gh api -X PUT repos/devebe/hardloopschoen-vergelijker/rulesets/$RULESET_ID \
  -H "Accept: application/vnd.github+json" --input /tmp/ruleset-main.json
```

Terugdraaien (indien nodig): `gh api -X DELETE repos/devebe/hardloopschoen-vergelijker/rulesets/$RULESET_ID`.

## 7. Secrets en variabelen

Secrets staan **nooit** in de repo, alleen in GitHub Actions-secrets (`gh secret set NAAM`) of bij de hostingpartij. `.env` en `.env.*` staan in `.gitignore`.

| Naam | Soort | Waar | Doel | Status |
|---|---|---|---|---|
| _(nog geen)_ | | | | Volgt met de stack-ADR (database, hosting) |

Geplande repository-variabelen (geen secrets): een kill switch voor de LLM-interpretatie-job (na de MVP, zie `docs/interpretation-job.md`).

## 8. Meldingen

De PO krijgt de standaard e-mail van GitHub bij een gefaalde workflow (instelling: GitHub → Settings → Notifications → Actions, "Only notify for failed workflows"). Workflows die we bouwen falen echt bij een fout (exit code ≠ 0) en schrijven een samenvatting naar `$GITHUB_STEP_SUMMARY`.

## 9. Lokale tools (ontwikkelmachine)

| Tool | Versie | Waarom |
|---|---|---|
| `uv` (Homebrew) | 0.13.10 | Installeren van de Spec Kit-CLI |
| `specify-cli` (via `uv tool install`) | 1.4.5 | Spec Kit initialiseren en upgraden |
| `gh` | aanwezig | GitHub CLI |
