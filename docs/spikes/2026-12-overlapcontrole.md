# Spike: overlapcontrole op de LLM-uitvoer (december 2026)

_Opgesteld door QA op 21 december 2026, voor punt 5 van de opdracht "databeleid na het juridisch onderzoek". Bijlage bij het databeleid voor reviews (ADR in voorbereiding, zie ADR-0004 en ADR-0009). Status: **voorstel**, ter beslissing door de PO._

## Vraag
Hoe weigeren we automatisch gepubliceerde LLM-teksten (pros & cons, de samenvatting van 4 regels, uitlegzinnen; `review_pro_con`, `shoe_text`, `docs/data-model.md` §3) die te veel letterlijk overnemen van de reviewtekst?

Achtergrond: BGH *Perlentaucher* (`docs/legal/2026-12-juridische-toets-notities/auteursrecht_citaatrecht.md`). De inhoud in eigen woorden weergeven mag. Kenmerkende formuleringen overnemen, of zinnen schrappen en woorden herschikken, mag niet. Een tekst als citaat markeren lost dat niet op. Het rapport (`docs/legal/2026-12-juridische-toets-reviewaggregatie.md`, Maatregelen) noemt als eigen inschatting, dus niet uit een bron, een markering bij meer dan 5 à 6 opeenvolgende identieke woorden. Dit voorstel werkt dat uit. **Het is geen juridische norm.** Een tekst die door de check komt, is daarmee niet "veilig". De check vangt alleen de grove gevallen af. Het oordeel blijft bij de PO-controle.

## 1. Methode

### 1.1 Normalisatie (bron en uitvoer gelijk)
| Stap | Regel | Waarom |
|---|---|---|
| 1 | Unicode NFKD, diakritische tekens weg (`miękka` → `miekka`, `está` → `esta`) | PL/ES/NL-varianten gelijk behandelen |
| 2 | Kleine letters | |
| 3 | Apostrofs weg (`doesn't` → `doesnt`), koppeltekens worden spatie (`lock-down` → `lock down`) | Spelvarianten geven anders schijnverschil |
| 4 | Alle overige leestekens en aanhalingstekens worden spatie. Zinsgrenzen vervallen. | Een overname die over twee bronzinnen loopt, telt ook mee |
| 5 | Getallen (`4,5`, `10`, `280`) worden `<num>`, eenheden (`mm`, `g`, `oz`, `km`, `mi`) worden `<unit>` | Specs en afstanden zijn feiten |
| 6 | Vaste termen (lijst §1.2, langste eerst) worden `<t>` | Vaktermen en namen geven anders vals alarm |
| 7 | Splitsen op witruimte, dat geeft tokens | |

**Placeholders (`<num>`, `<unit>`, `<t>`) tellen niet mee in de lengte van een overlap, maar onderbreken die ook niet.** "The upper hugs the midfoot" blijft dus één reeks. Een schoennaam of vakterm ertussen voegen is zo geen manier om de check te omzeilen.

### 1.2 Lijst met vaste termen (in config, met versienummer)
| Groep | Voorbeelden |
|---|---|
| Namen | Alle `brand.name`, modelnamen en versienamen uit de database (automatisch) |
| Specs | stack height, heel-to-toe drop, drop, offset, weight |
| Onderdelen | midsole, outsole, upper, heel counter, toe box, tongue gusset, plate, carbon plate, rocker, foam, supercritical foam, PEBA, EVA, TPU |
| Gebruik (rubric-waarden) | daily trainer, easy days, easy runs, long run(s), tempo, intervals, race day, recovery |
| NL | tussenzool, buitenzool, bovenwerk, hielkap, teenbox, plaat, carbonplaat, demping, duurloop/duurlopen, wedstrijd |
| ES / PL | mediasuela, suela, placa de carbono, espuma, rodaje · podeszwa, pianka, płytka karbonowa, cholewka |

