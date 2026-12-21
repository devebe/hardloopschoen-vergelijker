# Spike: dagelijkse data-PR, builds en domein (december 2026)

_Uitgevoerd door DevOps op 21 december 2026, als input voor ADR-0009 (concept). Alleen onderzoek: er is niets ingesteld of gewijzigd._

## Aanleiding (besluiten van de PO, niet opnieuw afgewogen)
1. Geen database in de MVP. Supabase (ADR-0006, keuze 3) vervalt. De dagelijkse scraper schrijft genormaliseerde bestanden in `data/` (append-only). Astro bouwt daaruit de site en een zoekindex.
2. Domein `comparun.devebe.nl` als custom domain op Cloudflare Pages, in het bestaande Cloudflare-account van de PO. Previews blijven op `*.pages.dev`.
3. Alles via een PR, ook de dagelijkse data. **Geen bypass** op de ruleset `main-protection`.

## Huidige staat (gelezen op 21-12-2026 met `gh api`)

| Instelling | Waarde | Gevolg voor de data-PR |
|---|---|---|
| Ruleset `main-protection` (id 28407468) | `deletion`, `non_fast_forward`, `pull_request` | PR verplicht, geen force push op `main` |
| `required_approving_review_count` | **0** | Er is geen review nodig. De bot hoeft niets goed te keuren |
| `allowed_merge_methods` | `["squash"]` | Auto-merge moet met squash. Al toegepast (ops.md §6.1/6.2 is hier verouderd) |
| `required_status_checks` | **geen** | Moet erbij vóór auto-merge aan gaat (zie §1.4) |
| `bypass_actors` | geen | Blijft zo |
| Repo: `allow_auto_merge` | **false** | Moet aan |
| Repo: `allow_squash_merge` / merge / rebase | true / false / false | Klopt |
| Repo: `delete_branch_on_merge` | true | De data-branch verdwijnt na de merge vanzelf |
| Actions: `default_workflow_permissions` | `read` | Goed, blijft zo |
| Actions: `can_approve_pull_request_reviews` ("Allow GitHub Actions to create and approve pull requests") | false | Blijft uit; is met een App niet nodig |
| `.github/workflows/` | bestaat nog niet | CI en scraper moeten nog gebouwd worden |

---

## 1. Dagelijkse data-PR met auto-merge

### 1.1 Het probleem met `GITHUB_TOKEN`
Acties met de standaard `GITHUB_TOKEN` starten geen nieuwe workflow-runs. Sinds kort is er één uitzondering: maakt of werkt een workflow met `GITHUB_TOKEN` een PR bij, dan ontstaan de `pull_request`-runs **in de status "approval-required"**. Iemand met schrijfrechten moet dan op **Approve workflows to run** klikken. GitHub raadt voor runs zonder goedkeuring een GitHub App-token of een PAT aan.
Bron: https://docs.github.com/en/actions/concepts/security/github_token (gecontroleerd 21-12-2026).

Met `GITHUB_TOKEN` moet de PO dus elke dag klikken. Dat is geen automatische flow.

### 1.2 Opties

| | Optie | Veiligheid (scope, verloop, bij lekken) | Eenvoud voor de PO | PO moet aanmaken |
|---|---|---|---|---|
| a | **Eigen GitHub App** ("Only on this account", alleen op deze repo), rechten *Contents: write* en *Pull requests: write* (plus verplicht *Metadata: read*). Token per run via `actions/create-github-app-token@v3` | Token geldt **1 uur**. Eigen identiteit (`<app>[bot]`), los van de PO. Geen recht *Workflows*: de App kan `.github/workflows/` niet wijzigen. Private key verloopt niet; intrekken = sleutel verwijderen in de App-instellingen. Bij lekken: iemand kan branches pushen en PR's openen in deze ene repo, niet op `main` (ruleset) | Eenmalig ~15 min. Daarna geen onderhoud | App, private key, installatie, secret |
| b | **Fine-grained PAT** van de PO, alleen deze repo, dezelfde twee rechten | Handelt **als de PO**. Alles in de geschiedenis lijkt door de PO gedaan. Verloopt na max. 366 dagen (of nooit, afgeraden). Bij lekken: dezelfde scope, maar onder de naam van de PO | Eenmalig ~5 min, maar jaarlijks vernieuwen. Verloopt hij, dan faalt de run (wel e-mail) | Token en secret |
| c1 | `GITHUB_TOKEN` + PO keurt de runs elke dag goed | Veiligst (geen extra sleutel) | **Elke dag een klik**. Botst met "merget vanzelf". Vraagt ook "Allow GitHub Actions to create and approve pull requests" aan | Niets |
| c2 | `GITHUB_TOKEN` + `workflow_dispatch` van de CI op de data-branch (dispatch start wél een run) | Geen extra sleutel | Fragiel: checks moeten dezelfde naam hebben als de verplichte checks, de PR-runs blijven op "approval-required" staan. Niet geverifieerd hoe GitHub die wachtende runs telt bij verplichte checks | Niets, maar de repo-instelling hierboven moet aan |
| c3 | Checks in de scraper-workflow zelf draaien en als commit-status zetten | Wie de data maakt, keurt ze ook goed. De verplichte checks moeten dan "any source" accepteren | Dubbel onderhoud van CI (build, Playwright, Lighthouse) | Niets |

