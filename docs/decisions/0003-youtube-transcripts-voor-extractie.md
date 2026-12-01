# ADR-0003: YouTube-transcripts gebruiken om reviewer-scores te extraheren

- **Status:** vervangen door ADR-0004 (geaccepteerd op 30 november 2026; vervangen op 1 december 2026)
- **Datum:** 2026-11-30
- **Betrokken:** product owner, PM, backend
- **Wijzigt:** ADR-0001 (de regel "transcripts alleen als het aantoonbaar mag")

## Context
Volgens de brief leveren reviewers per kenmerk een bereik, en zijn de reviewers zichtbaar als bron, met links naar hun video's. ADR-0001 laat Claude Code reviews halfautomatisch omzetten naar scores, met goedkeuring van de product owner. Toen kozen we ervoor om met geschreven reviews te beginnen, omdat transcripts van YouTube juridisch grijs zijn.

De product owner wil transcripts toch gebruiken. Een groot deel van de reviewers publiceert alleen op video. Zonder transcripts mist de consensus dus veel bronnen, en de agents kunnen zelf geen video bekijken.

Wat speelt er juridisch en praktisch? Dit is een inschatting, geen juridisch advies.
- **Auteursrecht (EU)**: de uitzondering voor tekst- en datamining (DSM-richtlijn art. 4, in Nederland art. 15o Auteurswet) staat analyse van rechtmatig toegankelijke werken toe, tenzij de rechthebbende dat machineleesbaar heeft uitgesloten. Wij halen er feiten uit (scores) en publiceren het transcript niet. Dat is gunstig.
- **Voorwaarden van YouTube**: die verbieden geautomatiseerde toegang buiten de officiële API. De officiële API geeft alleen ondertitels van je eigen video's. Elke route naar transcripts van anderen valt dus buiten de voorwaarden. Het reële risico is blokkering (IP of account), niet zozeer een claim. Bij grote volumes of een publieke dienst wordt het risico groter.
- **De relatie met reviewers**: onze site stuurt bezoekers naar hun video's. Dat is voor hen waardevol, maar dan moeten we wel netjes met hun werk omgaan.

## Opties
1. **Geen transcripts** (ADR-0001 ongewijzigd). Alleen geschreven reviews, of de product owner kijkt de video's zelf. Geen risico, maar video-only reviewers vallen weg of het kost de PO veel tijd.
2. **Transcripts op kleine schaal, handmatig gestart, alleen voor extractie.** Ze worden opgehaald tijdens de Claude Code-opdracht uit ADR-0001, vanaf de machine van de PO. Het transcript wordt niet bewaard of gepubliceerd. Klein risico, past binnen €0.
3. **Transcripts automatisch in de dagelijkse scraper of de latere job.** Schaalt, maar het volume valt op, het draait vanaf datacenter-IP's (meer kans op blokkering) en het juridische risico is groter.
4. **Reviewers om toestemming vragen.** Juridisch het schoonst en goed voor de relatie, maar het kost tijd en de uitkomst is onzeker. Dit kan náást optie 2.

## Beslissing
We kiezen **optie 2**. Optie 4 doen we waar het makkelijk kan, bijvoorbeeld bij reviewers met wie we later willen samenwerken. Hiervoor gelden deze regels:
- **Alleen voor extractie.** Een transcript gebruiken we alleen om scores (een bereik per kenmerk) en pros & cons te extraheren volgens de rubric. Het volledige transcript wordt **niet** in de repo of de database opgeslagen en **niet** gepubliceerd. Het staat alleen tijdelijk lokaal en wordt na de extractie verwijderd.
- **Bewijs**: per score een **tijdstempel** en hooguit een kort citaat (één zin). Dat bewaren we als bewijs voor de PO (ADR-0001) en tonen we eventueel als bronvermelding.
- **Altijd terugverwijzen**: elke score linkt naar de video, bij voorkeur op het tijdstempel. Op de site zijn de reviewer en de video altijd zichtbaar en klikbaar.
- **Alleen openbare ondertitels**: ondertitels die YouTube zelf toont (ook automatische). We downloaden geen audio of video en omzeilen geen blokkades of beperkingen (leeftijd, leden-only).
- **Kleine schaal, handmatig gestart**: tijdens de Claude Code-opdracht, niet in de dagelijkse scraper. De scraper vindt nieuwe video's alleen via de officiële RSS-feed van het kanaal en zet ze op de lijst "te beoordelen" (ADR-0001).
- **Opt-out respecteren**: vraagt een reviewer ons te stoppen, of sluit een kanaal tekst- en datamining uit, dan stoppen we. Dan verwijderen we zijn scores of baseren we ze alleen nog op zijn geschreven werk. Dat leggen we vast per bron (`source`).
- **Eén stem per reviewer, video en tekst even zwaar**: heeft een reviewer zowel een artikel als een video over dezelfde schoen, dan wordt dat samen één bereik per kenmerk, met beide als bewijs. Het formaat (video of tekst) weegt niet mee.
- **Tegenspraak blijft zichtbaar**: we middelen verschillen tussen reviewers niet weg. Het bereik laat de spreiding zien en de bezoeker kan naar elke bron doorklikken. Bij de goedkeuring markeert de opdracht (1) een reviewer die ≥ 3 punten afwijkt van de andere reviewers, en (2) een artikel en een video van dezelfde reviewer die elkaar tegenspreken. De PO beslist dan, met de citaten erbij. De exacte consensusregel volgt in de datamodel-ADR (agendapunt A4).
- **Geen verdere stap zonder herbeoordeling**: voor een automatische job (optie 3) is een nieuwe ADR nodig. Dat hoort bij de ADR van de interpretatie-job.

## Gevolgen
- Video-only reviewers tellen mee in de consensus. Dat geeft meer bronnen per schoen en betere bereiken.
- **Backend**: `review.kind = video` met `evidence_timestamp` is al voorzien in het concept-datamodel. Er komt een veld bij per bron: `transcript_allowed` (ja / nee / opt-out met datum). De opdracht uit ADR-0001 krijgt een stap "transcript ophalen → extraheren → transcript verwijderen".
- **PO**: start de opdracht vanaf de eigen machine en keurt de scores goed, zoals in ADR-0001.
- **Risico**: YouTube kan het IP-adres of de toegang blokkeren. Dan vallen we terug op geschreven reviews of op het zelf kijken. De site zelf merkt daar niets van.
- **Uitgesloten**: transcripts publiceren, audio of video downloaden, YouTube-ophalen in de dagelijkse scraper, en een automatische LLM-job op transcripts zonder nieuwe ADR.
- Het eerste gebruik is een pilot met reviews van de **Nike Vomero 18**. Die test tegelijk de conceptrubric voor de datamodel-sessie.