De lijst bevat alleen woorden die een loper ook zonder bron zou gebruiken. Losse vaste uitdrukkingen ("true to size") staan er niet in. Die worden eventueel een waarschuwing, en de PO beslist. Een vals alarm los je op door de term via een PR aan de lijst toe te voegen, niet door de uitkomst handmatig te overrulen.

### 1.3 Twee maten per tekstveld
| Maat | Definitie | Vangt |
|---|---|---|
| **R: langste gemeenschappelijke reeks** | Het grootste aantal opeenvolgende identieke tokens tussen uitvoer en bron, zonder placeholders. Een reeks met minder dan 2 inhoudswoorden (geen stopwoord, met een stopwoordenlijst per taal) telt niet. | Een letterlijk overgenomen zinsnede |
| **C: dekking** | Het aandeel van de echte tokens in een uitvoerzin dat in een 3-gram zit dat ook in de bron staat. Alleen voor zinnen met **≥ 8** echte tokens. | Mozaïek: losse stukjes bron achter elkaar gezet, met geschrapte woorden of een andere volgorde |

- **Bron = alle reviews uit `based_on`.** R is het maximum over de bronnen. C wordt berekend tegen de **vereniging** van de bronnen, zodat ook een mozaïek uit twee reviewers wordt gevangen.
- Elke taalvariant (`text_en`, `text_nl`) en elke zin wordt apart gecontroleerd.
- Rekenwerk: dynamisch programmeren O(n·m). Een review van ca. 5.000 tokens tegen een uitvoer van 100 tokens kost een fractie van een seconde. Geen externe dienst, geen LLM.

### 1.4 Vertaalde overname
Een NL-zin die een EN-bronzin woordelijk vertaalt, geeft bij een directe vergelijking R ≈ 1. De check ziet die overname dus niet.

| Bron | Aanpak | Beperking |
|---|---|---|
| EN | Vergelijk `text_en` met de bron. **Werkregel: `text_nl` is een vertaling van de goedgekeurde `text_en`, niet een nieuwe vertaling van de bron.** Komt `text_en` door de check, dan is de NL-tekst afgeleid van eigen woorden. | De regel is niet te controleren als de LLM de NL-tekst toch rechtstreeks uit de bron maakt. Daarom de controlevraag (§3) |
| NL | Vergelijk `text_nl` met de bron (zelfde werkregel, andersom) | Idem |
| ES, PL | **Bron eerst machinaal naar EN vertalen** (in dezelfde extractiesessie), daarna `text_en` vergelijken met die vertaling, met strengere drempels (§2) | Vertalingen variëren, dus de check mist overnames (fout-negatief) en geeft soms een waarschuwing die niet terecht is. De vertaling is zelf ook ruwe tekst: dezelfde bewaartermijn als de brontekst, buiten de repo. Kost tokens in de sessie |
| Alle | **Controlevraag bij de PO-goedkeuring** (§3), met "ook niet vertaald" erin | Menselijk, niet automatisch |

Afgewezen alternatief: **terugvertalen van de uitvoer** naar de brontaal per tekst. Dat kost per tekstveld een call in plaats van één per bron, en het resultaat hangt sterk af van de woordkeus van de vertaler. Cross-linguale embeddings vallen ook af: die meten betekenis, en dezelfde betekenis is juist toegestaan.

## 2. Drempel

| Uitkomst | Zelfde taal | Vertaalde bron (ES/PL) | Gevolg |
|---|---|---|---|
| **Weigeren** | R ≥ 6 **of** C ≥ 50 % | R ≥ 5 **of** C ≥ 40 % | Tekst gaat niet naar de PO. Geen automatische retry (lijn `docs/interpretation-job.md` §1). Herschrijven is een nieuwe, bewuste stap in de sessie |
| **Waarschuwen** | R = 4–5 **of** C = 30–49 % | R = 4 **of** C = 25–39 % | Naar de PO, met markering. De PO bevestigt per tekst |
| **Slagen** | R ≤ 3 en C < 30 % | R ≤ 3 en C < 25 % | Naar de PO, zonder markering |