Bronnen (gecontroleerd 21-12-2026):
- App-token verloopt na 1 uur: https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/generating-an-installation-access-token-for-a-github-app
- Private keys verlopen niet, max. 25, intrekken door te verwijderen: https://docs.github.com/en/apps/creating-github-apps/authenticating-with-a-github-app/managing-private-keys-for-github-apps
- `create-github-app-token`: Client ID als variabele, private key als secret; OIDC zonder private key kan alleen voor een App **van een organisatie** (niet voor ons persoonlijke account): https://github.com/actions/create-github-app-token (README, branch `main`)
- Apart recht *Workflows* nodig om `.github/workflows/` te wijzigen: https://docs.github.com/en/apps/creating-github-apps/registering-a-github-app/choosing-permissions-for-a-github-app
- "Only on this account", webhook uit te zetten: https://docs.github.com/en/apps/creating-github-apps/registering-a-github-app/registering-a-github-app
- Fine-grained PAT, verloop 1–366 dagen of geen: https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens

### 1.3 Auto-merge en verplichte checks
- Auto-merge merget een PR zodra alle verplichte reviews en checks slagen. **"Allow auto-merge" moet aan** in de repo (Settings → General → Pull Requests). Nu staat hij uit.
- Iedereen met schrijfrechten kan auto-merge aanzetten. De App heeft schrijfrechten, dus `gh pr merge --auto --squash` met het App-token werkt.
- Auto-merge kan alleen aan op een PR die **nog niet direct** te mergen is, bijvoorbeeld omdat verplichte checks nog lopen.
- Pusht iemand zonder schrijfrechten naar de branch, dan gaat auto-merge uit. De App en de PO hebben schrijfrechten.
- Met "strict" checks (branch moet bij zijn met `main`) wacht een data-PR als er intussen een andere PR is gemerged. De volgende dagelijkse run zet de branch weer bij (zie §2). Vertraging: max. ~1 dag.

Bronnen (gecontroleerd 21-12-2026):
- https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/incorporating-changes-from-a-pull-request/automatically-merging-a-pull-request
- https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-auto-merge-for-pull-requests-in-your-repository
- Strict/loose checks, bron van een check beperken tot een App: https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets

### 1.4 Review en goedkeuring
- De ruleset vraagt **0 approvals**. Een review is dus niet nodig. De App hoeft de PR niet goed te keuren.
- Kan dat wel? Nee: een PR-auteur kan zijn eigen PR niet goedkeuren (https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/approving-a-pull-request-with-required-reviews, gecontroleerd 21-12-2026).
- De instelling `require_extra_approval_for_unattributed_changes` geldt alleen voor Copilot en heeft geen effect bij 0 approvals (bron: rulesets-pagina hierboven).
- Gaat de PO later 1 approval verplichten, dan blokkeert dat de data-PR. De veiligste oplossing zonder bypass is dan: de PO keurt de data-PR goed. Een tweede bot die goedkeurt, is schijnveiligheid. Dat is een latere beslissing.

