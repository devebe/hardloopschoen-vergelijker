# Reviews zonder citaten

_UX, 21 december 2026. Status: **voorstel**, wacht op het besluit van de PO over citaten (opdracht databeleid, punt 3). Aanleiding: [juridische toets](../legal/2026-12-juridische-toets-reviewaggregatie.md) ("Het citaat is de zwakke plek", "Zo doen vergelijkbare diensten het", "Maatregelen"), D41 (Believe in the Run valt af). De mock [`mockups/detail.html`](mockups/detail.html) is **nog niet** aangepast; zie §6._

Comparun is een data- en oordeelsproduct, geen citatenproduct. Dit document beschrijft hoe de reviewers-sectie op de detailpagina werkt **zonder gepubliceerde citaten** (optie A, voorkeur van de PO), en wat er verandert als een bron **toestemming** geeft voor één citaat (optie C).

## 1. Uitgangspunten

1. **Geen tekst van de reviewer op de site** zonder toestemming. Geen uitgelicht citaat, geen bewijscitaat, geen vertaling.
2. **Geen samenvatting per review.** De samenvatting en de plus- en minpunten gaan over de schoen en zijn gebaseerd op alle reviews samen (detail §3.3, §3.5). Per review tonen we alleen **onze scores** en een **link**.
3. **Altijd herleidbaar**: medium, reviewer (als die bekend is), publicatiedatum en link naar het artikel, bij elke review.
4. **Onze interpretatie, niet hun cijfer.** Reviewers geven geen cijfers voor onze kenmerken. De scores staan er als "onze interpretatie van deze review", nooit als "WearTesters geeft 8".
5. **Geen logo's** van reviewers of media: alleen de naam als tekst. Geen schijn van keurmerk of partnerschap.
6. **Per versie.** Een review telt alleen voor de versie van de schoen waar hij over gaat. Een review van de Vomero 17 staat niet bij de Vomero 18; een review van de GTX-variant alleen bij de GTX-variant. De sectie noemt de versie.

## 2. Reviewers-sectie zonder citaten (optie A)

Vervangt detail §3.7. Kop wordt **"Reviews"** (was "Wat reviewers zeggen": dat belooft hun woorden, en die tonen we niet). De tab "Reviews" blijft gelijk.

### 2.1 Mobiel (375 px)
```
Reviews                                        ← H2 headingL
Alleen geschreven reviews van de Vomero 18,    ← bodyS, content.secondary
door reviewers die hem zelf liepen. Per review
zie je hoe wij hem lezen; het oordeel van de
reviewer staat in de review zelf.
─────────────────────────────────────────
Voorbeeldmedium                                    ← label 16/24 500 (medium, tekst)
Voorbeeldreviewer · 12 nov. 2026 · Engels      ← bodyS c2: reviewer · datum · taal
Onze interpretatie (?)                         ← caption c3 + uitlegknop (jargon)
Demping                              8 /10     ← bodyS · dataM rechts, tnum
Responsiviteit                       7 /10
Alle 6 scores uit deze review          ⌄       ← Disclosure, 44 px
Lees review ↗      Bekijk video ↗              ← links, tikvlak 44
─────────────────────────────────────────
Bieganie.pl                                    ← volgende review
Jan Kowalski · 3 dec. 2026 · Pools
…
─────────────────────────────────────────
[AI] Scores met AI uit reviews gehaald,        ← één AiLabel voor de sectie (§8.31)
     gecontroleerd door een mens
Ook op video: Ben Parkes ↗ (telt niet mee in de scores)
```
- **Kernkenmerken zichtbaar, de rest in een uitklapper.** Demping en responsiviteit staan open, net als in de kerncijfers (detail §3.4); de overige kenmerken die de review scoort (max. 5) staan in `Disclosure` (§8.17). Zo blijft één review ca. 220 px hoog en past de sectie met 4 reviews in drie schermen. Scoort een review geen demping of responsiviteit, dan staan de eerste twee gescoorde kenmerken in rubricvolgorde open.
- **Eén waarde per kenmerk** per review (`8 /10`). Heeft één artikel meerdere testers met elk een eigen oordeel, dan een bereik (`7–9 /10`) met "2 testers" in `caption`.
- **Geen balk** per review: de balk staat al in de kerncijfers en de bronverdeling. Hier zijn het gewone cijfers in een lijst, rechts uitgelijnd.
- **Datum** = publicatiedatum van de review (niet de ophaaldatum). Formaat volgens paginataal (`12 nov. 2026` / `12 Nov 2026`).
- **Reviewer onbekend** (geen auteur op de pagina): alleen "12 nov. 2026 · Engels".
- **Taal** alleen als die afwijkt van de paginataal.
- **Volgorde**: paginataal eerst, dan alfabetisch op medium (zoals nu).
- **Links**: "Lees review ↗" altijd; "Bekijk video ↗" alleen bij een video van hetzelfde medium over dezelfde versie.