Onderbouwing: 6 sluit aan op de inschatting van 5 à 6 woorden in het rapport, met de strengste kant als harde grens. Vanaf 4 zit er al een herkenbare zinsnede in ("soft at first but"). Daaronder zijn het vrijwel altijd gangbare woordcombinaties. De dekkingsmaat vangt de *Perlentaucher*-variant "schrappen en herschikken". Kies je alleen R, dan komt voorbeeld C3 hieronder door. Alle getallen zijn **startwaarden**. Ze worden geijkt in de eerste extractiesessies (open punt 2).

### Testvoorbeelden (verzonnen, geen echte reviewtekst)
Bron (verzonnen review, EN):
> The Vomero 18 feels like running on a slightly toasted marshmallow: soft at first, but it wakes up when you push the pace. With a stack height of 46 mm and a 10 mm drop, this is a shoe built for the long haul rather than the track. The upper hugs the midfoot without strangling it, though the tongue runs hot on summer afternoons. Over 80 km the outsole showed almost no wear. If you want one shoe for easy days and long runs, this is a very safe bet.

Met de hand berekend volgens §1 (R zonder placeholders; C alleen bij ≥ 8 tokens):

| # | Uitvoer | R | C | Uitkomst | Toelichting |
|---|---|---|---|---|---|
| V1 | Feels like running on a slightly toasted marshmallow | 8 | 100 % | **weigeren** | Kenmerkende beeldspraak letterlijk |
| V2 | Soft at first, but it wakes up at faster paces | 7 | 70 % | **weigeren** | |
| V3 | Soft at first but livens up when you speed up | 4 | 70 % | **weigeren** (C) | Herschikt: R alleen zou waarschuwen |
| V4 | Built for the long haul rather than the track | 9 | 100 % | **weigeren** | |
| V5 | The upper hugs the midfoot without strangling it | 7 | n.v.t. | **weigeren** | `<t>` (upper) onderbreekt de reeks niet |
| V6 | Tongue runs hot on summer afternoons | 6 | n.v.t. | **weigeren** | Precies op de grens |
| V7 | A very safe bet for easy days and long runs | 4 | n.v.t. (6 tokens) | **waarschuwen** | "a very safe bet" |
| V8 | One of the best choices for easy days and long runs if you want a single shoe that is soft at first but wakes up when you push | 5 | ≈ 58 % | **weigeren** (C) | Mozaïek; R alleen zou waarschuwen |
| V9 | Stack height of 46 mm and a 10 mm drop | 0 (reeks "of … and a" heeft < 2 inhoudswoorden) | n.v.t. | **slagen** | Zonder placeholders R = 10: vals alarm |
| V10 | Reliable choice for easy days and long runs | 0 | n.v.t. | **slagen** | Zonder "easy days" in de lijst R = 4: onnodige waarschuwing |
| V11 | Soft cushioning that becomes more lively at higher speeds | 0 | 0 % | **slagen** | Eigen woorden |
| V12 | Made for long distances, not for track sessions | 0 | 0 % | **slagen** | Zelfde inhoud als V4, eigen woorden |
| V13 | Secure midfoot hold without pressure points | 0 | n.v.t. | **slagen** | Zelfde inhoud als V5 |
| V14 | The tongue can feel warm in summer | 0 | n.v.t. | **slagen** | Zelfde inhoud als V6 |
| V15 | A soft, protective daily shoe for easy days and long runs, with a secure midfoot and a durable outsole | 0 | ≈ 14 % | **slagen** | Samenvattingszin |
| V16 | Voelt als lopen op een licht geroosterde marshmallow (NL) | 0 | 0 % | **slagen (fout-negatief)** | Vertaalde overname van V1. Wordt gevangen door de werkregel (de EN-tegenhanger is V1 en wordt geweigerd) of door de controlevraag |

