# Spike: opslag van reviewtekst en citaten, citaatopties en PR #13

_Backend, 21 december 2026. Status: **voorstel** voor de PM en de PO. Hoort bij de opdracht "databeleid na het juridisch onderzoek" (D41) en bij ADR-0009 (voorgesteld)._

Dit is geen juridisch advies. Het volgt het bureauonderzoek [`docs/legal/2026-12-juridische-toets-reviewaggregatie.md`](../legal/2026-12-juridische-toets-reviewaggregatie.md). Dit document wijzigt `docs/data-model.md`, `docs/rubric-v1.md`, de brief en de ADR's **niet**. Het somt op wat er na een besluit moet veranderen.

Uitgangspunt van de PO: Comparun is een data- en oordeelsproduct, geen citatenproduct.

---

## 1. Opslag en bewaartermijn

### 1.1 Wat staat waar
| Gegeven | Openbare repo (`data/`) | Privé, tijdelijk | Nergens |
|---|---|---|---|
| URL, ophaaldatum, `content_hash` van de reviewtekst | Ja | | |
| Reviewer, medium, publicatiedatum, titel | Ja | | |
| Scores, `evidence_kind`, vlaggen, maatadvies, gebruik | Ja | | |
| Verwijzing naar het bewijs: `quote_hash` + zinsindex | Ja | | |
| Uitslag van de overlapcontrole | Ja | | |
| Ruwe reviewtekst (HTML of platte tekst) | | Ja, tot de termijn verloopt | |
| Bewijscitaten (letterlijk) | | Ja, tot de termijn verloopt | |
| Interne vertaling van een citaat (hulp voor de PO) | | Ja, tot de termijn verloopt | |
| Vrije notities bij een score (`note`, `flags_for_po`) | | Ja, tot de termijn verloopt | |
| Ruwe reviewtekst als Actions-artifact of in de Actions-cache | | | **Nooit** |
| Ruwe tekst of citaten versleuteld in de openbare repo | | | **Nooit** (een kopie blijft een kopie, en wissen uit de geschiedenis kan niet) |

De regel uit ADR-0009 "ruwe pagina als artifact bij een parserfout (7 dagen)" geldt alleen voor **productpagina's van merken**. Voor reviewbronnen niet: artifacts van een openbare repo kan iedereen met een GitHub-account downloaden. De parser van de reviewlijst (RSS, sitemap) bewaart bij een fout alleen de foutmelding, de URL en de HTTP-status.

### 1.2 Waar staat ruwe tekst tijdelijk (gratis opties)
| | Optie | Voordelen | Nadelen |
|---|---|---|---|
| a | **Lokaal op de Mac van de PO**, in een map buiten de repo, bijv. `~/comparun-private/` (env var `COMPARUN_PRIVATE_DIR`) | €0. Geen derde partij. Past bij de MVP: de extractie draait toch in een Claude Code-sessie op die Mac (ADR-0001). Wissen is echt wissen | Eén machine; geen back-up (maar dat is hier de bedoeling). Werkt niet voor een latere job op GitHub-runners. Let op Time Machine en iCloud (zie 1.4) |
| b | Privé-repo op GitHub (gratis plan) | Bereikbaar vanuit Actions | Git bewaart alles in de geschiedenis: echt wissen vraagt herschrijven en force-push. Dat botst met "wissen zodra niet meer nodig" (§ 44b UrhG). Actions-minuten zijn beperkt (2.000/maand). Opslag in de VS |
| c | Cloudflare R2, bucket met EU-jurisdictie en een lifecycle-regel "verwijder na X dagen" | Automatisch wissen. EU. Bereikbaar voor een latere job | Vraagt een API-token als secret en een betaalmethode in het account (niet geverifieerd voor dit account). Meer onderdelen voor de MVP |
| d | Alleen in het geheugen van de run, niets op schijf | Geen kopie die blijft staan | De PO kan het bewijs dan niet zien bij de goedkeuring. Alleen bruikbaar als het bewijs elders privé staat |

**Voorstel: optie a voor de MVP.** Voor de latere dagelijkse LLM-job beslist de bijbehorende ADR (interpretation-job) over c of d. Optie b raad ik af.

