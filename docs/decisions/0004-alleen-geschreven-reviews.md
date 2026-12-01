# ADR-0004: Reviewer-scores alleen uit geschreven reviews

- **Status:** geaccepteerd (besluit product owner 30 november 2026; ADR akkoord 1 december 2026)
- **Datum:** 2026-12-01
- **Betrokken:** product owner, PM, backend
- **Vervangt:** ADR-0003. **Wijzigt:** ADR-0001 (de regel over transcripts)

## Context
ADR-0003 stond toe om YouTube-transcripts te gebruiken om reviewer-scores te extraheren. In de pilot Nike Vomero 18 (PR #13) werkte dat in de praktijk niet: YouTube gaf drie keer direct `HTTP 429`, en blokkades omzeilen we niet. Daarnaast sluiten meerdere reviewsites AI uit in robots.txt. De product owner heeft daarop besloten alleen nog geschreven reviews te gebruiken.

## Opties
1. **Transcripts blijven toegestaan (ADR-0003)**: meer bronnen op papier, maar het werkt niet vanaf de machine van de PO en het schuurt met de voorwaarden van YouTube.
2. **De PO kijkt video's en maakt notities**: video-reviewers tellen mee, maar het kost ca. 15 minuten per video en schaalt niet.
3. **Alleen geschreven reviews; video's alleen linken**: eenvoudig, juridisch het schoonst, werkt nu al. Nadeel: video-only reviewers tellen niet mee, dus de bereiken worden dunner.

## Beslissing
We kiezen **optie 3**.
- Scores (een bereik per kenmerk) en pros & cons komen **alleen uit geschreven reviews** van toegelaten reviewers (volgens de toelatingscriteria in de brief; sinds besluit A4.6 van 1 december: ≥ 1.000 bereik met een kwaliteitslat), volgens de rubric en met goedkeuring van de PO (ADR-0001).
- **Geen YouTube-transcripts**, geen ondertitels, geen audio of video.
- **Video's blijven zichtbaar en klikbaar** als bron bij de schoen, ook van reviewers die alleen op video publiceren. Ze tellen niet mee in het bereik.
- Bewijs per score is een kort citaat (één zin) met de URL van het artikel.
- Opt-outs blijven gelden: een site die AI of tekst- en datamining uitsluit, gebruiken we niet.
- De regels uit ADR-0003 die niet over transcripts gaan, blijven gelden: één stem per reviewer, tegenspraak blijft zichtbaar als bereik, uitschieters (≥ 3 punten) worden gemarkeerd voor de PO.

## Gevolgen
- **Backend**: geen transcriptstap in de opdracht uit ADR-0001. Het veld `transcript_allowed` vervalt; per bron blijft een opt-out-veld bestaan. `evidence_timestamp` is in de MVP niet nodig. De scraper mag video's van reviewers via de officiële RSS-feed blijven vinden, om ze te **linken**.
- **UX**: de detailpagina toont video's als bron, maar het bereik is gebaseerd op geschreven reviews. Dat moet voor de bezoeker duidelijk zijn.
- **Risico**: minder bronnen per schoen (in de pilot 2). Het minimum aantal bronnen voor een bereik en de startlijst van reviewers worden bepaald bij A4 van de datamodel-sessie.
- **Uitgesloten**: transcripts gebruiken in de MVP. Voor een terugkeer daarnaar is een nieuwe ADR nodig, bijvoorbeeld als reviewers toestemming geven.
