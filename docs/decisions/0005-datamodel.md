# ADR-0005: Datamodel voor de MVP

- **Status:** geaccepteerd (akkoord product owner, 1 december 2026)
- **Datum:** 2026-12-01
- **Betrokken:** product owner, PM, backend, frontend, QA

## Context
De MVP heeft een datamodel nodig voor zoeken, de detailpagina en de vergelijking met de 3 meest gelijkende schoenen. De brief stelt eisen: de fabrikant is leidend voor objectieve specs, reviewers leveren een bereik, elke waarde heeft een bron, beschikbaarheid weegt zwaarder dan prijs, en schoenen blijven in het archief. Zoeken gebeurt in de database.

In de datamodel-sessie (30 november en 1 december) zijn de inhoudelijke keuzes gemaakt: besluiten V1–V12 en A1–A10 in `docs/sessions/2026-12-01-besluiten.md`. Deze ADR legt vast hoe het model daaruit volgt. De details staan in [`docs/data-model.md`](../data-model.md) en [`docs/rubric-v1.md`](../rubric-v1.md).

## Opties
Per kernkeuze de echte alternatieven.

1. **Wat is "een schoen"?**
   - a. Het model (Pegasus), met versies eronder: minder pagina's, maar specs verschillen per versie (Vomero 18: +6 mm stack, +19% gewicht).
   - b. **De versie** (Pegasus 42): eigen pagina, specs en reviews.
   - c. De colorway: te fijn; geen andere specs, wel veel pagina's.
2. **Hoe slaan we kenmerken op?**
   - a. Vaste kolommen per kenmerk: eenvoudig, maar één waarde per kenmerk, zonder bron of historie.
   - b. **Een definitietabel plus één regel per waarde per bron**, met een view voor de geldende waarde: bron per waarde, fabrikant leidend, nieuwe kenmerken zonder schemawijziging. Wel iets complexer om te lezen.
3. **Subjectieve kenmerken**
   - a. Eén consensuscijfer opslaan: eenvoudig, maar de bron en de tegenspraak gaan verloren.
   - b. **Een bereik per bron**, met status, bewijs en soort bewijs; de consensus volgt uit een view.
4. **Beschikbaarheid**
   - a. Alleen de laatste status overschrijven: klein, maar geen "48 uur" en geen "3 runs achter elkaar" mogelijk.
   - b. **Waarnemingen per run bewaren** (append-only), met views voor de huidige status.
5. **Likeness**
   - a. Berekenen bij elk paginabezoek: altijd actueel, maar zwaarder en lastig vooraf te renderen.
   - b. **Berekenen na elke datarun en opslaan**, met een geversioneerde config: deterministisch, uitlegbaar en vooraf te renderen.
6. **Zoeken**
   - a. Een externe zoekdienst: krachtig, maar extra dienst en kosten.
   - b. **Full-text in de database** met aliassen en tikfouttolerantie (afspraak PO).

## Beslissing
We kiezen **1b, 2b, 3b, 4b, 5b en 6b**:
- **Een schoen is een `shoe_version`** onder een `shoe_model` (A2.1). Voorganger via `predecessor_id` (alleen "wat is nieuw", niet in de top 3: A2.7, A2.9). GTX en Trail via `variant_of` (A2.4); Plus en Premium zijn eigen modellen; Wide is een breedte-optie. Heren en dames op één versie, met gewicht, foto en beschikbaarheid per gender (A2.6). Geen colorway-entiteit; codes en GTIN's als lijst op de versie (A2.3).
- **Kenmerken** staan in een definitietabel. Objectieve waarden (`spec_value`) en subjectieve bereiken (`subjective_score`) hebben elk een bron. 7 subjectieve kenmerken op 1–10 (A3.1); de objectieve set uit A3.2, met foam-naam (lijst) en foam-type apart, en gebruik als set (A5.1).
- **Geldende waarden** komen uit views: fabrikant leidend, met handmatige invoer vanaf de fabrikantpagina als vulling (A3.4); geen labdata in de MVP (A4.3). Subjectief: groepen fabrikant/lab/reviewers wegen even zwaar; 1 bron = waarde met label, ≥ 2 = bereik (A4.2).
- **Reviews** alleen uit geschreven bronnen (ADR-0004), met per bron het bereik (bron + datum), de opt-out en de toestemming (A4.6, A4.8, A4.9). Citaten met taal en vertaling, pros & cons en de samenvatting in EN en NL, en vergelijkingen tussen schoenen als eigen item (A6.5, A9.1–A9.3). Alles met status voorgesteld/goedgekeurd (ADR-0001).
- **Beschikbaarheid** per versie, land (NL, BE, DE) en gender; "zeker te koop" = ≥ 1 maat of kleur op voorraad, ≤ 48 uur oud (A7.1, A8.1). "Niet meer verkrijgbaar" alleen als de merkpagina in alle actieve landen 3 runs achter elkaar weg is, met handmatige override (A8.3).
- **Likeness v0** met de gewichten uit A6.1, de uitsluitingen uit A6.2, minimale dekking 70% en een uitlegzin uit vaste patronen. Gewicht vergeleken op heren-EU 42 via voetlengte (A7.2).

## Gevolgen
- **Backend**: parsers schrijven waarden per bron; views leveren de geldende waarde. De extractie volgt rubric v1 en het uitvoerschema `extraction-v1`. Dezelfde rubric en hetzelfde schema gelden later voor de interpretatie-job.
- **Frontend**: krijgt een logisch contract (data-model §11). De getypte schemadefinitie volgt na de stack-ADR. Wijzigingen via de PM.
- **UX**: labels en jargon in EN/NL voor alle kenmerken, de gender-toggle, en de weergave van "gebaseerd op 1 bron", schattingen (≈) en vertaalde citaten.
- **QA**: toetst de datakwaliteitschecks (data-model §10), de interpolatie en de likeness-rekenregels met het uitgewerkte voorbeeld.
- **DevOps**: de stack-ADR moet full-text search en views ondersteunen in een EU-regio, op een gratis tier.
- **Uitgesloten in de MVP**: colorways als entiteit, labdata, transcripts, trailschoenen, beschikbaarheid per maat, een gebruikersaccount (de eigen schoen staat alleen in de browser, A10).
- **Na de sessie besloten**: 14 punten die de besluitenlog niet dekte (data-model §12, besluitenlog D1–D14). O.a. reviewermetingen als gelabelde vulling voor ontbrekende fabrikantwaarden (P3), geen gearchiveerde schoenen en geen versies van hetzelfde model in de top 3 (P7, P8), en één lijst pros & cons per schoen (P6).