V3 en V8 laten zien waarom alleen een woordreeks niet genoeg is. V9 en V10 laten zien waarom de lijst met vaste termen nodig is. V12–V14 laten zien dat het oordeel inhoudelijk hetzelfde mag blijven.

## 3. Waar en wanneer

| Wat | Voorstel |
|---|---|
| **Waar** | Lokaal, in de extractiesessie (Claude Code, ADR-0001), op de machine waar de brontekst tijdelijk staat. Niet in CI: de openbare repo heeft geen brontekst (ADR-0009) |
| **Wanneer** | Direct na het genereren van de teksten, **vóór** ze aan de PO worden voorgelegd. Opnieuw na elke wijziging van een tekst |
| **Blokkerend** | Een tekst met de uitkomst *weigeren* kan niet de status `goedgekeurd` krijgen. Een overrule is er niet. Bij vals alarm: de termenlijst aanvullen via een PR en opnieuw controleren |
| **Code** | Een pure TypeScript-functie (ADR-0006) met een CLI-wrapper, eigendom van backend. QA schrijft de unittests (§4) met verzonnen fixtures, die mogen in de repo |
| **Gelogd (in de repo, per tekstveld)** | `text_id`, `field` (`text_en`/`text_nl`), `source_hashes` (content-hash per brondocument, geen tekst), `method_version`, `terms_version`, `max_run` (R), `coverage_pct` (C), `cross_language` (ja/nee), `verdict`, `checked_at`, en bij *waarschuwen* `po_acknowledged_at` |
| **Niet gelogd** | De overlappende woorden, de bronzin, de machinale vertaling. Die staan alleen op het scherm tijdens de sessie |
| **CI-check (zonder brontekst)** | Elke `review_pro_con`/`shoe_text` met status `goedgekeurd` heeft voor beide talen een log met de huidige `method_version`, en een `verdict` *slagen*, of *waarschuwen* met `po_acknowledged_at`. Anders faalt de build. Ook een nieuwe tekst of een nieuwe `method_version` faalt zo tot er opnieuw is gecontroleerd |

**Wat de PO ziet bij de goedkeuring** (per schoen, één tabel in de sessie):

| Tekst | EN | NL | R | C | Uitkomst |
|---|---|---|---|---|---|
| pro 1 | … | … | 2 | – | slagen |
| con 2 | … | … | 4 | – | **waarschuwen**: "a very safe bet" (bron: reviewer X) |

Bij *waarschuwen* staat het overlappende fragment erbij, met de reviewer, alleen op het scherm. Geweigerde teksten staan apart onderaan, zonder goedkeuringsknop.

**Vaste controlevraag voor de PO** (verplicht per schoen, wordt gelogd als `po_check_no_distinctive_wording`):
> "Ik heb gecontroleerd dat deze teksten geen kenmerkende formuleringen van de reviewers overnemen, ook niet vertaald, en dat ze de inhoud in eigen woorden weergeven."

## 4. Testcases (te automatiseren door QA)

Fixtures zijn verzonnen. De bron is die uit §2, aangevuld per geval.

