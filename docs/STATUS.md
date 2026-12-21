# Status

_Bijgehouden door de PM. Laatst bijgewerkt: 1 december 2026 (stack en design system vastgelegd)_

## Fase
Fundament gelegd: datamodel (ADR-0005), stack en hosting (ADR-0006) en design system (ADR-0007) zijn geaccepteerd; de besluitenlog loopt tot D26. Volgende stap: accounts aanmaken (PO), daarna CI en previews (DevOps) en de Spec Kit-spec voor de startdata. Nog geen productcode.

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
- **Stack en hosting** (ADR-0006, PR #26): Astro (statisch), Cloudflare Pages met preview per PR, Supabase Free in Frankfurt, scraper dagelijks op GitHub Actions, prestatie-eisen met Lighthouse CI. Spike: alle 13 sites bereikbaar vanaf Actions. Constitution 1.1.0.
- **Design system** (ADR-0007, PR #27): font Schibsted Grotesk, accent kobaltblauw 70% (`#255DCF` / `#84A7E9`), tokens, informatiearchitectuur, schermspec en mock van de detailpagina, jargon EN/NL.
- **Naam**: Comparun (D24). **Pagina "Hoe we werken"** in de MVP (D25, brief punt 8). Label "Ondergrond" verborgen in de MVP (D26).

## In review
- **PR #13, pilot Vomero 18**: voorgestelde scores (2 reviewers) en de inventaris van datapunten. Wacht op goedkeuring van de scores door de PO.

## Lopend
- Niets.

## Volgende stappen
1. **Accounts aanmaken** (PO, met begeleiding): Cloudflare (Pages gekoppeld aan de repo) en Supabase in Frankfurt (`eu-central-1`); secrets in GitHub.
2. **CI, previews en Lighthouse CI** (DevOps), `docs/ops.md` bijwerken.
3. **Spec Kit-spec voor de startdata-feature** (`specs/`), opgeknipt in issues (backend, QA).
4. **Schermspecs zoeken en vergelijking** en de pagina "Hoe we werken" (UX).
5. **Dagelijkse LLM-interpretatie-job uitwerken** (backend + DevOps + QA), alleen voor geschreven bronnen (ADR-0004); ADR met budget.

## Genomen beslissingen
| ADR | Onderwerp | Status |
|---|---|---|
| [0001](decisions/0001-reviewer-scores-mvp.md) | Reviewer-scores in de MVP: halfautomatisch via Claude Code | geaccepteerd |
| [0002](decisions/0002-repo-inrichting-en-zichtbaarheid.md) | Repo-inrichting en zichtbaarheid (openbaar maken voor gratis branch protection) | geaccepteerd |
| [0003](decisions/0003-youtube-transcripts-voor-extractie.md) | YouTube-transcripts voor extractie van reviewer-scores | vervangen door ADR-0004 |
| [0004](decisions/0004-alleen-geschreven-reviews.md) | Reviewer-scores alleen uit geschreven reviews | geaccepteerd |
| [0005](decisions/0005-datamodel.md) | Datamodel voor de MVP | geaccepteerd |
| [0006](decisions/0006-stack-en-hosting.md) | Stack, hosting en prestatie-eisen | geaccepteerd |
| [0007](decisions/0007-design-system.md) | Design system: font en accentkleur | geaccepteerd |

Detailbesluiten PM: alleen squash-merge; precies één `role:`-label per issue (de eigenaar).

## MVP-onderdelen
| Onderdeel | Status |
|---|---|
| Zoeken | open |
| Detailpagina | open (schermspec en mock klaar) |
| Vergelijking met 3 meest gelijkende schoenen | open (likeness v0 vastgelegd) |
| EN/NL | open |
| Beschikbaarheid per land (merkwebsite) + AI-prijszoeker | open (ontwerp klaar) |
| Startdata (Puma, Nike, Saucony; alleen wegschoenen) | open (datamodel vastgelegd) |
| Optioneel: eigen schoen | open (optie b gekozen) |
| Pagina "Hoe we werken" | open (D25) |

## Wacht op de product owner
- **Pilotscores Vomero 18 goedkeuren** (PR #13).
- **Accounts aanmaken** voor ADR-0006 (Cloudflare, Supabase Frankfurt).
- **Antwoorden op de toestemmingsverzoeken** doorgeven.
- **Issue #6**: e-mailadres afschermen voor nieuwe commits.
- **Webworkflows van het Project-bord aanzetten** (issue #10).

## Risico's en open vragen
- **Weinig reviewer-data**: alleen geschreven reviews (ADR-0004), meerdere sites sluiten AI uit, en Believe in the Run valt af (D41). Na de voorwaardentoets van 21 december blijven 4 bronnen over (WearTesters, Running Shoes Guru, Runner's World NL, Correr una Maratón; Bieganie.pl onbeslist). Schatting: gemiddeld 1,5–2 reviewers per schoen (was 2,5–3). Maatregelen: "gebaseerd op 1 bron" tonen, toestemmingsverzoeken (ADR-0010), Hardloopnieuws.nl als reserve.
- **Merken die bots blokkeren** (Adidas, New Balance, Asics, HOKA; On onzeker): voor de 2e golf handmatige invoer met bron-URL. Niet omzeilen.
- **Scraper vanaf GitHub Actions**: de spike (26 verzoeken) gaf geen blokkades; bij het dagelijkse volume kan dat anders zijn. Terugval zonder omzeilen staat in ADR-0006.
- **Nike publiceert geen stack height**: vulling met een gelabelde reviewermeting (D3).
- **Licentie**: de repo is openbaar zonder licentie; keuze volgt later (geen MVP-blokker).
- **E-mailadres in commits**: oudere commits tonen het persoonlijke adres van de product owner (issue #6).
- **Budget voor de LLM-job**: een automatische job kost geld en botst met €0. Budgetbesluit in de ADR van de interpretatie-job.
- **Gratis database** pauzeert na een week zonder activiteit; maatregelen in ADR-0006 (dagelijkse schrijfacties, statische fallback-index, versheidscheck). Supabase Free maakt geen back-ups: wekelijkse dump voorgesteld.
- **Prijszoeker via AI-assistent**: de kwaliteit hangt af van de assistent van de bezoeker; het paneel waarschuwt dat de bezoeker prijs en voorraad zelf moet controleren. Vooraf ingevulde links (o.a. Claude) moeten nog getest worden.
- **Domein**: `comparun.com` en `.nl` leken op 1 december vrij; registreren kost geld en wacht op akkoord van de PO.
- **Werkwijze**: in de Remote Control-sessie van 30 november is één besluit (alleen geschreven reviews) niet vastgelegd. Maatregel: elk besluit krijgt direct een nummer in de besluitenlog en wordt gepusht vóór de volgende vraag.

## Databeleid reviews (ADR-0010, voorgesteld 21 december)
Aanleiding: de juridische toets (`docs/legal/2026-12-juridische-toets-reviewaggregatie.md`, bureauonderzoek, geen advies). Comparun is een data- en oordeelsproduct, geen citatenproduct; Believe in the Run valt af (D41). PR met ADR-0010, de voorwaardentoets, de opslag- en overlapvoorstellen, het toestemmingsverzoek en de aangepaste pagina "Hoe we werken": `docs/databeleid-reviews`.

**Wacht op de PO (ADR-0010):**
- Akkoord op citaten **A nu + C per bron** (geen citaten zonder toestemming).
- Regel **R3**: blokkeert een algemeen reproductieverbod alleen citaten (voorstel) of telt het als hard verbod? Bepaalt of Correr una Maratón meedoet.
- Bewaartermijn ruwe reviewtekst: 7 dagen na de beslissing, uiterlijk 30 dagen na ophalen, lokaal op de Mac.
- **PR #13 sluiten** (pilot Vomero 18, n = 1 na D41) en de lessen zonder citaten bewaren.
- Standaard-toestemmingsverzoek en follow-ups versturen (`docs/legal/toestemmingsverzoek.md`).

**Juridische risico's** (uit het rapport en de voorwaardentoets):
| Risico | Niveau | Maatregel |
|---|---|---|
| Letterlijke citaten, vooral een uitgelicht citaat los en de vertaling | midden tot hoog | Geen citaten zonder toestemming (ADR-0010) |
| Citaten of ruwe reviewtekst in de openbare repo | hoog (ruwe tekst) / midden (citaten) | Alleen lokaal, bewaartermijn, CI-check; echte citaten op `main` vervangen |
| Echte citaten in de geschiedenis van `main` en in PR #13 | zeker aanwezig | PR #13 sluiten en branch verwijderen; GitHub Support pas na advies |
| Voorwaarden met kopieer-, compileer- of scrapeverbod | midden | Uitgebreide voorwaardentoets per bron, per kwartaal en met hashcheck |
| Databanken- en persuitgeversrecht bij EU-bronnen (RSG, RW NL, Hardloopnieuws, Correr, Bieganie) | midden | Schadetoets *CV-Online*: verkeer naar de bron, geen vervanging; geen samenvatting per review |
| LLM-uitvoer neemt formuleringen over (*Perlentaucher*) | laag tot midden | Overlapcontrole (R/C-drempels) en vaste controlevraag van de PO |
| Commercialisering (affiliatelinks) verandert de afweging | n.v.t. in de MVP | Opnieuw toetsen vóór commercialisering |

**Vragen voor een IE-advocaat** (uit het rapport, aangevuld door de voorwaardentoets):
| # | Vraag | Nodig vóór |
|---|---|---|
| 1 | Valt één uitgelicht citaat naast een eigen scorebereik onder het citaatrecht (art. 15a Aw, art. XI.189 WER, § 51 UrhG)? Hoeveel citaten per review zijn proportioneel? | livegang (alleen bij citaten) |
| 2 | Mag een eigen vertaling van een citaat in NL en BE binnen het citaatrecht? | livegang (alleen bij citaten) |
| 3 | Bindt een browsewrap-clausule (zoals bij Believe in the Run) een scraper naar NL-recht? | livegang |
| 4 | Is LLM-extractie uit één review TDM (art. 15o Aw, § 44b UrhG), gelet op C-250/25 *Like Company*? | livegang; opnieuw na het arrest |
| 5 | Is de bewaartermijn (7/30 dagen) verdedigbaar, en is doorsturen naar een Amerikaanse LLM-API gedekt? | livegang |
| 6 | Mogen afgeleide data (en eventueel citaten) in een openbare repo? Onder welke licentie publiceren we eigen data? Moet oude reviewtekst uit de git-geschiedenis? | openbaar maken van data (de repo is al openbaar: zo snel mogelijk) |
| 7 | Zijn Runner's World NL en Hardloopnieuws.nl perspublicaties? Is één zin een "very short extract"? Databankenrecht bij de EU-bronnen? | livegang met die bronnen |
| 8 | Wat verandert met affiliatelinks of advertenties (citaatrecht, *CV-Online*, "non-commercial"-clausules, UWG)? | commercialisering |
| 9 | Is een licentie of partnerschap nodig; hoe ziet een standaard-toestemmingsovereenkomst eruit? | commercialisering |
| 10 | Amerikaans risico (fair use, contract) bij een site die zich ook op de VS richt? | uitbreiding naar de VS |
| 11 | Is een algemeen reproductieverbod (C5) een TDM-voorbehoud onder art. 4 lid 3 DSM, ook in de Spaanse en Poolse implementatie? | livegang |
| 12 | Is het `Content-Signal` van Road Trail Run (`ai-train=no`, zonder `ai-input`) een voorbehoud tegen extractie zonder training? | alleen als toestemming uitblijft |
| 13 | Hoe ver reikt het databankenrecht bij Running Shoes Guru (NL) en de andere EU-bronnen bij een dagelijkse scraper? | livegang met die bronnen |
| 14 | Zijn Hardloopnieuws.nl en Bieganie.pl perspublicaties? | livegang met die bronnen |

Een advocaat kost geld (budget €0): inschakelen alleen na akkoord van de PO. Zonder advies blijft het voorzichtige beleid van ADR-0010 gelden.
