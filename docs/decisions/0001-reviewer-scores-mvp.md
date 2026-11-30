# ADR-0001: Reviewer-meningen omzetten naar scores in de MVP

- **Status:** geaccepteerd
- **Datum:** 2026-11-30
- **Betrokken:** product owner, PM, backend, DevOps

## Context
Reviewers leveren per kenmerk een bereik (bijv. responsiviteit 6–8/10). Hun mening staat in vrije tekst of video, niet als cijfer. Om dat om te zetten naar een score is interpretatie nodig, en dat lukt alleen goed met een LLM. Tegelijk geldt:
- De dagelijkse scraper draait zonder LLM-tokens.
- Het budget voor de MVP is €0.
- Transcripts ophalen van YouTube-video's van anderen ligt juridisch grijs.

## Opties
1. **Halfautomatisch via Claude Code**: de scraper verzamelt nieuwe reviews zonder tokens. Een mens start de extractie binnen het bestaande Claude Code-abonnement en keurt de scores goed. €0 extra, wel handwerk.
2. **API met een klein model, automatisch**: schaalbaar, maar kost geld en vraagt om strikte begrenzing van het tokenverbruik.
3. **Gratis tier van een andere LLM-aanbieder**: €0, maar de voorwaarden zijn onstabiel en data kan voor training gebruikt worden.
4. **Handmatig invoeren**: €0, veel werk, minder consistent.

## Beslissing
Voor de MVP kiezen we **optie 1**:
- De dagelijkse scraper vindt nieuwe reviews zonder LLM, bijv. via de RSS-feeds van YouTube-kanalen en via de websites van reviewers. Hij zet ze op een lijst "te beoordelen".
- Een vaste Claude Code-opdracht verwerkt die lijst met een vaste rubric per kenmerk. Elke score krijgt bewijs mee (een citaat of tijdstempel).
- De product owner keurt de scores goed voordat ze worden opgeslagen.
- We beginnen met geschreven reviews. De video wordt gelinkt als bron. Transcripts gebruiken we alleen als dat aantoonbaar mag.

Een volledig automatische, dagelijkse LLM-job (optie 2) is de **vervolgstap**. Die wordt eerst uitgewerkt in `docs/interpretation-job.md` en vraagt om een aparte ADR met een budgetbesluit.

## Gevolgen
- De MVP kost niets extra, en elke score is door een mens gecontroleerd.
- Het datamodel moet een status per score kennen (voorgesteld / goedgekeurd), plus bewijs en bron.
- Nieuwe reviews komen niet automatisch live. Hoe vaak ze verwerkt worden, hangt af van hoe vaak de opdracht gestart wordt.
- Dezelfde rubric en hetzelfde uitvoerschema worden later hergebruikt door de automatische job. Het werk aan optie 1 is dus niet weggegooid.