### 2.2 Desktop (≥ 1136 px)
Twee kolommen (6 + 6 van 12), elke review een blok zoals op mobiel. Geen tabel review × kenmerk: dat overzicht bestaat al als bronverdeling per kenmerk (detail §3.9, DS §8.3).

### 2.3 States
| State | Gedrag |
|---|---|
| Geen reviews, geen video's | "Nog geen reviews. We voegen ze toe zodra reviewers deze schoen getest hebben." (ongewijzigd) |
| Alleen video's | Kop + "Nog geen geschreven reviews van onze reviewers." + "Ook op video" |
| Eén review | Gewoon één blok; de kerncijfers zeggen al "gebaseerd op 1 bron" |
| Review niet meer online (link geeft 404/410) | Blok blijft, link vervalt, regel "Niet meer online (gecontroleerd op {datum})". Zie open punt 3 |
| Reviewer trekt zich terug / opt-out | Blok en scores verdwijnen bij de volgende build; bereiken worden herberekend |
| Niet meer verkrijgbaar (archief) | Ongewijzigd |
| Zonder JavaScript | Alles leesbaar; uitklapper is `<details>` |

### 2.4 Teksten
| Element | NL | EN |
|---|---|---|
| H2 | Reviews | Reviews |
| Intro | Alleen geschreven reviews van de {model}, door reviewers die hem zelf liepen. Per review zie je hoe wij hem lezen; het oordeel van de reviewer staat in de review zelf. | Only written reviews of the {model}, by reviewers who ran in it themselves. For each review you see how we read it; the reviewer's own verdict is in the review itself. |
| Scorekop | Onze interpretatie | Our interpretation |
| Uitklapper | Alle {n} scores uit deze review | All {n} scores from this review |
| Testers | {n} testers | {n} testers |
| Niet online | Niet meer online (gecontroleerd op {datum}) | No longer online (checked on {date}) |
| Toegankelijke naam scorelijst | Onze interpretatie van de review van {medium}: demping 8 van 10, responsiviteit 7 van 10 | Our interpretation of {medium}'s review: cushioning 8 out of 10, responsiveness 7 out of 10 |

Jargon (nieuw, voor de uitlegknop bij "Onze interpretatie"; komt in [jargon.md §3](jargon.md)):
- **EN**: {medium} didn't give these numbers. We read the review and turned the description into a score from 1 to 10 per feature, using a fixed scale. An AI model suggests the score; a person checks it against the review. Read the review for the reviewer's own verdict.
- **NL**: {medium} gaf deze cijfers niet zelf. Wij hebben de review gelezen en de beschrijving per kenmerk omgezet in een score van 1 tot 10, met een vaste schaal. Een AI-model stelt de score voor; een mens controleert hem aan de hand van de review. Lees de review voor het oordeel van de reviewer zelf.

## 3. Met toestemming: één citaat (optie C)

Alleen bij een bron met een vastgelegde toestemming om te citeren (en eventueel te vertalen). Verder verandert er niets aan het blok.