### 1.3 Bewaartermijn (voorstel)
| Wat | Wanneer verwijderen |
|---|---|
| Ruwe tekst, bewijscitaten, interne vertalingen, notities van één review | **7 dagen na de merge van de beslissings-PR** waarin de PO over alle onderdelen van die review heeft beslist. Wordt de review ook gebruikt voor de samenvatting per schoen (`shoe_text`), dan telt de merge van die beslissing. |
| Hard maximum, ook zonder beslissing | **30 dagen na het ophalen.** Daarna wissen. Is de review dan nog niet beoordeeld, dan halen we hem later opnieuw op. De `content_hash` laat zien of de tekst intussen veranderd is |
| Review afgewezen of niet scorebaar (`niet_relevant`) | Direct bij die beslissing |
| Bron trekt toestemming in of krijgt alsnog een opt-out | Direct |

De 7 dagen zijn de controletermijn: tijd om een fout in de merge of een vraag van de PO op te vangen. Daarna is de kopie voor de analyse niet meer nodig (§ 44b lid 2 UrhG). Of 7 en 30 dagen verdedigbaar zijn, is advocaatvraag 5.

**Wat blijft bewaard** (openbaar, in `data/`):
- `url`, `fetched_at`, `content_hash` (SHA-256 van de genormaliseerde platte tekst);
- per bewijsstuk: `quote_hash` (SHA-256 van de genormaliseerde zin) en `locator` (`{ "para": 12, "sent": 2 }`, geldig voor die `content_hash`);
- een regel in een nieuwe append-only log `data/reviews/retention.jsonl`: `{ "review_id", "content_hash", "fetched_at", "deleted_at", "reason" }`. Zo is aantoonbaar dat er gewist is.

Wat **niet** blijft: een tekstfragment-anker (`#:~:text=…`). Dat bevat zelf woorden uit de review. Het anker wordt alleen lokaal gemaakt, voor de PO. Op de site linken we naar de gewone URL. Wil de PO later toch een anker van een paar woorden op de site: zie open punt O6.

Na het wissen kan de PO een goedgekeurde score nog controleren: de pagina opnieuw ophalen, normaliseren en kijken of de zin met dezelfde `quote_hash` er nog in staat.

### 1.4 Andere kopieën die we vaak vergeten
| Kopie | Maatregel |
|---|---|
| Time Machine | De privémap uitsluiten (`tmutil addexclusion ~/comparun-private`) |
| iCloud Drive (Bureaublad en Documenten) | De privémap niet onder `~/Desktop` of `~/Documents` zetten |
| Sessielogboeken van Claude Code (`~/.claude/projects/…`) | Daarin staat de opgehaalde tekst ook. Voorstel: de PO stelt een korte bewaartermijn in (`cleanupPeriodDays`) of wist de logboeken van extractiesessies mee met de privémap. Open punt O4 |
| De API van Anthropic | Bewaar- en trainingsvoorwaarden zijn niet gecontroleerd (rapport). Open punt O4 |
| De beschrijving en commentaren van de PR | Geen citaten. Alleen item-id's en scores |

Het wissen gebeurt met een script in de repo, bijv. `scripts/private-prune` (bevat zelf geen tekst). De vaste Claude Code-opdracht draait het **aan het begin en aan het eind** van elke sessie en schrijft daarna de regels in `retention.jsonl`.

### 1.5 Hoe de PO het bewijs nog ziet
1. Claude Code haalt de review op en zet de tekst in `$COMPARUN_PRIVATE_DIR/reviews/{review_id}/source.txt`, met `meta.json` (URL, tijdstip, `content_hash`).
2. De extractie schrijft twee bestanden:
   - **openbaar**: `data/reviews/extractions/{review_id}.extraction-v2.json`, zonder brontekst;
   - **privé**: `$COMPARUN_PRIVATE_DIR/reviews/{review_id}/evidence.json`, met per `evidence_id` de letterlijke zin, de taal, een interne vertaling en een lokaal tekstfragment-anker.
