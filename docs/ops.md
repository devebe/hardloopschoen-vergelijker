# Ops — Hardloopschoen vergelijker

_Eigenaar: DevOps. Laatst bijgewerkt: 30 november 2026._

Dit document beschrijft hoe de repo, CI, hosting en secrets zijn ingericht, welke grenzen de gratis tiers hebben, en welke stappen nog op een beslissing van de product owner (PO) wachten.

## 1. Wat is ingericht

| Onderdeel | Status | Waar |
|---|---|---|
| Spec Kit 1.4.5 voor Claude Code (shell-scripts, `sh`) | ingericht | `.specify/`, `.claude/skills/speckit-*` |
| Constitution v1.0.1 (verwijst naar brief en ADR's) | ingericht, akkoord PM | `.specify/memory/constitution.md` |
| Feature-specs | map `specs/NNN-naam/` (Spec Kit-standaard, aangemaakt bij de eerste `/speckit-specify`) | `specs/` |
| Issue-templates (taak, bug; lege issues uit) | ingericht | `.github/ISSUE_TEMPLATE/` |
| PR-template met checklist | ingericht | `.github/pull_request_template.md` |
| Labels `role:*`, `type:*`, `status:blocked`, `needs:po-decision` | aangemaakt op GitHub | zie §3 |
| Repo-zichtbaarheid | **openbaar** (ADR-0002, optie 1, geaccepteerd) | zie §4.1 |
| GitHub Project-bord | **nog niet**: aanmaken geweigerd door de rechten van de agent (scope `project`) | zie §5 |
| Ruleset `main-protection` (id 28407468) op `main` | **actief**: PR verplicht, geen force push of delete, 0 approvals, geen bypass. Verplichte checks volgen met CI; squash-only nog toe te passen | zie §6 |
| Automatisch branches verwijderen na merge (`delete_branch_on_merge`) | aan | repo-instelling |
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
| `role:pm`, `role:ux`, `role:frontend`, `role:backend`, `role:devops`, `role:qa` | De rol die het issue **oplost** (de eigenaar). Precies één `role:`-label per issue |
| `type:feature`, `type:bug`, `type:chore`, `type:adr` | Soort werk |
| `status:blocked` | Wacht op een ander Issue of een externe factor |
| `needs:po-decision` | Wacht op een beslissing van de product owner |

Conventie:
- Elk issue heeft **precies één** `role:`-label: de rol die het issue oplost, niet de rol die het vond of meldde.
- Issues die QA vindt, krijgen alleen het `role:`-label van de eigenaar (bijv. `role:frontend`) plus het type (bijv. `type:bug`). Ze krijgen **geen** `role:qa`; `role:qa` is alleen voor werk dat QA zelf uitvoert.

De standaardlabels van GitHub (`bug`, `enhancement`, enz.) zijn blijven staan.

## 4. Gratis plan: beperkingen

### 4.1 Zichtbaarheid, branch protection en rulesets
Het account heeft **GitHub Free**. Rulesets en branch protection zijn op GitHub Free alleen beschikbaar voor **openbare** repo's. Daarom is volgens **ADR-0002 (geaccepteerd, optie 1)** de repo **openbaar** gemaakt. De opties uit de ADR, met dezelfde nummering:

1. **Repo openbaar maken** (gekozen): rulesets gratis, Actions op standaard-runners gratis. Vereist dat er nooit secrets of persoonsgegevens in de repo of de git-historie staan (dat is al de regel).
2. Privé houden met GitHub Pro: kost geld, botst met €0.
3. Privé houden zonder branch protection: geen technische bescherming, beperkte Actions-minuten.

Op `main` staat nu de ruleset `main-protection` (zie §6).

**Wat de ruleset níet afdwingt: "agents mergen nooit".** De ruleset vraagt 0 approvals en de agents werken onder het GitHub-account van de PO. Technisch kan een agent dus een PR mergen die aan de regels voldoet (en straks: met groene checks). Dat agents nooit mergen, berust op de agentinstructies (`.claude/agents/`), de constitution (principe VIII) en de werkwijze (`docs/TEAM.md`), niet op een technische blokkade. Wat de ruleset wél afdwingt: geen directe pushes, geen force push en geen verwijderen van `main`, en (zodra CI bestaat) groene verplichte checks vóór een merge. Een technische scheiding zou een apart account of een GitHub App voor de agents vereisen, met 1 verplichte approval door de PO; dat is een eventuele latere beslissing (PM/PO).

### 4.2 GitHub Actions
De repo is openbaar, dus GitHub Actions op **standaard GitHub-hosted runners is gratis en onbeperkt** in minuten (gecontroleerd op 30-11-2026 in de GitHub-documentatie, "GitHub Actions billing"). Het inbegrepen tegoed van $12 per maand (≈ 2.000 Linux-minuten) uit GitHub Free gold alleen voor privé-repo's en is voor ons niet meer van toepassing.

| | Openbare repo (onze situatie) |
|---|---|
| Rekentijd | Gratis op standaard-runners (Linux, Windows, macOS). Grotere ("larger") runners zijn betaald: niet gebruiken. |
| Artifact-opslag | Gratis |
| Cache | 10 GB per repo |

Maatregelen die we toch nemen (snelle feedback, zuinig gebruik, en een run die bij hangen echt faalt): alleen Linux-runners, caching van dependencies, `concurrency` met `cancel-in-progress` voor PR-workflows, `timeout-minutes` op elke job, en geen betaalmethode koppelen zonder akkoord van de PO.

### 4.3 Gratis database (volgt in de stack-ADR)
Gratis databasetiers (bijv. Supabase Free) pauzeren een project na een periode zonder activiteit. Als de database gepauzeerd is, werkt de zoekfunctie niet. Verwachting: de dagelijkse scraper schrijft elke dag en houdt de database actief. DevOps verifieert in de stack-ADR de actuele limieten en de pauzeerregel, de EU-regio, het voorkomen van lock-in (standaard Postgres) en een vangnet voor de zoekbalk (bijv. een statische fallback-index).

## 5. GitHub Project-bord (nog aan te maken)

Het bord bestaat nog niet: het aanmaken werd geweigerd door de rechten van de agent. De `gh`-token mist de scope `project`, en die kan een agent niet zelf toevoegen (er moet in de browser worden ingelogd). Het bord van een openbare repo mag openbaar zijn; zet geen persoonsgegevens of interne notities in items.

**Stap 1: scope toevoegen** (de PO, eenmalig, opent de browser):
```bash
gh auth refresh -h github.com -s project
gh project list --owner devebe   # moet nu werken
```

**Stap 2: bord aanmaken, openbaar maken en koppelen** (de PO, of DevOps na akkoord van de PO):
```bash
OWNER=devebe
REPO=devebe/hardloopschoen-vergelijker

# Bord aanmaken en het nummer onthouden
NUM=$(gh project create --owner "$OWNER" --title "Hardloopschoen vergelijker – MVP" --format json --jq '.number')
echo "Projectnummer: $NUM"

# Bord openbaar maken (de repo is openbaar, zie ADR-0002)
gh project edit "$NUM" --owner "$OWNER" --visibility PUBLIC

# Bord aan de repo koppelen
gh project link "$NUM" --owner "$OWNER" --repo "$REPO"
```

**Stap 3: Status-kolommen instellen** (Backlog, Ready, In progress, In review, Done):
```bash
# ID's van het bord en het Status-veld ophalen
PROJECT_ID=$(gh project view "$NUM" --owner "$OWNER" --format json --jq '.id')
STATUS_FIELD_ID=$(gh project field-list "$NUM" --owner "$OWNER" --format json \
  --jq '.fields[] | select(.name=="Status") | .id')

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
```

Een apart Rol-veld is niet nodig: filter het bord op de `role:`-labels (bijv. `label:role:frontend`).

**Stap 4: bestaande items toevoegen** (de auto-add-workflow uit stap 5 pakt alleen nieuwe of gewijzigde items op):
```bash
# Option-ID's van het Status-veld ophalen (na stap 3; de ID's veranderen als de opties opnieuw worden gezet)
STATUS_FIELD_ID=$(gh project field-list "$NUM" --owner "$OWNER" --format json \
  --jq '.fields[] | select(.name=="Status") | .id')
BACKLOG_ID=$(gh project field-list "$NUM" --owner "$OWNER" --format json \
  --jq '.fields[] | select(.name=="Status") | .options[] | select(.name=="Backlog") | .id')
IN_REVIEW_ID=$(gh project field-list "$NUM" --owner "$OWNER" --format json \
  --jq '.fields[] | select(.name=="Status") | .options[] | select(.name=="In review") | .id')

# Open issues toevoegen en op Backlog zetten
for URL in $(gh issue list -R "$REPO" --state open --json url --jq '.[].url'); do
  ITEM_ID=$(gh project item-add "$NUM" --owner "$OWNER" --url "$URL" --format json --jq '.id')
  gh project item-edit --id "$ITEM_ID" --project-id "$PROJECT_ID" \
    --field-id "$STATUS_FIELD_ID" --single-select-option-id "$BACKLOG_ID"
done

# Open PR's toevoegen en op In review zetten
for URL in $(gh pr list -R "$REPO" --state open --json url --jq '.[].url'); do
  ITEM_ID=$(gh project item-add "$NUM" --owner "$OWNER" --url "$URL" --format json --jq '.id')
  gh project item-edit --id "$ITEM_ID" --project-id "$PROJECT_ID" \
    --field-id "$STATUS_FIELD_ID" --single-select-option-id "$IN_REVIEW_ID"
done

# Controleren
gh project item-list "$NUM" --owner "$OWNER" --format json --jq '.items[] | {title, status}'
```

**Stap 5: ingebouwde workflows aanzetten** (alleen via de web-UI). Klikpad: GitHub → profiel `devebe` → **Projects** → "Hardloopschoen vergelijker – MVP" → `...` (rechtsboven) → **Workflows**. Per workflow: kiezen in de lijst links → **Edit** → instellen → **Save and turn on workflow**.

| Workflow | Instelling |
|---|---|
| **Auto-add to project** | Repository (aparte dropdown): `devebe/hardloopschoen-vergelijker`. Filter: `is:issue,pr is:open` |
| **Item added to project** | When: issue en pull request. Set: Status → **Backlog** |
| **Item closed** | When: issue en pull request. Set: Status → **Done** |
| **Pull request merged** | Set: Status → **Done** |

Let op: het gratis plan staat **1 auto-add-workflow per project** toe. Daarom één filter voor issues én PR's (`is:issue,pr`). Een nieuwe PR komt via auto-add op Backlog; zet hem bij het openen handmatig of met `item-edit` (zie stap 4) op **In review**.

## 6. Ruleset op `main`

### 6.1 Huidige staat
Volgens ADR-0002 is de ruleset ingericht. Controleren:

```bash
gh api repos/devebe/hardloopschoen-vergelijker/rulesets/28407468 \
  --jq '{id, name, enforcement, conditions, bypass_actors, rules}'
```

| Eigenschap | Waarde |
|---|---|
| Naam / id | `main-protection` / **28407468** |
| Doel | branch `~DEFAULT_BRANCH` (`main`), `enforcement: active` |
| Regels | `deletion` (geen verwijderen), `non_fast_forward` (geen force push), `pull_request` met 0 verplichte approvals |
| Bypass actors | geen (geldt ook voor de admin/PO-account) |
| `allowed_merge_methods` | `["merge","squash","rebase"]` (door GitHub ingevuld) |
| `required_status_checks` | nog niet: volgt zodra CI bestaat (stap B) |

Repo-instellingen: `delete_branch_on_merge=true`. Merge commit, squash en rebase staan op repo-niveau nog aan.

0 approvals: de PO werkt solo en merget zijn eigen PR's; QA-goedkeuring loopt via de PR-checklist. Zie §4.1 voor wat dit wel en niet afdwingt.

### 6.2 Stap A (gewenst, nog toe te passen): alleen squash-merge
**PM-besluit (detail binnen ADR-0002):** alleen squash-merge, zodat elke PR één commit op `main` wordt. Dit wordt toegepast door de PO of in een aparte, geautoriseerde stap; het is in deze repo **nog niet** doorgevoerd.

```bash
REPO=devebe/hardloopschoen-vergelijker
RULESET_ID=28407468
TMP=$(mktemp -d)

# 1. Huidige ruleset ophalen en alleen de velden houden die PUT accepteert
gh api "repos/$REPO/rulesets/$RULESET_ID" \
  | jq '{name, target, enforcement, conditions, bypass_actors, rules}' > "$TMP/ruleset.json"

# 2. Merge-methodes in de pull_request-regel beperken tot squash
jq '.rules |= map(if .type == "pull_request"
                  then .parameters.allowed_merge_methods = ["squash"]
                  else . end)' "$TMP/ruleset.json" > "$TMP/ruleset-new.json"

# 3. Verschil bekijken en daarna toepassen op het vaste id
diff <(jq -S . "$TMP/ruleset.json") <(jq -S . "$TMP/ruleset-new.json")
gh api -X PUT "repos/$REPO/rulesets/$RULESET_ID" \
  -H "Accept: application/vnd.github+json" --input "$TMP/ruleset-new.json"

# 4. Op repo-niveau alleen squash toestaan (zodat de merge-knop klopt met de ruleset)
gh repo edit "$REPO" --enable-merge-commit=false --enable-rebase-merge=false --enable-squash-merge

# Controleren
gh api "repos/$REPO/rulesets/$RULESET_ID" \
  --jq '.rules[] | select(.type=="pull_request") | .parameters.allowed_merge_methods'
gh repo view "$REPO" --json mergeCommitAllowed,rebaseMergeAllowed,squashMergeAllowed
```

### 6.3 Stap B (zodra CI bestaat): verplichte status checks toevoegen
**Pas uitvoeren nadat de CI-workflows minstens één keer op een PR hebben gedraaid.** Pas dan zijn de check-namen bekend en kiesbaar; een verplichte check die nooit rapporteert, blokkeert elke merge. De `context` is de **jobnaam** zoals die in de PR-checks staat (onderstaande namen zijn een voorbeeld; ze worden vastgelegd in de CI-PR). Controleer de namen eerst op die PR:

```bash
gh pr checks <PR-NUMMER> -R devebe/hardloopschoen-vergelijker
```

Daarna (zelfstandig: haalt de actuele ruleset op, laat de andere regels ongemoeid en kan veilig opnieuw draaien):

```bash
REPO=devebe/hardloopschoen-vergelijker
RULESET_ID=28407468
TMP=$(mktemp -d)

# 1. Huidige ruleset ophalen en alleen de velden houden die PUT accepteert
gh api "repos/$REPO/rulesets/$RULESET_ID" \
  | jq '{name, target, enforcement, conditions, bypass_actors, rules}' > "$TMP/ruleset.json"

# 2. Een eventuele bestaande required_status_checks-regel vervangen door de nieuwe
jq '.rules |= (map(select(.type != "required_status_checks")) + [{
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
    }])' "$TMP/ruleset.json" > "$TMP/ruleset-new.json"

# 3. Verschil bekijken en daarna toepassen op het vaste id
diff <(jq -S . "$TMP/ruleset.json") <(jq -S . "$TMP/ruleset-new.json")
gh api -X PUT "repos/$REPO/rulesets/$RULESET_ID" \
  -H "Accept: application/vnd.github+json" --input "$TMP/ruleset-new.json"

# Controleren
gh api "repos/$REPO/rulesets/$RULESET_ID" --jq '.rules[] | .type'
```

Terugdraaien van alleen de checks: dezelfde stappen, met in stap 2 `jq '.rules |= map(select(.type != "required_status_checks"))'`. De hele ruleset uitschakelen (niet verwijderen) kan met `enforcement` op `"disabled"`; dat doet alleen de PO.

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