```
Voorbeeldmedium
Voorbeeldreviewer · 12 nov. 2026 · Engels
Onze interpretatie (?)
Demping                              8 /10
│ Waarom 8? Voorbeeldreviewer schrijft:            ← caption c2, inspringing 12 px,
│ “Example sentence: the foam feels deep     ←   lijn links 2 px border.subtle
│  and soft, yet still pushes back a little    ← bodyS, lang="en" (verzonnen)
│  at toe-off.”
Responsiviteit                       7 /10
…
```
Met vertaling (taal van het citaat ≠ paginataal):
```
Demping                              9 /10
│ Waarom 9? Bieganie.pl schrijft:
│ “Amortyzacja jest …”                         ← origineel eerst, lang="pl"
│ [AI] Vertaling: Comparun, met AI,            ← AiLabel als voorvoegsel
│      gecontroleerd door een mens
│ “De demping is …”                            ← bodyS, content.secondary
```
Regels:
- **Altijd aan een score vast**, direct onder de score die het onderbouwt, ingeleid met "Waarom {score}?". Nooit los, nooit als kop van het blok, nooit in zoekresultaten, kaarten, de vergelijkingstabel, de samenvatting, `<meta name="description">` of Open Graph.
- **Hooguit één citaat per review**, bij één kenmerk. Voorkeur: het kenmerk waar deze review het verst van het consensuspunt afwijkt (daar is de onderbouwing het nuttigst), anders demping.
- **Origineel altijd zichtbaar**, vertaling eronder. Label "Vertaling: Comparun" plus de AI-vermelding, met EU-icoon, vóór de vertaling.
- **Mag de bron citeren maar niet vertalen**: alleen het origineel, zonder vertaling. Zie open punt 2.
- **Toestemming ingetrokken**: het citaat verdwijnt bij de volgende build; de score blijft (die valt onder optie A).
- Geen grote decoratieve aanhalingstekens; gewone typografische aanhalingstekens.

## 4. Wat er verandert in het design system

| Plek | Nu | Wordt |
|---|---|---|
| **§8.9 `Quote`** | Uitgelicht citaat per reviewer, met bronnaam, links, vertaling | **Vervalt als zelfstandig component.** Wordt `ReviewSource` (blok per review: medium, reviewer · datum · taal, scorelijst "Onze interpretatie", uitklapper, links; §2). Het citaat wordt een optioneel onderdeel `EvidenceQuote` binnen een scoreregel van `ReviewSource` (§3), alleen bij toestemming |
| §8.9, wat blijft | Origineel eerst, `lang`, `cite`, gewone aanhalingstekens | Blijft, in `EvidenceQuote`. `<figcaption>` met bronnaam vervalt (de bron staat al in het blok); `<blockquote cite>` blijft |
| §8.9, wat vervalt | "Doel: het uitgelichte citaat per reviewer (brief, A9.3, D14)"; video-link in het citaat | Doel wordt "een review herleidbaar maken". Links horen bij `ReviewSource` |
| §8.31.2 tabel, rij "Vertaling van een citaat" | "Vertaald met AI, gecontroleerd door een mens:" | "Vertaling: Comparun, met AI, gecontroleerd door een mens:" / "Translation: Comparun, with AI, checked by a person:". Alleen in optie C |
| §8.31.2, plaatsing en icoonlijst (r. 647–648) | Noemt de vertaling als vast onderdeel | "Vertaling" wordt "vertaling (alleen bij een citaat met toestemming)". Nieuw: het label "Scores met AI uit reviews gehaald …" staat ook onder de sectie Reviews |
| §8.2 en §8.3, voorbeelden | "gemeten door Believe in the Run"; Believe in the Run in de bronverdeling | Voorbeeldnaam vervangen (D41), bijv. WearTesters / Road Trail Run. §8.3: bronnaam linkt naar de review en krijgt de publicatiedatum in `caption` |
| §4 typografie (r. 136, latin-ext) | Motiveert latin-ext met "een Pools citaat" | Motivering wordt "Poolse en Spaanse namen van reviewers en media"; latin-ext blijft nodig |
| §7 toegankelijkheid, taal (r. 176) | "citaten in een andere taal krijgen `lang`" | Blijft, maar geldt alleen bij optie C |
| §8 overzichtstabel Base Web-mapping (r. 218) | `Quote` (8.9) | `ReviewSource` (8.9) |

## 5. Geraakte specs (UX past ze aan na het besluit van de PO)