3. De overlapcontrole (§1.6) draait lokaal tegen `source.txt`.
4. Claude Code maakt een lokaal overzicht (`review.html`) met per onderdeel: het voorstel, het citaat, de link die naar de plek in het artikel springt, en de uitslag van de overlapcontrole.
5. De PO beslist in de sessie. Claude Code schrijft de beslissingen in `data/reviews/decisions.jsonl` en opent een PR **zonder citaten**.
6. Na de merge loopt de termijn uit §1.3.

### 1.6 Hoe CI toetst dat er geen brontekst in `data/` komt
CI ziet de brontekst nooit. De controle zit dus in de **vorm** van de data, plus een bewijs dat de lokale overlapcontrole gedraaid heeft.

| Check | Hoe | Soort |
|---|---|---|
| Strikte schema's | Alle Zod-schema's onder `data/reviews/**`, `data/observations/reviews/**`, `data/texts/**` en `manual/spec_values.csv` zijn `.strict()`: onbekende velden laten de check falen. Er bestaat geen veld voor brontekst | Blokkerend |
| Verboden veldnamen | Script `check-no-source-text` loopt over alle sleutels en CSV-kolommen in `data/`. Faalt op `text`, `quote`, `quotes`, `excerpt`, `snippet`, `raw`, `body`, `html`, `transcript`, `translation_*`, `evidence_text`, `note`. Een vaste uitzonderingslijst: `quote_hash`, `quote_permission`, `text_en`, `text_nl` (alleen in `data/texts/`) | Blokkerend |
| Lengte van eigen tekst | `text_en` en `text_nl` van pros en cons ≤ 90 tekens; samenvattingsregels ≤ 140 tekens; `title` ≤ 200 tekens | Blokkerend |
| Aanhalingstekens | Een tekstwaarde in `data/` met `"`, `“`, `”`, `„` of `«` faalt. Eigen tekst heeft geen citaat nodig | Blokkerend |
| Overlapcontrole gedraaid | Elke extractie en elk `shoe_text`-voorstel heeft `overlap_check: { "method", "threshold", "max_shared_run", "passed": true, "against": [content_hash…] }`. Ontbreekt het of is `passed` onwaar, dan faalt de check. De drempel komt van QA (opdracht punt 5; het rapport noemt 5 à 6 woorden) | Blokkerend |
| Citaatbestanden alleen met toestemming | Alleen bij optie C (§2): een bestand in `data/reviews/quotes/` mag alleen bestaan als de bron `quote_permission = ja` heeft | Blokkerend |
| Lengte van de PR-diff in `data/reviews/` | Waarschuwing als één extractie > 8 KB is (verwacht ca. 3 KB zonder citaten) | Waarschuwing |

Wat CI **niet** kan: zien of een eigen zin toevallig een kenmerkende formulering overneemt zonder aanhalingstekens. Dat vangen de lokale overlapcontrole en de toets van de PO ("geen kenmerkende formuleringen overgenomen", de *Perlentaucher*-toets) af.

Voor `docs/`: geen echte citaten in voorbeelden, alleen verzonnen zinnen. Dat is een afspraak voor alle agents, geen CI-check (zie §4.4: er staan er nu al twee op `main`).

---

## 2. Gevolgen per citaatoptie

### 2.1 De drie opties
| | A. Geen citaten publiceren | B. Citaten op de site, opslag buiten de openbare repo | C. Citaten alleen met toestemming |
|---|---|---|---|
| Site | Per reviewer: naam, medium, datum, bereik per kenmerk, link | Als nu: citaat naast de eigen score | Citaat alleen bij bronnen met toestemming, naast de eigen score |
| Juridisch risico (rapport) | Laag | Citaatrisico blijft (vragen 1 en 2). Alleen het repo-risico (vraag 6) valt weg | Laag, zolang de toestemming publicatie, vertaling en de openbare dataset dekt |
| Techniek | Eenvoudigst. Past bij ADR-0009 | Moeilijk: Cloudflare Pages bouwt uit de openbare repo. De build moet citaten ophalen uit een privé-plek met een secret in Pages. Citaten moeten blijven bestaan zolang ze online staan, dus geen wistermijn | Klein: één extra bestand per review en een vlag per bron |
| Bewaartermijn | §1.3 voor alles | Bewijs §1.3; gepubliceerde citaten zolang ze online staan | Bewijs §1.3; het citaat met toestemming zolang de toestemming geldt |
| Advies | **Ja, nu** | Nee | **Ja, per bron die meedoet** |