**Belangrijk risico zonder review:** de checks zijn de enige poort. Iemand met de App-sleutel kan een PR openen die ook code wijzigt, en die merget vanzelf als de checks slagen. Maatregelen:
1. **Scope-check** als verplichte check: faalt als een PR van de App iets buiten de eigen data-paden wijzigt. De logica staat **inline in de workflow-YAML**, niet in een script. De App kan workflows niet wijzigen, dus ook deze check niet.
2. Private key als **environment-secret** in een environment `data-bot` met deployment branch `main`. Alleen workflows op `main` krijgen de sleutel, geen PR-branches. Environments zijn gratis voor openbare repo's op GitHub Free (https://docs.github.com/en/actions/how-tos/deploy/configure-and-manage-deployments/manage-environments, gecontroleerd 21-12-2026).
3. Scrapen en pushen in **aparte jobs**. Job 1 scrapet met een `GITHUB_TOKEN` met alleen leesrecht en geeft de bestanden door als artifact. Job 2 maakt pas dan het App-token aan. Zo kan code in de scraper (of een npm-pakket) nooit bij het token.
4. Verplichte checks met als bron alleen de GitHub Actions-app. De App heeft geen recht *Checks* of *Statuses*, dus kan zelf geen groene status zetten. Het id van de GitHub Actions-app (15368) is niet geverifieerd; controleren bij het inrichten.
5. **Kill switch**: repository-variabele `DATA_PR_ENABLED`. Staat die niet op `true`, dan maakt de workflow geen PR.
6. **Volgorde-guard**: de workflow controleert eerst of `main` verplichte checks heeft (`GET /repos/{owner}/{repo}/rules/branches/main`). Zo niet, dan zet hij **geen** auto-merge aan en faalt. Anders zou `--auto` op een PR zonder verplichte checks direct mergen.

### 1.5 Aanbeveling
**Optie a: een eigen GitHub App**, met de maatregelen uit §1.4. Redenen: kortlevende tokens, een eigen identiteit in de geschiedenis (de PO "merget" niet ongemerkt), geen jaarlijks vernieuwen en geen toegang tot workflows. De PO maakt de App eenmalig aan (zie §7). De PAT (b) is de reserve als de App niet lukt.

**Open punt voor de PM:** auto-merge door een bot wijkt af van constitution principe VIII ("De product owner merget. Agents mergen nooit.") en TEAM.md. De PO heeft dit besloten, maar de tekst moet een uitzondering krijgen voor de dagelijkse data-PR.

---

## 2. PR-lijst niet laten vollopen

### 2.1 Keuze: één vaste branch `data/daily`, één open PR
| | Eén vaste branch, PR wordt bijgewerkt | Elke dag een nieuwe PR, oude sluiten |
|---|---|---|
| Open PR's | Max. 1 | Max. 1, maar elke dag een gesloten PR erbij |
| Waarnemingen van een gefaalde dag | Blijven op de branch en gaan mee met de volgende merge | Gaan verloren bij het sluiten, tenzij je ze overzet |
| Ruis in de PR-lijst | 1 gemergde PR per geslaagde dag | 1 PR per dag, ook bij fouten |
| Complexiteit | Laag | Hoger (zoeken, sluiten, data overzetten) |

**Aanbeveling: één vaste branch `data/daily`.** Na een merge verwijdert GitHub de branch (`delete_branch_on_merge`). De volgende run maakt hem opnieuw vanaf `main`. Zo ontstaat per geslaagde dag één gemergde PR. Filter de lijst met een label (voorstel: `data:daily`, nieuw label, besluit PM) of op auteur `<app>[bot]`.

### 2.2 Werking per dag
1. Bestaat `data/daily` niet: nieuwe branch vanaf `main`.
2. Bestaat hij wel (de PR van gisteren is niet gemerged): de branch ophalen en op de nieuwste `main` zetten (rebase). Force push op `data/daily` mag; de ruleset beschermt alleen `main`.
3. De nieuwe waarnemingen van vandaag toevoegen als nieuwe bestanden of regels. **De waarnemingen stapelen op**: niets gaat verloren.
4. Pushen met het App-token. PR openen als die nog niet bestaat, anders titel en beschrijving bijwerken (welke dagen erin zitten).
5. Auto-merge (squash) aanzetten. De titel van de PR wordt de commit op `main`. De titel mag **nooit** met `[skip ci]` of `[CI Skip]` beginnen: dan slaan GitHub Actions en Cloudflare Pages die commit over.

Faalt een dag door slechte data, dan blijft die in de PR. Backend corrigeert dan met een commit op `data/daily` of verwijdert het bestand van die dag. De volgende dag draait gewoon door.

