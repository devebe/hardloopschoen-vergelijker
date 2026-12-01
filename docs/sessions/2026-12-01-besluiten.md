# Besluitenlog datamodel-sessie

_Bijgehouden door de PM tijdens de sessie (zie het [sessieplan](2026-12-datamodel-sessie.md)). Elke regel is direct na het besluit vastgelegd, zodat de sessie kan worden onderbroken en hervat._

## Voorstart, 30 november 2026

| # | Onderwerp | Besluit | Vastgelegd in |
|---|---|---|---|
| V1 | Pilot vóór de sessie | De PO wil eerst een aantal YouTube-reviews van de **Nike Vomero 18** analyseren, als test van de werkwijze (ADR-0001) en van de conceptrubric | dit log |
| V2 | YouTube-transcripts | De PO wil transcripts gebruiken, alleen om datapunten te extraheren en een consensus te bepalen. Geschreven reviews blijven welkom. Het terugverwijzen naar video's en artikelen is een kernwaarde | ADR-0003 (**geaccepteerd**) |
| V3 | Tegenspraak tussen bronnen | Eén stem per reviewer (artikel + video = één bereik). Video en tekst wegen even zwaar. Tegenspraak blijft zichtbaar als bereik. Uitschieters (≥ 3 punten) en interne tegenspraak worden gemarkeerd voor de PO | ADR-0003; de exacte regel volgt bij A4 |
| V4 | Pilot starten | Backend voert de pilot Vomero 18 uit (3–5 reviewers, conceptrubric). De PO keurt de scores goed | dit log |
| V5 | Pilot als input voor het datamodel | De pilot is een **input voor het datamodel**: welke datapunten reviewers echt leveren bepaalt mede de kenmerkenlijst (A3), de reviewerregels (A4) en de likeness (A6). Na de pilot volgt een **inventaris van datapunten**: alles wat reviewers noemen, ook buiten de rubric (bijv. pasvorm, hielkap, rocker, ademend vermogen, vergelijkingen met andere schoenen), met hoe vaak, hoe meetbaar en of het een kenmerk wordt | dit log; wordt gebruikt bij A3, A4, A6 |
| V6 | Uitkomst pilot (PR #13) | Maar 2 reviewers bruikbaar. YouTube gaf direct HTTP 429. Doctors of Running, Road Trail Run, Runner's World en The Running Channel sluiten AI uit in robots.txt (opt-out, ADR-0003). **Risico** voor de reviewer-bereiken uit de brief | dit log; risico in STATUS |
| V7 | Vervolg reviewer-data | De PO wil specifiek **Ben Parkes** en **Sagasu Running** proberen. Backend doet één beheerste poging per video (geen omzeiling) en zoekt eerst een geschreven versie. Daarna de inventaris van datapunten (V5). Toestemming van reviewers vragen (ADR-0003 optie 4) blijft open als agendapunt | dit log |
| V8 | Uitkomst vervolg (PR #13) | Ben Parkes: weer HTTP 429, gestopt. Sagasu Running: geen poging. Geen van beiden heeft een geschreven versie of een opt-out. YouTube-transcripts zijn vanaf de machine van de PO **in de praktijk niet bruikbaar**. De inventaris van datapunten is klaar (`docs/pilots/2026-11-vomero-18-datapunten.md`), met een voorstel voor A3 | dit log; input voor A3/A4/A6 |
| V9 | **Alleen geschreven reviews** | De PO heeft op 30 november besloten: **reviewer-scores komen alleen uit geschreven reviews.** Geen YouTube-transcripts meer. Video's blijven als bron gelinkt (kernwaarde: terugverwijzen). _Correctie: dit besluit is in de Remote Control-sessie genomen maar toen niet vastgelegd; vastgelegd op 1 december._ Gevolg: ADR-0003 wordt vervangen (ADR-0004) | dit log; ADR-0004 |
| V10 | ADR-0004 | **Geaccepteerd** (1 december). Video-only reviewers (bijv. Ben Parkes, Sagasu Running) worden gelinkt bij de schoen, niet gescoord | ADR-0004 |
| V11 | Opschonen pilot | De pakketten uit de pilot (`yt-dlp` met `curl-impersonate`, `deno`, `python@3.15` en bijbehorende bibliotheken) zijn van de Mac van de PO verwijderd. `uv` en `gh` blijven. Gevolg: `python3` valt terug op de macOS-stub, die om de Command Line Tools vraagt | dit log |
| V12 | YouTube Data API | **Geen YouTube API.** Met ADR-0004 halen we niets van YouTube op; reviews komen alleen uit geschreven bronnen. Het aantal abonnees (toelatingsregel ≥ 5.000) wordt bij het toelaten van een reviewer handmatig gecontroleerd en met datum vastgelegd. _(Eerder in deze sessie akkoord gegeven op een API-sleutel; door de PO ingetrokken)_ | dit log; ADR-0004 |


## Sessie, 1 december 2026

| # | Onderwerp | Besluit | Vastgelegd in |
|---|---|---|---|
| A1 | Startmerken | **Puma, Nike, Saucony**; On als reserve. Saucony onder voorbehoud van een korte spike (specs niet in de server-HTML). Nike-stack via handmatige invoer van de fabrikantpagina of een labwaarde (O3, volgt bij A3) | dit log; datamodel-ADR |
| A2.1 | Versie = schoen (O5) | **Elke versie is een eigen schoen** (Pegasus 41 en 42 apart): eigen pagina, specs en reviews, gekoppeld via `predecessor_id`. Onderbouwing uit de pilot: Vomero 18 heeft +6 mm stack en +19% gewicht t.o.v. de 17 | dit log; datamodel-ADR |
| A2.2 | Voorganger | De voorganger lijkt niet altijd op de nieuwe versie. Daarom komt er een **aparte vergelijking voorganger ↔ huidige versie** (eigen tabel), los van de 3 meest gelijkende schoenen. Open: valt de voorganger uit de top 3, en hoort de tabel in de MVP (wijziging brief, detailpagina)? | dit log; datamodel-ADR; UX-spec detailpagina |
| A2.3 | Colorways (O6, deels) | **Colorways niet in de MVP.** Eén productfoto per versie (van de merkwebsite). Uitwerking PM: geen `colorway`-entiteit in de MVP; de fabrikantcodes en GTIN's van een versie komen als lijst op `shoe_version` (nodig om aanbiederpagina's te matchen). Beschikbaarheid wordt per versie geaggregeerd ("minstens één colorway op voorraad"). Colorways met eigen foto's volgen na de MVP | dit log; datamodel-ADR |
| A2.4 | Varianten en verwante modellen (O7) | **GTX en Trail zijn eigen schoenen** (eigen pagina, specs en reviews), gekoppeld aan de basisversie via `variant_of`. **Vomero Plus en Vomero Premium zijn eigen schoenen** met andere eigenschappen dan de Vomero 18: een apart `shoe_model`, geen variant. Uitwerking PM (voorstel): Wide is geen eigen schoen maar een breedte-optie van de versie | dit log; datamodel-ADR |
| A2.5 | Varianten in de likeness | **GTX-versies doen mee** in de 3 meest gelijkende schoenen. **Trail blijft apart**: geen alternatief voor een wegschoen (ondergrond als filter, zie O14 bij A5). Uitwerking PM: de uitlegzin benoemt een GTX-variant expliciet (bijv. "zelfde schoen met waterdichte upper") | dit log; datamodel-ADR |
| A2.6 | Heren/dames (O6) | **Eén pagina per versie, met een toggle heren/dames** op de detailpagina voor de waarden die per gender verschillen (gewicht, maatbereik, foto). Een damesmodel dat echt anders is (andere leest of foam) wordt een eigen schoen. Uitwerking PM: beschikbaarheid wordt met gender opgeslagen (Nike heeft aparte pagina's per gender), zodat de toggle die ook kan tonen; het ontwerp van de toggle is aan UX | dit log; datamodel-ADR; UX-spec detailpagina |
| A2.7 | Voorganger en top 3 | **De voorganger valt uit de 3 meest gelijkende schoenen.** Hij krijgt alleen de aparte vergelijking (A2.2) | dit log; datamodel-ADR |
| A2.8 | Brief: beschikbaarheid | Brief aangepast: "per model per land" → **"per versie per land"** (akkoord PO) | `docs/PRODUCT_BRIEF.md` |
| A2.9 | Voorganger-tabel in de MVP | **Optie B**: een tabel "wat is nieuw" met alleen objectieve specs (stack, drop, gewicht, foam, plaat), alleen als de voorganger in de database staat. Reviewer-scores van de voorganger volgen na de MVP. Brief aangepast (detailpagina) | `docs/PRODUCT_BRIEF.md`; datamodel-ADR; UX-spec detailpagina |
| A3.1 | Subjectieve kenmerken en schaal (O8) | **7 kenmerken**: demping, responsiviteit, zachtheid (nieuw, los van demping), stabiliteit (gevoel) (was: steun), zoolduurzaamheid (alleen met bewijs uit ervaring of meting; een verwachting wordt pro/con), breedte voorvoet (nieuw), afwikkeling (nieuw). **Schaal 1–10, gehele getallen, als bereik**; per bron max. 3 punten breed. Alleen pro/con: grip, ademend vermogen, tongdikte, hielslip, gewichtsbeleving, prijs-kwaliteit | dit log; datamodel-ADR; rubric v1 |
| A3.2 | Objectieve kenmerken | Stack hiel en voorvoet (mm), drop (mm; anders berekend, gelabeld als schatting), gewicht (g + referentiemaat/-systeem/-gender), **foam-naam (marketingnaam, bijv. ReactX) en foam-type (EVA / TPU / PEBA / supercritical-EVA / blend / onbekend) als twee aparte kenmerken**, materiaal upper, ondergrond (weg / trail / hybride), steuntype (neutraal / stabiliteit), plaat (geen / nylon-TPU / carbon), rocker (ja/nee), rubberdekking buitenzool (volledig / zones / minimaal), breedte-opties, opgegeven levensduur (km, optioneel). Plus **maatadvies** uit reviewer-consensus (klein / normaal / groot), geen score. Uitwerking PM: een schoen kan meerdere foams hebben (bijv. twee lagen); foam-naam is daarom een lijst, en het type wordt per naam bepaald via een redactionele mapping | dit log; datamodel-ADR |
| A3.3 | Gebruik | **Een set** in plaats van één categorie (bijv. rustig + lang + herstel). Tempo-geschiktheid volgt uit de set | dit log; datamodel-ADR |
| A3.4 | Ontbrekende fabrikantwaarden (O3) | Volgorde: (a) handmatige invoer vanaf de fabrikantpagina met bron-URL, (b) labwaarde, gelabeld "labmeting" (afhankelijk van A4: hergebruik toegestaan?), anders leeg. De fabrikant overschrijft zodra die publiceert | dit log; datamodel-ADR |
| A3.5 | Samenvattingscijfers (O9) | Bovenaan de detailpagina: **demping, responsiviteit, drop, gewicht** (≈ in de maat van de gebruiker, volgt de heren/dames-toggle) + de labels **ondergrond** en **gebruik**. Alle overige kenmerken staan in de diepere details eronder ("stats for nerds", al in de brief) | dit log; datamodel-ADR; UX-spec detailpagina |

## Open agendapunten
- **Toegang tot reviewers**: beslist in V9 (alleen geschreven reviews). Bij A4 nog open: startlijst, minimum aantal bronnen voor een bereik, labdata.

- A2: **afgerond**.
- A3: **afgerond**.
- A4 t/m A10: open.