**Advies: A nu, plus C per bron.** Dat is ook de voorkeur van de PO. B raad ik af: het lost het grootste risico (het citaat zelf) niet op en maakt de build ingewikkelder.

### 2.2 Velden bij A + C
| Veld nu | Bij A + C |
|---|---|
| `quote` (entiteit) | Wordt **`evidence`**, privé. Velden: `evidence_id`, `review_id`, `text`, `lang`, `para`, `sent`, `quote_hash`, interne vertaling. Niet in `data/` |
| Openbare verwijzing | Nieuw: `evidence_ref` = `{ evidence_id, quote_hash, locator }` in de extractie |
| `subjective_score.quote_ids` | Wordt `evidence_ids` (≥ 1). Verwijst naar de privé-`evidence` en de openbare `evidence_ref` |
| `shoe_comparison.quote_id`, `review_pro_con.quote_id` | Worden `evidence_ids` |
| `spec_value.quote` (P3, `reviewer_meting`) | Vervalt; wordt `evidence_ref`. Het gemeten getal is een feit en blijft openbaar |
| `quote.purpose` `bewijs` / `uitgelicht` | Vervalt. `uitgelicht` bestaat niet meer als losse blurb |
| `quote.translation_en`, `translation_nl` | Vervallen in de openbare data. Alleen een interne vertaling voor de PO (privé) |
| `quote.evidence_url` met `#:~:text=` | Alleen lokaal voor de PO. Openbaar blijft `review.url` |
| Extractie `highlight_quote_id` | Vervalt |
| Extractie `scores[].note`, `flags_for_po` | Naar het privébestand (vrije tekst kan brontekst bevatten) |
| Nieuw: `source.quote_permission` | `nee` (standaard) of `ja`. Afgeleid uit `source_consent` |
| `source_consent.scope` (vrije tekst) | Wordt gestructureerd: `consent_scores`, `consent_link`, `consent_quote`, `consent_translate`, `consent_public_dataset` (ja/nee elk). `quote_permission = ja` alleen als `consent_quote` én `consent_public_dataset` ja zijn |
| Nieuw (alleen C): `published_quote` | Bestand `data/reviews/quotes/{review_id}.quote-v1.json`: max. **1 citaat per review**, verplicht gekoppeld aan één `attribute_key` met een goedgekeurde score, `text`, `lang`, `translation_en/_nl` alleen als `consent_translate = ja`, gelabeld "vertaling: Comparun". Eigen bestand, zodat CI het per bron kan toetsen en het bij intrekken in één keer weg kan |
| Datacheck §10 "elke gepubliceerde score heeft een citaat" | Wordt "heeft ≥ 1 `evidence_ref` en is goedgekeurd" |
| Contract ShoeDetail "reviewers met uitgelicht citaat" | Wordt "reviewers met naam, medium, datum, bereik per kenmerk en link; optioneel één citaat bij een kenmerk (C)" |
| Nieuw: `review.authors` | Namen van de testers zoals in het artikel, voor de naamsvermelding |

### 2.3 Concrete wijzigingen in `docs/data-model.md` (na besluit)
1. §2 diagram: `quote` → `evidence` (privé, gestippeld) en `published_quote` (alleen C).
2. §3.2 `spec_value`: `reviewer_meting` "met bron-URL en citaat" → "met bron-URL en `evidence_ref`".
3. §3.2 `subjective_score`: `quote_ids` → `evidence_ids`; regel "elk max. één zin" verhuist naar de privé-`evidence`.
4. §3.3 `source`: `quote_permission` erbij; opt-outcheck uitbreiden met voorwaarden (opdracht punt 1, ander werk).
5. §3.3 `source_consent`: `scope` gestructureerd (5 ja/nee-velden).
6. §3.3 `review`: `fetched_at`, `authors` erbij; `content_hash` = hash van de genormaliseerde platte tekst.
7. §3.3 `quote`: vervangen door `evidence` (privé) + `evidence_ref` (openbaar) + `published_quote` (C).
8. §3.3 `shoe_comparison` en `review_pro_con`: `quote_id` → `evidence_ids`; `review_pro_con` wordt een sleutel (§3).
9. Nieuw §3.5: `retention.jsonl` en de bewaartermijn.
10. §5.2: het voorbeeld met pilotwaarden van BITR verwijderen (D41).
11. §10: de checks uit §1.6 erbij; "heeft een citaat" aanpassen.
12. §11: ShoeDetail aanpassen (zie 2.2).
13. §12: P14 (vertaling van citaten) vervalt voor A; voor C geldt het alleen met `consent_translate`. P3: "citaat" → `evidence_ref`.