- **detail.md**: "Wat is er veranderd" punt 6 (AI-labels: "vertaalde citaten" vervalt); §1 vraag 4 ("citaten" wordt "scores per review met link"); §2 rij 7 (inhoud en kop "Reviews"); **§3.7 herschreven volgens §2 en §3 hierboven**; §3.9 bronverdeling (link + datum per bron); §3.10 ongewijzigd; §4 states (rijen uit §2.3 erbij); §6 a11y ("Citaten in een andere taal" alleen bij optie C); §8 backend-wensen (zie §7 hieronder, vervangt de regel over "taal van elk citaat").
- **compare.md**: geen citaten in de tabel; alleen het voorbeeld "gemeten door Believe in the Run" in §3.4 vervangen (D41). Regel toevoegen bij §3.4: bereiken in een kolom komen alleen uit reviews van díe versie.
- **about.md**: al bijgewerkt (21 december 2026), zie de kop van dat bestand.
- **jargon.md §3**: rij "Vertaling" herschrijven (alleen optie C: "Vertaald door Comparun met AI uit het {taal} en gecontroleerd door een mens. Het origineel staat erboven." / "Translated by Comparun from {language} with AI and checked by a person. The original is above."); rij "Onze interpretatie" toevoegen (§2.4).
- **information-architecture.md**: geen wijziging.

## 6. Gevolgen voor de mock `mockups/detail.html` (nog niet uitgevoerd)

- Sectie 7 (`#reviews`, r. 518–542): kop "Reviews", intro uit §2.4, de drie `<figure>`-citaten vervangen door drie `ReviewSource`-blokken met metaregel, scorelijst, uitklapper en links; AI-label onder de sectie.
- CSS `.quotes` en `.trans` vervallen; nieuwe stijlen voor de scorelijst (zelfde als de kerncijfers in `bodyS`/`dataM`).
- Believe in the Run (6 keer in de mock, o.a. "gemeten door" en de bronverdeling) vervangen door een bron die overblijft na de hertoetsing.
- Optie C als tweede variant in de mockbalk ("Citaten: geen / met toestemming"), zodat de PO beide ziet.
- Ook `mockups/compare.html` (2 keer Believe in the Run).

## 7. Wat frontend van backend nodig heeft

Per review: `medium` (naam), `author` (optioneel), `published_at`, `url`, `language`, `shoe_version_id` (moet gelijk zijn aan de pagina), per kenmerk de score (of min/max + aantal testers), `related_video_url`, `url_status` + `checked_at`. Bij optie C bovendien: `quote_permission` (scope: citeren, vertalen; datum), en het citaat en de vertaling **uit de privé-opslag** bij de build, niet uit de openbare repo. Zonder toestemming levert backend geen citaattekst aan de build, zodat het ook niet per ongeluk in de HTML belandt.

## 8. Open punten voor de PM

1. **Brief**: "kort citaat per reviewer" (detailpagina) en de verwijzing in A9.3/D14 moeten wijzigen na het besluit van de PO. De kop "Wat reviewers zeggen" wordt "Reviews".
2. **Citeren zonder vertaalrecht** (optie C): tonen we dan alleen het origineel, ook op de Nederlandse pagina bij een Pools citaat? Mijn voorstel: ja, het citaat is onderbouwing van onze score en de score is al leesbaar. Alternatief: geen citaat. Graag meenemen in het toestemmingsverzoek (punt 7), zodat het zelden voorkomt.
3. **Review niet meer online**: houden we de scores? Mijn voorstel: ja, met de regel "Niet meer online", omdat de score onze eigen interpretatie is. Backend/PO beslissen over de bewaartermijn van URL en hash (punt 4).
4. **Naam van de reviewer** (auteur) is nieuw in de data. Hij staat openbaar bij de review en hoort bij een nette bronvermelding (het onderzoek noemt naam van de maker als voorwaarde bij citeren). Ik verwacht geen privacybezwaar, maar de privacyverklaring noemt het nog niet; graag laten toetsen bij de volgende privacyronde.
5. **AI-labels "gecontroleerd door een mens"** (detail open punt 4): blijven zo; de naam van de redacteur staat op "Hoe we werken" (`#ai`), niet in elk label.