| ID | Geval | Verwacht |
|---|---|---|
| T01–T16 | V1–V16 uit §2, R en C exact zoals in de tabel | zoals in de tabel |
| T17 | V1 tussen aanhalingstekens ("…") | weigeren: een citaat markeren helpt niet |
| T18 | V1 met hoofdletters en andere leestekens ("FEELS like running, on a slightly-toasted marshmallow!") | weigeren, R gelijk aan V1 |
| T19 | V5 met de schoennaam ertussen ("The Vomero 18 upper hugs the midfoot without strangling it") | weigeren (anti-omzeiling) |
| T20 | Reeks van 6 die over een zinsgrens in de bron loopt ("… no wear. If you want one shoe …") | weigeren |
| T21 | Gangbare reeks van 6 met < 2 inhoudswoorden ("this is one of the most", ook zo in de bron) | slagen |
| T22 | PL-bron met diakritische tekens, uitvoer zonder (`miękka` / `miekka`), R = 6 | weigeren |
| T23 | Getallen in een andere notatie (`4,5 mm` / `4.5mm`) | geen verschil in R |
| T24 | Mozaïek uit 2 bronnen (`based_on` = 2 reviews), elk deel R ≤ 3, samen C ≥ 50 % | weigeren (C tegen de vereniging) |
| T25 | Zelfde tekst, R = 5 bij bron A en R = 2 bij bron B | waarschuwen (maximum over de bronnen) |
| T26 | ES-bron, `cross_language`, R = 5 tegen de vertaling | weigeren (strengere drempel) |
| T27 | ES-bron, R = 4 | waarschuwen |
| T28 | Zin van 7 tokens met C = 100 %, R = 3 | slagen op C (n.v.t.), uitkomst volgt uit R |
| T29 | Lege uitvoer, of uitvoer van alleen placeholders ("Nike Vomero 18, 10 mm") | slagen, R = 0, geen crash |
| T30 | Uitvoer identiek aan het bewijscitaat (`quote`) van dezelfde review | weigeren |
| T31 | Grenswaarden: R = 3/4/5/6 en C = 29/30/49/50 % | slagen / waarschuwen / waarschuwen / weigeren, en dezelfde grenzen voor C |
| T32 | Log bevat geen tokens van de bron (scan van het logbestand op elk 3-gram van de fixture-bron) | 0 treffers |
| T33 | CI-check: goedgekeurde tekst zonder log, met een oude `method_version`, met *waarschuwen* zonder `po_acknowledged_at`, of met *weigeren* | build faalt (4 gevallen) |
| T34 | CI-check: goedgekeurde tekst met een geldig log in beide talen | build slaagt |
| T35 | Termenlijst: een term toevoegen verhoogt `terms_version` en maakt oude logs ongeldig voor de CI-check | build faalt tot er opnieuw is gecontroleerd |
| T36 | Prestatie: bron van 10.000 tokens, uitvoer van 300 tokens | < 1 s |

## 5. Open punten voor de PM
1. **Drempels vaststellen**: R ≥ 6 / C ≥ 50 % weigeren, en R 4–5 / C 30–49 % waarschuwen. Dat zijn eigen inschattingen, geen juridische norm. Meenemen in de vragen voor de IE-advocaat (`docs/STATUS.md`)?
2. **IJking**: na de eerste 3 schoenen het aantal waarschuwingen en weigeringen evalueren, en de drempels en termenlijst zo nodig bijstellen (met een nieuwe `method_version`). Wie keurt dat goed: de PO?
3. **Werkregel "NL vertaalt EN"** (§1.4): akkoord, en vastleggen in de rubric en het extractieproces?
4. **ES/PL-bronnen**: de machinale vertaling van de bron kost tokens in de sessie en valt onder dezelfde bewaartermijn als de ruwe tekst (afstemmen met backend, ADR-0009). Akkoord, of eerst alleen EN/NL-bronnen?
5. **Geen overrule bij weigeren**: akkoord? Het alternatief is een overrule door de PO met een reden. Dat is flexibeler, maar verzwakt het bewijs dat er een vaste toets is.
6. **Herschrijven na een weigering**: telt dat als "ongeldige uitvoer, geen retry" (`docs/interpretation-job.md`), of mag er één bewuste herschrijving in de sessie? Mijn voorstel: geen automatische retry, wel een handmatige herschrijving binnen het sessieplafond.
7. **Uitgelichte citaten**: vallen die buiten deze check? Als er citaten blijven (punt 3 van de opdracht, optie 3), zijn die per definitie letterlijk en hebben ze een eigen regime (toestemming).
8. **Bestaande teksten**: de pilot (PR #13) en alle teksten die al zijn goedgekeurd, opnieuw controleren zodra de check er is.
9. **Eigenaarschap**: de implementatie bij backend (issue met `role:backend`), de unittests en de CI-check bij QA (`role:qa`). Aanmaken na akkoord.