### 2.4 Concrete wijzigingen in de rubric: `rubric-v2` en `extraction-v2`
Een nieuwe versie, want regel 5 en het schema veranderen (rubric §8).
1. §1 (vóór de extractie): regel 3 uitbreiden met de voorwaardentoets (kopiëren, compileren, aggregeren, scrapen, "substitute for the service") en een verwijzing naar de vastgelegde voorwaarden met URL en datum.
2. §2 regel 5 wordt: "Elk oordeel heeft bewijs: één letterlijke zin in de originele taal, **alleen intern** voor de controle door de PO. Openbaar staan alleen de URL, de hash en de plaats van de zin. Het bewijs wordt gewist volgens de bewaartermijn."
3. §2 nieuwe regel: "Eigen woorden. Geen reeks van ≥ N woorden uit de brontekst in pros, cons of samenvatting (N van QA). De overlapcontrole draait vóór de PR."
4. §2 regel 4 (tegenspraak binnen de bron): "een citaat per tester" → "een bewijs per tester".
5. §4: de rij "Uitgelicht citaat" vervalt. Bij C: "Citaat met toestemming: max. 1 per review, bij het kenmerk waar de PO voor kiest, altijd naast onze score".
6. §4: pros en cons worden sleutels uit een vaste lijst (§3).
7. §6: vergelijkingen met `evidence_ids` in plaats van "citaat en URL".
8. §7: schema `extraction-v2`:
   - `quotes[]` weg; `evidence_refs[]` erbij (`evidence_id`, `quote_hash`, `locator`);
   - `highlight_quote_id`, `scores[].note`, `flags_for_po` weg (naar privé);
   - `pros[]`/`cons[]` → `pro_con_keys[]`;
   - `overlap_check` erbij;
   - `review.fetched_at` erbij;
   - het voorbeeld met een echte BITR-zin vervangen door een verzonnen review.
9. Nieuw privéschema `evidence-v1` (staat in de repo als schema, de inhoud niet).
10. `summary-v1` → `summary-v2`: met `overlap_check`; invoer is alleen goedgekeurde data (scores, sleutels, specs), geen ruwe tekst.

### 2.5 Gevolgen voor de brief en het design system
| Waar | Nu | Bij A + C |
|---|---|---|
| Brief (MVP-regel) | "met een kort citaat per reviewer (met vertaling als het in een andere taal is)" | Bijv. "per reviewer naam, medium, datum, bereik en link; een kort citaat alleen bij reviewers die daar toestemming voor geven". Wijziging door de PO |
| Besluitenlog A9.3 | Citaten op de site, met vertaling | Herzien door de PO |
| `Quote` (design system §8.9) | Uitgelicht citaat per reviewer | Niet in de MVP-pagina's zolang geen bron toestemming heeft. Bij C: alleen binnen de uitleg van een score ("Waarom 7–9?"), nooit los, met bron, datum, link en "vertaling: Comparun". Geen logo's. UX beslist over de vorm |
| Voorbeeld in §8.9 | Een echte zin van BITR, toegeschreven aan WearTesters | Vervangen door een verzonnen zin (fout in de toeschrijving en een bron die afvalt) |

---

## 3. Geen samenvatting per review publiceren