### 2.3 Conflicten met handmatige invoer
- De scraper schrijft **alleen in eigen paden** (bijv. `data/observations/**`). Handmatige invoer (fabrikantwaarden, A3.4) staat in **andere bestanden** (bijv. `data/manual/**`). De scraper wijzigt die nooit.
- Twee branches die allebei regels toevoegen aan het einde van hetzelfde bestand, geven in git een conflict. Daarom liever nieuwe bestanden per run of per bron per maand dan één groot bestand. Het formaat beslist backend (spike in dezelfde map).
- Afgeleide bestanden (likeness, zoekindex) **niet committen**. Astro maakt ze tijdens de build. Dat scheelt conflicten en groei van de repo.
- Lukt de rebase toch niet: de workflow faalt met een duidelijke samenvatting (`$GITHUB_STEP_SUMMARY`). Backend lost het op.

### 2.4 `concurrency`
- Scraper-workflow: `concurrency: { group: data-daily, cancel-in-progress: false }`. Een tweede run (bijv. handmatig via `workflow_dispatch`) wacht en breekt de lopende run niet af.
- CI op PR's: `group: ci-${{ github.ref }}`, `cancel-in-progress: true`.
- `timeout-minutes` op elke job.

Bron: https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency (gecontroleerd 21-12-2026).

---

## 3. Falende datakwaliteitscheck

### 3.1 Gedrag
- De datakwaliteitscheck is een **verplichte check**. Faalt hij, dan merget auto-merge niet. De PR blijft open en wordt de volgende dag bijgewerkt.
- Productie bouwt alleen vanaf `main`. **De site blijft op de vorige data draaien.**
- Is er toch slechte data gemerged: in Cloudflare Pages met één klik terug naar een vorige productie-deploy (rollback, binnen 30 dagen of de laatste 100 deploys). Bron: https://developers.cloudflare.com/pages/configuration/rollbacks/ (gecontroleerd 21-12-2026).

**Let op:** een verplichte check moet op **elke** PR rapporteren. Een workflow die door een `paths`-filter wordt overgeslagen, laat de check op "Pending" staan en blokkeert elke merge. Daarom: de job draait altijd en slaagt meteen als `data/` niet gewijzigd is. Bron: https://docs.github.com/en/actions/how-tos/manage-workflow-runs/skip-workflow-runs (gecontroleerd 21-12-2026).

### 3.2 Melding aan de PO: de standaard e-mail volstaat niet vanzelf
GitHub mailt over runs **die jij zelf hebt gestart**. De CI-runs op de data-PR worden gestart door de App, niet door de PO. **De PO krijgt van die runs dus geen e-mail.** Voor geplande workflows (`schedule`) gaat de e-mail naar wie de workflow heeft gemaakt of de cron als laatste heeft gewijzigd. Bron: https://docs.github.com/en/actions/concepts/workflows-and-actions/notifications-for-workflow-runs (gecontroleerd 21-12-2026).

Oplossing, simpel en zonder extra dienst:
1. De **geplande** scraper-workflow wacht na het openen van de PR op de verplichte checks (`gh pr checks --required --watch`, met `timeout-minutes`). Falen ze, dan **faalt de geplande run** met een samenvatting. Die e-mail komt wel bij de PO, want de agents committen onder het account van de PO.
2. **Issue na 3 dagen op rij rood**, met `GITHUB_TOKEN` (`issues: write`). Eén Issue met label (bijv. `role:backend`, `type:bug`). Volgende dagen een reactie in hetzelfde Issue, geen nieuw Issue. Na een geslaagde merge sluit de workflow het Issue. Een Issue geeft ook een melding aan wie de repo volgt (de PO). Dat is een tweede kanaal, los van de Actions-e-mail.
3. **Versheidscheck** in dezelfde geplande workflow: faalt als de laatste commit op `main` in de data-paden ouder is dan 36 uur.

### 3.3 Het 60-dagen-uitschakelen van `schedule`
- In een openbare repo schakelt GitHub geplande workflows uit na **60 dagen zonder repo-activiteit**. Bron: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows (sectie `schedule`, gecontroleerd 21-12-2026).
- Een dagelijkse merge is een commit op `main`. Dat is repo-activiteit. Zolang de data-PR's mergen, blijft de planning aan.
- Of alleen pushes naar `data/daily` (zonder merge) ook tellen: **niet geverifieerd**. GitHub definieert "repository activity" niet precies.
- Vangnet: na 3 rode dagen is er al een Issue. De PO grijpt dus ruim vóór 60 dagen in. In `docs/ops.md` komt hoe je een workflow weer aanzet (Actions → workflow → **Enable workflow**). Let op: daarna gaan de e-mails naar wie hem weer aanzette.
- Planning niet op het hele uur (bijv. `17 3 * * *`). Op het hele uur is het druk en kan een run vertraagd of zelfs overgeslagen worden (zelfde bron).

