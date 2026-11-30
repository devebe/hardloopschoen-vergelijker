# Sessieplan: datamodel en specs

_Opgesteld door de PM, 30 november 2026. Status: gepland op **dinsdag 1 december 2026**, mobiel (zie "Vorm")._

## Doel
Het datamodel en de lijst met kenmerken vastleggen, zodat backend de database, het datacontract en de scraper kan bouwen, en UX en frontend weten welke gegevens er per schoen zijn. Dit is "Volgende stap 1" uit de brief.

## Deelnemers
- **Product owner**: beslist over de keuzes hieronder
- **PM**: leidt de sessie, legt de besluiten vast
- **Backend**: levert vooraf het concept, en daarna `docs/data-model.md` en de ADR
- UX wordt achteraf geïnformeerd (welke velden er zijn, welke jargonteksten nodig zijn)

## Voorwaarden
- ADR-0002 (repo-inrichting) besloten en Spec Kit ingericht, zodat de uitkomst als spec in `specs/` en als issues op het bord kan.
- **Niet nodig**: de stack-ADR. We modelleren conceptueel en relationeel (standaard Postgres, conform het voorstel in de brief). Engine-specifieke keuzes komen in de stack-ADR.

## Voorbereiding (backend, vóór de sessie)
Oplevering: `docs/data-model-concept.md` op een branch, met:
1. **Bronnenverkenning per merk**: voor elk van de 8 merken: is er schema.org/JSON-LD (`Product`, `offers.availability`)? Welke specs staan op de productpagina (stack, drop, gewicht + referentiemaat)? Wat zegt robots.txt? Per land andere domeinen? Resultaat: een tabel plus een advies welke 2–3 merken eerst.
2. **Conceptmodel**: entiteiten en relaties. Minimaal: merk, model, versie, colorway?, spec-waarde (met bron en tijdstempel), subjectief kenmerk als bereik per bron, bron/reviewer, review (met status voorgesteld/goedgekeurd, bewijs; ADR-0001), beschikbaarheid per land, aanbieder/winkel, adviesprijs per land, verkoopstatus, zoekvelden/aliassen.
3. **Voorstel voor de kenmerkenlijst**: per kenmerk de eenheid, het type (objectief/subjectief), de schaal, de bron(nen) en een conceptrubric. Begin met de kenmerken uit de brief: zoolduurzaamheid, type foam, responsiviteit, demping, steun, upper.
4. **Likeness, eerste versie**: kenmerken met conceptgewichten plus 2 uitgewerkte voorbeelden met uitlegzin.
5. **Open vragen** die alleen de product owner kan beantwoorden.

## Vorm: mobiel
De product owner doet de sessie op zijn telefoon. Daarom:
- **Eén beslispunt per bericht**, met 2–4 genummerde opties en een aanbeveling. Antwoorden kan met "1", "2b" of "akkoord".
- **Geen lange tabellen** in de chat. Details staan in `docs/data-model-concept.md` (op GitHub te lezen) en de PM linkt naar de sectie.
- **Pauzeren mag**: na elk agendapunt legt de PM de beslissing direct vast in een besluitenlog (`docs/sessions/2026-12-01-besluiten.md`), zodat de sessie kan worden onderbroken en hervat.
- **Na de sessie**, achter de laptop of via de PR: de PO leest de ADR voor het datamodel na en keurt hem goed.

## Agenda (± 60–90 min)
| # | Onderwerp | Beslissing nodig van de product owner |
|---|---|---|
| 1 | Bronnenverkenning | **Welke 2–3 merken eerst?** |
| 2 | Wat is "een schoen"? | Model vs. versie (Pegasus 40 vs. 41 = aparte schoenen?), colorways samen of apart, dames/heren samen of apart |
| 3 | Kenmerkenlijst | Definitieve lijst objectieve en subjectieve kenmerken; schaal (0–10?); welke "samenvatting-cijfers" bovenaan de detailpagina |
| 4 | Reviewers en labdata | Startlijst van reviewers (≥ 5.000 abonnees); welke labbronnen; hoe gewogen bij weinig bronnen (bijv. bereik pas tonen vanaf N bronnen) |
| 5 | Categorieën | Categorieën (weg/trail/race/…), en of likeness alleen binnen een categorie vergelijkt |
| 6 | Likeness-gewichten | Gewichten per kenmerk en de vorm van de uitlegzin |
| 7 | Land en markt | Welke EU-landen in de MVP (bijv. NL, BE, DE, FR, ES, IT?); welke maat voor interpolatie (EU/US/UK) |
| 8 | Beschikbaarheid en winkels | Hoe we "zeker te koop" bepalen; startlijst aanbieders per land; wat "niet meer verkrijgbaar" triggert |
| 9 | Meertaligheid | Welke velden EN/NL nodig hebben (pros & cons, jargon, uitleg) en wie ze schrijft |
| 10 | Optioneel MVP: eigen schoen | Of het model dit nu al moet kunnen (aanbeveling: wel in het model, de UI later) |

## Oplevering na de sessie
- `docs/data-model.md` (backend) en een **ADR voor het datamodel** (status "voorgesteld" → ter goedkeuring aan de product owner).
- Een rubric per subjectief kenmerk, herbruikbaar voor ADR-0001 en de latere interpretatie-job.
- Een Spec Kit-spec voor de **startdata-feature** (`specs/`), opgeknipt in issues met `role:backend`/`role:qa`.
- `docs/STATUS.md` en de brief bijgewerkt ("Open punten").

## Relatie met andere beslissingen
- Volgt op ADR-0001 (status, bewijs en bron per score).
- Voedt de stack-ADR (welke zoekfunctie, hoeveel data) en de interpretatie-job (`docs/interpretation-job.md`, uitvoerschema).