| Entiteit | Nu | Voorstel |
|---|---|---|
| `review_pro_con` | Per review, vrije tekst EN/NL, met citaat. Komt in de openbare repo | **Sleutels uit een vaste lijst**, geen vrije tekst. Bijv. `dikke_tong`, `zwaar_voor_gewicht`, `goede_grip`, `rocker_soepel`. De lijst groeit via een PR (EN/NL-labels door UX). Een punt zonder sleutel gaat als vrije tekst naar het privébestand, met een voorstel voor een nieuwe sleutel. Zo staat er per review geen samenvatting in de repo, maar kan de site wel zeggen "genoemd door 3 van 5 reviewers" (rapport: geaggregeerde informatie is het sterkst) |
| `shoe_text` | Per schoen, vrije tekst EN/NL | Blijft. Gemaakt **uit goedgekeurde data** (bereiken, sleutels met hun aantallen, specs), niet uit ruwe tekst. Met `overlap_check` tegen de brontekst zolang die er nog is |
| `shoe_text` bij n = 1 reviewer | – | Een "samenvatting per schoen" met één reviewer is in feite een samenvatting van die review. Voorstel: pros en cons alleen als sleutels met "1 reviewer", en de samenvatting gebaseerd op specs en scores. Open punt O3 |
| Site per reviewer | Uitgelicht citaat + links | Reviewer, medium, datum, bereik per kenmerk, link. Geen tekst per review |

### 3.1 Scores die overlopen naar een andere versie
Het model klopt grotendeels: een `review` hoort bij één `shoe_version` (`version_id`), de consensus (§5.2) is per versie, en andere versies van hetzelfde model vallen uit de top 3 (P8). Wat ontbreekt, zijn checks:

| Risico | Check (voorstel) |
|---|---|
| `subjective_score.version_id` ≠ `review.version_id` | Blokkerend. Of beter: `version_id` alleen op de review, de score erft die |
| Review van "Vomero 18" gekoppeld aan de GTX-variant of de voorganger | De koppeling van review aan versie keurt de PO goed als eigen onderdeel. De titel of URL noemt een andere versie → markering voor de PO |
| Een build-functie vult een ontbrekend bereik aan uit de voorganger of de variant | Verboden. Test: een versie zonder eigen reviews heeft `source_count = 0` voor reviewers |
| `shoe_comparison` | `version_a_id` moet gelijk zijn aan `review.version_id` (blokkerend). B krijgt nooit een score uit de vergelijking: die is alleen voor de kalibratie van de likeness (A6.5) en voor "wat is nieuw". Toon een vergelijking alleen op de pagina van A, met de reviewer erbij |

---

## 4. PR #13 (pilot Vomero 18)

### 4.1 Feiten
- De pilot gebruikte `rubric-v0`. Die is vervangen door `rubric-v1`.
- Van de lessen 1–16 zitten er 12 al in `rubric-v1`, `data-model.md` of ADR-0004 (o.a. `evidence_kind`, P1, `tdm_opt_out`, stabiliteit als gevoel, `fit_length`, P10, de oorspronkelijke prijs, alleen geschreven reviews, toetsing per kanaal). Open zijn les 5 (referentieschoenen per anker), les 8 en 15 (`overall_rating` van de reviewer, via JSON-LD) en les 14 (YouTube Data API).
- Na D41 blijft alleen WearTesters over (n = 1). WearTesters wordt nu getoetst; de uitkomst is **onbekend**. Volgens de spelregels gebruiken we de bron niet zolang die toets niet rond is.
- De PR-branch `docs/pilot-vomero-18` is openbaar. Het verslag bevat ca. 15 letterlijke zinnen uit de reviews, vooral van BITR, met namen van testers.
- De ruleset `main-protection` geldt alleen voor `main`. De pilotbranch verwijderen kan dus gewoon.

### 4.2 Afweging
| | (a) Herzien met n = 1 | (b) Sluiten, lessen bewaren |
|---|---|---|
| Wat het nog leert | Weinig: geen consensus, geen tegenspraak, geen uitschieter met één bron | De lessen zijn al verwerkt |
| Kan het nu? | Nee: WearTesters is nog niet getoetst | Ja |
| Citaten | Moeten er toch uit (A) | Verdwijnen van de branch |
| Werk | Herschrijven naar `rubric-v2` | Klein |