---

## 4. Builds en Cloudflare Pages

### 4.1 Gedrag van de Git-integratie
| Vraag | Antwoord | Bron (gecontroleerd 21-12-2026) |
|---|---|---|
| Bouwt Pages na een merge op `main`? | **Ja.** Elke push naar de productiebranch start een build en deploy | https://developers.cloudflare.com/pages/platform/limits/ ("Each time you push new code...") en https://developers.cloudflare.com/pages/configuration/branch-build-controls/ |
| Deploy-hook nog nodig? | **Nee.** De data komt via een merge op `main`; dat is een push. De deploy-hook uit ADR-0006 vervalt | idem |
| Ook als de App merget? | Volgt uit "elke push"; Pages reageert op de push van GitHub, niet op Actions. **Niet apart getest** | — |
| Preview voor elke PR en elke update? | **Ja**, standaard voor elke push naar elke niet-productiebranch. De URL blijft bijgewerkt. Niet voor PR's uit forks | https://developers.cloudflare.com/pages/configuration/git-integration/github-integration/ |
| Previews uitzetten voor de data-branch? | **Ja**: Settings → Build → Branch control → Preview branch → **Custom branches**: include `*`, exclude `data/*` | https://developers.cloudflare.com/pages/configuration/branch-build-controls/ |
| Builds overslaan voor docs-wijzigingen? | **Ja**: Settings → Build → **Build watch paths**. Bijv. exclude `docs/*`, `.claude/*`, `.specify/*`, `specs/*`. Let op: bij 0 wijzigingen, 3000+ bestanden of 20+ commits in één push bouwt Pages altijd | https://developers.cloudflare.com/pages/configuration/build-watch-paths/ |
| Overslaan via commitbericht | `[CI Skip]`, `[Skip CI]`, `[CF-Pages-Skip]` als begin. **Niet gebruiken** voor de data-PR: `[skip ci]` slaat ook GitHub Actions over | GitHub-integratiepagina hierboven; https://docs.github.com/en/actions/how-tos/manage-workflow-runs/skip-workflow-runs |
| Wordt de check van Pages zichtbaar in de PR? | Ja (check run). Bij een overgeslagen build verschijnt hij niet. **Maak hem dus geen verplichte check** | GitHub-integratiepagina |

### 4.2 Limieten (Free)
| Limiet | Waarde | Bron (gecontroleerd 21-12-2026) |
|---|---|---|
| Builds per maand | 500 | https://developers.cloudflare.com/pages/platform/limits/ |
| Gelijktijdige builds | **1** (ADR-0006 noemde 5; dat is veranderd). "Counted per account" | idem |
| Build-time-out | 20 minuten | idem |
| Bewaren van deploys | 30 dagen, of de laatste 100, plus de huidige productie | idem |
| Bestanden per site | 20.000 | idem |
| `_headers` | max. 100 regels | idem |

Of de 500 builds **per account** gelden: de limietenpagina zegt dat expliciet alleen voor gelijktijdige builds. Voor het maandtotaal: **niet geverifieerd**. Ga uit van per account. **Risico:** het account van de PO wordt gedeeld met eventuele andere projecten. Die gebruiken dezelfde 500 builds en dezelfde ene buildplek (builds wachten op elkaar).

### 4.3 Verbruik per maand (schatting)
Aannames: 30 data-merges; in de bouwfase 40 code-PR's per maand met gemiddeld 4 pushes; 20 docs-PR's met 2 pushes. Tot nu toe raakten alle 20 PR's alleen `docs/`, `.claude/` of `.specify/`.

