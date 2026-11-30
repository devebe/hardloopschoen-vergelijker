# Team & werkwijze

Het project wordt gebouwd door een multi-agent team in Claude Code. De agentdefinities staan in `.claude/agents/`.

## Starten
```bash
claude --agent pm
```
Zo draait de hoofdsessie als PM. De product owner praat met de PM; de PM zet taken uit bij de andere agents. (Subagents kunnen zelf geen andere agents starten, daarom is de PM de hoofdsessie en niet een subagent.)

Een specialist direct aanspreken kan ook, bijvoorbeeld: "Laat de qa-agent de detailpagina toetsen."

## Rollen en eigenaarschap

| Agent | Rol | Eigenaar van |
|---|---|---|
| `pm` | Product manager, teamlead | `docs/PRODUCT_BRIEF.md`, `docs/TEAM.md`, `docs/STATUS.md`, `docs/decisions/`, `specs/`, backlog, acceptatiecriteria |
| `ux-designer` | UX designer | `docs/design/` (design system, tokens, informatiearchitectuur, schermspecs, jargonteksten) |
| `frontend-dev` | Frontend developer | Webapp: pagina's, componenten, i18n, thema's, client-side gedrag |
| `backend-dev` | Backend developer | Datamodel, database en zoeken, datacontract, scraper, normalisatie, likeness, `docs/data-model.md` |
| `devops` | DevOps engineer | Repo-inrichting, GitHub Actions, hosting, deploys, secrets, `docs/ops.md` |
| `qa` | QA engineer | Tests (e2e, toegankelijkheid, prestaties, datakwaliteit), goedkeuring van PR's |

De exacte mapstructuur van de code wordt vastgelegd in de stack-ADR.

## Afspraken met de product owner

| Onderwerp | Afspraak |
|---|---|
| Mandaat PM | Tot de MVP: elke ADR ter goedkeuring voorleggen, met een toelichting (leerdoel). Na de MVP: de PM beslist binnen de brief. |
| Planning | Spec Kit voor feature-specs (`specs/`), GitHub Issues + Project-bord als takenbord, ADR's voor beslissingen die rollen overstijgen |
| Rapportage | Samenvatting na elke sessie + `docs/STATUS.md` |
| Git | Branch + PR per taak; de product owner merget, agents nooit |
| Acceptatie | QA keurt elke PR; bij UI-wijzigingen bekijkt de product owner ook de preview |
| QA-drempel | Blokkerend en belangrijk moeten opgelost zijn; kleine punten worden een Issue |
| Budget | €0 voor de MVP (gratis tiers); geld pas bij opschalen |
| Regio | Database en serverfuncties in de EU |
| Meldingen | Standaard e-mail van GitHub bij een gefaalde workflow |
| Design | Base Web als referentie, eigen font + accentkleur; rustig, data-gericht, "form follows function"; licht/donker volgt het systeem |
| Frontend | Framework via de stack-ADR; zoeken via de database; `/en/` en `/nl/`; laatste 2 browserversies |
| Backend | Taal via de stack-ADR; eerst 2–3 merken compleet; likeness als gewogen kenmerken |

## Werkstroom per feature
1. **PM** maakt met Spec Kit de spec, het plan en de taken, en zet de taken als GitHub Issues op het bord.
2. **UX** levert de schermspec (bij UI-werk).
3. **Backend** legt het datacontract vast of past het aan.
4. **Frontend** en **backend** bouwen, elk op een eigen branch met een PR.
5. **DevOps** zorgt dat CI en de preview-deploy het ondersteunen.
6. **QA** toetst en keurt goed of af.
7. Bij UI-wijzigingen bekijkt de **product owner** de preview. De **product owner** merget.
8. **PM** werkt `docs/STATUS.md` bij en rapporteert.

## Overdracht
- Agents zien elkaars gesprekken niet. Overdracht gaat via bestanden in de repo (specs, contract, ADR's), via GitHub Issues en via de opdracht die de PM meegeeft.
- Twijfel over de scope → naar de PM. Botst iets met de brief → de PM legt het voor aan de product owner.

## Eerste beslissingen (ADR's)
1. Repo-inrichting: Spec Kit, Issues, labels, Project-bord, branch protection (DevOps)
2. Prestatie-eisen (PM + frontend + DevOps)
3. Stack, hosting en dynamische laag, getoetst aan €0 en EU (frontend + backend + DevOps)
4. Design system: font, accentkleur, tokens, informatiearchitectuur (UX)
5. Datamodel en specs, inclusief de interpretatie van reviewer-meningen (aparte sessie: backend + PM)