**Advies: (b) sluiten.** En dan:
1. Een kort, citaatvrij bestand `docs/pilots/2026-11-vomero-18-lessen.md`, via een gewone PR: de 16 lessen in eigen woorden, per les waar hij is verwerkt (rubric-regel of P-nummer) of dat hij nog open is, de Nike-specs (feiten van de fabrikant) en de telling uit de inventaris van datapunten (alleen aantallen). Geen scores van BITR (D41) en geen scores van WearTesters zolang de toets loopt.
2. Een sluitcommentaar op PR #13 zonder citaten, met een link naar dat bestand.
3. De branch verwijderen (`git push origin --delete docs/pilot-vomero-18`; geen force-push). Dit doet de PO of de PM.
4. De **eerste echte extractie met `rubric-v2`** wordt de nieuwe pilot, zodra minstens één bron de toets heeft gehaald. Dat test meteen de privémap, de overlapcontrole en de PR zonder citaten.

### 4.3 Wat er in de geschiedenis blijft
Ook na het verwijderen van de branch blijven de commits bereikbaar via de PR (`refs/pull/13/head`) en het tabblad "Files changed".
| Optie | Effect | Kosten |
|---|---|---|
| 1. Sluiten + branch verwijderen | Niet meer zichtbaar in de branches; via de gesloten PR nog wel te vinden | €0 |
| 2. Daarnaast GitHub Support vragen de PR en de gecachte weergaven te verwijderen | Echt weg, maar GitHub beslist of en wanneer | €0 |
| 3. Repo tijdelijk privé | Breekt de gratis CI en de ruleset (ADR-0002) | Niet doen |

Voorstel: optie 1 nu. Optie 2 alleen als de advocaat (vraag 6) dat nodig vindt of een bron erom vraagt.

### 4.4 Hetzelfde probleem op `main`
Op `main` staan al twee echte citaten van BITR:
- `docs/rubric-v1.md` §7: een zin van BITR met een Nederlandse vertaling (precies het riskantste type: vertaling van een bron die afvalt);
- `docs/design/design-system.md` §8.9: dezelfde zin, toegeschreven aan WearTesters.

Voorstel: in de PR van `rubric-v2` en in een PR van UX vervangen door verzonnen zinnen. De geschiedenis van `main` blijft (geen force-push); daarvoor gelden dezelfde opties als in §4.3.

---

## 5. Open punten voor de PM en de PO
| # | Punt | Wie |
|---|---|---|
| O1 | Besluit citaatoptie: A nu + C per bron (advies), en daarmee de wijziging van de brief, A9.3 en P14 | PO |
| O2 | Bewaartermijn: 7 dagen na de beslissings-PR, max. 30 dagen na ophalen. Akkoord, of eerst advocaatvraag 5? | PO |
| O3 | `shoe_text` bij n = 1 reviewer: alleen specs + scores + sleutels, of geen samenvatting tot n ≥ 2? | PO |
| O4 | Kopieën buiten onze map: bewaartermijn van de Claude Code-logboeken op de Mac, en de bewaar- en trainingsinstellingen van Anthropic (niet gecontroleerd) | PO, DevOps |
| O5 | Toestemmingsverzoek (opdracht punt 7) ook laten vragen om opname in de openbare dataset (`consent_public_dataset`), anders werkt C alleen met optie B-opslag | PM |
| O6 | Een tekstfragment-anker van max. 4 woorden op de site, zodat de lezer naar de plek springt? Standaard nee | PO, advocaat |
| O7 | PR #13 sluiten en de branch verwijderen; GitHub Support alleen na advies | PO |
| O8 | Vaste lijst met pro/con-sleutels: backend stelt voor, UX levert de EN/NL-labels | PM |
| O9 | `docs/sources/2026-12-reviewers-geschreven.md` en het voorbeeld in data-model §5.2 en de ADR-0009-spike (`spec_values.csv` met `bitr`) noemen BITR nog als bron. Bijwerken na D41 | PM, backend |
| O10 | Afspraak voor alle agents: geen echte citaten in `docs/` en in PR-teksten | PM (TEAM.md) |