| Bron van builds | Zonder maatregelen | Met branch control + watch paths |
|---|---|---|
| Productie na data-merge | 30 | 30 |
| Preview data-PR (1–2 pushes per dag) | 30–60 | **0** |
| Code-PR's: previews | 160 | 160 |
| Code-PR's: productie na merge | 40 | 40 |
| Docs-PR's: previews + productie | 40 + 20 = 60 | **0** |
| **Totaal** | **320–350** | **~230** |
| Piek (60 code-PR's × 6 pushes) | ~500+ | ~450 |

Conclusie: met de maatregelen ruim binnen 500 in een normale maand. In een drukke maand kom je dichtbij. Dan eerst minder pushes per PR (lokaal bundelen). `docs/ops.md` houdt het verbruik bij (Cloudflare-dashboard → Workers & Pages → project → Deployments).

### 4.4 Is een preview van de data-PR nodig?
**Nee.** De PO bekijkt alleen UI-PR's via de preview. De data-PR heeft geen UI-wijziging. CI in GitHub Actions bouwt de site zelf en draait Playwright, axe en Lighthouse tegen die lokale build (met de data uit de PR). Dat is gratis en onbeperkt in een openbare repo (ops.md §4.2).

Gevolg voor ADR-0006: de eis "Zoekresultaat ≤ 500 ms, Playwright-test op de preview" wordt een test tegen de lokale build in CI. Zoeken gebeurt nu in de browser.

### 4.5 Alternatief: bouwen in Actions en uploaden met Wrangler (Direct Upload)
| | Git-integratie (aanbevolen) | Direct Upload met `wrangler pages deploy` |
|---|---|---|
| Wie bouwt | Cloudflare | GitHub Actions |
| Telt mee voor 500 builds | Ja | **Niet geverifieerd.** De limietenpagina koppelt "builds" aan pushes naar Git; Direct Upload wordt daar niet genoemd |
| Secrets | Geen | `CLOUDFLARE_API_TOKEN` (Pages: Edit, account-breed) en `CLOUDFLARE_ACCOUNT_ID` in GitHub |
| Preview-URL in de PR | Automatisch | Zelf regelen |
| Omkeerbaar | — | Een Direct Upload-project kan **niet** naar Git-integratie. In een Git-project kan wel af en toe met Wrangler worden gedeployd |

Bron: https://developers.cloudflare.com/pages/get-started/direct-upload/ en https://developers.cloudflare.com/pages/how-to/use-direct-upload-with-continuous-integration/ (gecontroleerd 21-12-2026).

### 4.6 Aanbeveling
**Git-integratie**, productie vanaf `main`, **geen deploy-hook**. Branch control: previews voor alles behalve `data/*`. Build watch paths: docs en agent-configuratie uitsluiten. Direct Upload alleen als terugval als builds opraken, en dan na akkoord van de PO (extra secret met account-brede rechten).

---

## 5. Custom domain `comparun.devebe.nl`

### 5.1 Stappen
1. Cloudflare-dashboard → **Workers & Pages** → het Pages-project → **Custom domains** → **Set up a custom domain**.
2. `comparun.devebe.nl` invullen → **Continue**.
3. De zone `devebe.nl` staat in hetzelfde account. Cloudflare maakt dan na bevestiging **zelf** het DNS-record aan:

| Type | Naam | Inhoud |
|---|---|---|
| `CNAME` | `comparun` | `<project>.pages.dev` |

4. Wachten tot het domein op **Active** staat. Het domein kan al gekoppeld worden vóór de eerste deploy, maar toont pas iets na een productie-deploy.
5. **Niet** eerst zelf het CNAME-record aanmaken: zonder koppeling in Pages geeft dat fout 522.
6. Zijn er CAA-records op `devebe.nl`, dan moeten die Cloudflare's certificaatuitgevers toestaan.

Bron: https://developers.cloudflare.com/pages/configuration/custom-domains/ (gecontroleerd 21-12-2026).

### 5.2 HTTPS en kosten
- Het certificaat regelt Pages. Het minimale TLS-niveau beheert Pages zelf. Dat de uitgifte automatisch en gratis is, volgt uit de CAA-sectie; **niet expliciet op die pagina geverifieerd**.
- Free-plan: 100 custom domains per project (limietenpagina). Geen prijs genoemd. **€0**; het domein zelf heeft de PO al betaald.
- Het CNAME-record is "proxied". Dan gelden ook de instellingen van de zone (WAF, redirects, cache rules). Bot-instellingen van de zone niet te streng zetten.

### 5.3 Niet indexeren buiten het eigen domein
| Adres | Wat gebeurt er | Actie |
|---|---|---|
| Previews `<hash>.<project>.pages.dev` | Pages zet standaard `X-Robots-Tag: noindex` | Geen. Controle: `curl -I <preview-url>` |
| Productie-alias `<project>.pages.dev` | Kopie van de productiesite, **wel** indexeerbaar | In `_headers` (in `web/public/`): `https://<project>.pages.dev/*` met `X-Robots-Tag: noindex`. Absolute URL's werken in `_headers` |
| `comparun.devebe.nl` | Indexeerbaar | Astro `site: https://comparun.devebe.nl`, canonical-links en sitemap op dat domein (frontend) |

Alternatief: de `pages.dev`-alias doorsturen naar het eigen domein met Bulk Redirects (account-niveau). Of dat in het gratis plan zit: **niet geverifieerd**. De `_headers`-regel is genoeg.

Bronnen: https://developers.cloudflare.com/pages/configuration/preview-deployments/ (sectie "Preview indexing by search engines") en https://developers.cloudflare.com/pages/configuration/headers/ (gecontroleerd 21-12-2026).

---

## 6. Wat vervalt en wat komt erbij

### 6.1 Vervalt (ADR-0006 en `docs/ops.md`)
| Onderdeel | Was | Nu |
|---|---|---|
| Supabase-account en -project (Frankfurt) | PO-stap 2 in ADR-0006 | Vervalt (nooit aangemaakt) |
| `SUPABASE_DB_URL` | GitHub-secret | Vervalt |
| `PUBLIC_SUPABASE_URL`, `PUBLIC_SUPABASE_ANON_KEY` | Variabelen in Pages en GitHub | Vervallen |
| RLS (rijbeveiliging) en de functie `search_shoes` | Beveiliging publieke sleutel | Vervalt; zoeken in de browser |
| `CLOUDFLARE_DEPLOY_HOOK` | Build na de scraper | Vervalt; build na de merge |
| Wekelijkse `pg_dump` als artifact | Back-up | Vervalt. De git-geschiedenis is de back-up |
| Pauzerisico (1 week inactief) | Risico in ADR-0006 en ops.md §4.3 | Vervalt. Nieuw risico: data-PR blijft hangen (§3) |
| Migratietests tegen een Postgres-container | CI | Vervalt; in de plaats komt een schema-check op de databestanden |
| "Geen eigen domeinnaam" bij "Wat we uitsluiten" | ADR-0006 | Vervalt; `comparun.devebe.nl` |
| "5 gelijktijdige builds" | ADR-0006 | Correctie: **1** gelijktijdige build op Free |

### 6.2 Komt erbij
| Naam | Soort | Waar | Doel |
|---|---|---|---|
| `DATA_BOT_CLIENT_ID` | variabele (niet geheim) | GitHub, environment `data-bot` | Client ID van de App |
| `DATA_BOT_PRIVATE_KEY` | **secret** | GitHub, environment `data-bot` (alleen `main`) | Token maken voor de data-PR |
| `DATA_PR_ENABLED` | repository-variabele | GitHub | Kill switch van de data-PR |
| Environment `data-bot` | instelling | GitHub → Settings → Environments | Sleutel alleen voor workflows op `main` |
| "Allow auto-merge" | repo-instelling | GitHub → Settings → General | Auto-merge (squash) mogelijk maken |
| `required_status_checks` in `main-protection` | ruleset | ops.md §6.3, met als extra checks `data-quality` en `data-pr-scope` | Merge alleen bij groene checks. **Vóór** auto-merge aan gaat |
| Branch control en build watch paths | Pages-instelling | Cloudflare | Builds sparen |
| Custom domain | Pages-instelling | Cloudflare | `comparun.devebe.nl` |
| `_headers` met `noindex` voor `<project>.pages.dev` | bestand | `web/public/_headers` | Geen dubbele content |
| Label `data:daily` (voorstel) | label | GitHub | Data-PR's filteren |

Niet nodig: "Allow GitHub Actions to create and approve pull requests" (blijft uit), een bypass op de ruleset, Cloudflare-API-tokens in GitHub (alleen bij Direct Upload).

---

## 7. Lijst voor de PO
Volgorde is belangrijk: stap 6 (auto-merge) pas na stap 7 (verplichte checks) en nadat CI bestaat. DevOps geeft per stap het moment aan.

| # | Stap | Waar in de UI | Min. |
|---|---|---|---|
| 1 | **Pages-project koppelen** aan de repo. Bij de GitHub-autorisatie **"Only select repositories"** kiezen en alleen deze repo. Framework Astro; root, build-commando en output geeft DevOps (zodra `web/` bestaat). Productiebranch `main` | Cloudflare → Workers & Pages → Create → Pages → Connect to Git | 10 |
| 2 | **Branch control**: Preview branch → Custom branches, include `*`, exclude `data/*`. **Build watch paths**: include `*`, exclude `docs/*`, `.claude/*`, `.specify/*`, `specs/*` | Pages-project → Settings → Build | 3 |
| 3 | **Custom domain** `comparun.devebe.nl` toevoegen en het voorgestelde DNS-record bevestigen. Wachten tot "Active" | Pages-project → Custom domains → Set up a custom domain | 5 (+ wachten) |
| 4 | **GitHub App aanmaken**: naam bijv. `comparun-data-bot`; Homepage = repo-URL; Webhook **Active uit**; rechten *Contents: Read and write*, *Pull requests: Read and write* (niets anders); "Only on this account". Daarna: Client ID noteren, **Generate a private key** (.pem) | GitHub → Settings → Developer settings → GitHub Apps → New GitHub App | 10 |
| 5 | **App installeren** op alleen deze repo ("Only select repositories") | App-pagina → Install App | 2 |
| 6 | **Environment `data-bot`** aanmaken, Deployment branches → Selected branches → `main`. Secret `DATA_BOT_PRIVATE_KEY` (inhoud van de .pem) en variabele `DATA_BOT_CLIENT_ID` toevoegen. Daarna de .pem van de schijf verwijderen of in een wachtwoordkluis zetten | Repo → Settings → Environments → New environment | 5 |
| 7 | **Verplichte checks** toevoegen aan `main-protection` (DevOps levert het commando; ops.md §6.3) | Repo → Settings → Rules → Rulesets, of via `gh api` | 5 |
| 8 | **Allow auto-merge** aanzetten | Repo → Settings → General → Pull Requests | 1 |
| 9 | Kill switch `DATA_PR_ENABLED=true` zetten zodra de flow getest is | Repo → Settings → Secrets and variables → Actions → Variables | 1 |
| 10 | **Meldingen**: Actions → "Only notify for failed workflows" (e-mail) en de repo volgen (Watch → All activity of minstens Issues) | GitHub → Settings → Notifications; repo → Watch | 2 |

Totaal: ongeveer **45 minuten**, verspreid over twee momenten (Cloudflare nu; App, checks en auto-merge zodra CI en de scraper-workflow klaar zijn).

---

## Open punten voor de PM
1. **Constitution VIII en TEAM.md**: "De product owner merget, agents mergen nooit" krijgt een uitzondering voor de dagelijkse data-PR (bot met auto-merge).
2. **Constitution III**: de zin "schrijft naar de database in de EU" klopt niet meer. De data staat op GitHub (buiten de EU). Openbare productdata, geen persoonsgegevens. Ter bevestiging aan de PO (zoals gevraagd).
3. **ADR-0006**: deploy-hook, Supabase, back-ups, "geen eigen domein" en "5 gelijktijdige builds" worden vervangen of gecorrigeerd door ADR-0009. De test "zoekresultaat ≤ 500 ms op de preview" wordt een test op de lokale build.
4. **ADR-0002** zegt: "Ruwe gescrapete pagina's slaan we op in de database of artefacten, niet in de repo." Database valt weg. Voorstel: ruwe HTML blijft buiten de repo; alleen genormaliseerde kenmerken komen in `data/`.
5. **`docs/ops.md` is verouderd** op twee punten: squash-only is al toegepast (§6.1/6.2), en §4.3 (database) vervalt. Bijwerken na akkoord op ADR-0009.
6. **Nieuw label** `data:daily` (voorstel).
7. **Bestandsindeling `data/`**: afstemmen met de backend-spike. Infra-eisen: scraper schrijft alleen in eigen paden, geen afgeleide bestanden committen, liever nieuwe bestanden dan regels aan één groot bestand.

## Niet geverifieerd
- Of de 500 builds per maand per account gelden (alleen gelijktijdige builds staan er expliciet als "per account").
- Of Direct Upload (Wrangler) meetelt voor de 500 builds.
- Of Pages bouwt na een merge door een GitHub App (volgt uit "elke push", niet getest).
- Of pushes naar een andere branch dan `main` meetellen als activiteit tegen het 60-dagen-uitschakelen.
- Hoe wachtende "approval-required"-runs (optie c2) meetellen voor verplichte checks.
- Het id van de GitHub Actions-app (15368) als vereiste bron van checks.
- Of het HTTPS-certificaat voor een custom domain expliciet gratis en automatisch is (afgeleid, niet letterlijk gelezen).
- Of Bulk Redirects in het gratis Cloudflare-plan zitten.
