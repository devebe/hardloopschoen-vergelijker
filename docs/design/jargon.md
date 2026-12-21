# Jargonteksten (EN + NL)

_UX, 1 december 2026 (bijgewerkt na D27 en D28: AI-label, locatie, vertaling en samenvatting). Status: **voorgesteld**. Bron: [rubric v1](../rubric-v1.md) (definities en ankers 2/5/8), data-model §3.2, besluiten A3.1, A3.2, A5.1, A6.4. Eigenaar: UX (A9.1)._

Gebruik:
- **Label**: de naam op de site (tegels, tabellen).
- **Kort**: de eerste regel in de uitleg-popover (max. ~100 tekens).
- **Lang**: de rest van de popover (1–3 zinnen). Bij subjectieve kenmerken volgt daarna de schaal (2 / 5 / 8), afgeleid van de rubric-ankers.
- Frontend neemt deze teksten op in de i18n-bestanden met de sleutel uit het datamodel (bijv. `attr.cushioning.short`). Wijzigingen gaan via UX.

Toon: tweede persoon, kort, geen marketing. Een kenmerk legt uit **wat** het is en **waarom het ertoe doet** voor de keuze.

---

## 1. Subjectieve kenmerken (gevoel, schaal 1–10)

### Demping (`cushioning`)
| | EN | NL |
|---|---|---|
| Label | Cushioning | Demping |
| Kort | How much protection the sole gives against impact. | Hoeveel bescherming de zool geeft tegen de klap van elke stap. |
| Lang | More cushioning keeps your legs fresher on long runs. It is not the same as softness: a firm shoe can still be well cushioned. | Meer demping houdt je benen frisser op lange afstanden. Het is niet hetzelfde als zachtheid: een stevige schoen kan toch veel demping hebben. |
| 2 | Minimal. You feel the ground; for short, fast runs. | Minimaal. Je voelt de grond; voor korte, snelle loopjes. |
| 5 | Average. Comfortable up to about 15 km. | Gemiddeld. Comfortabel tot ongeveer 15 km. |
| 8 | High. Protected on long runs; legs stay fresh. | Veel. Beschermd op lange duurlopen; benen blijven fris. |

### Responsiviteit (`responsiveness`)
| | EN | NL |
|---|---|---|
| Label | Responsiveness (energy return) | Responsiviteit (energieteruggave) |
| Kort | How much bounce the shoe gives back, and whether it makes you want to speed up. | Hoeveel terugveer de schoen geeft, en of hij uitnodigt om te versnellen. |
| Lang | Based on how reviewers describe the feel ("bouncy", "flat"), not on lab measurements. Brand claims like "+13% energy return" don't count. | Gebaseerd op hoe reviewers het lopen beschrijven ("veerkrachtig", "vlak"), niet op labmetingen. Claims van het merk, zoals "+13% energieteruggave", tellen niet mee. |
| 2 | Flat. The foam absorbs; no bounce. | Vlak. De foam absorbeert; geen terugveer. |
| 5 | Neutral. Not sluggish, not lively. | Neutraal. Niet traag, niet levendig. |
| 8 | Springy. Clear rebound; invites you to go faster. | Veerkrachtig. Duidelijke terugveer; nodigt uit om te versnellen. |

### Zachtheid (`softness`)
| | EN | NL |
|---|---|---|
| Label | Softness | Zachtheid |
| Kort | How soft the foam feels as it compresses under your foot. | Hoe zacht de foam indrukt onder je voet. |
| Lang | Separate from cushioning: this is about the feel, not the amount of protection. Some runners love a plush feel, others prefer firm. | Los van demping: dit gaat over het gevoel, niet over de hoeveelheid bescherming. De een houdt van zacht en "wegzakken", de ander van stevig. |
| 2 | Firm. Hardly compresses. | Stevig. Drukt nauwelijks in. |
| 5 | Average. Not hard, not sinking. | Gemiddeld. Niet hard, niet wegzakkend. |
| 8 | Very soft. Sinks in, plush. | Zeer zacht. Zakt in, "plush". |

### Stabiliteit (`stability`)
| | EN | NL |
|---|---|---|
| Label | Stability (feel) | Stabiliteit (gevoel) |
| Kort | How steady the shoe feels: does it tip over, or feel planted? | Hoe stabiel de schoen aanvoelt: kantelt hij, of staat hij rustig? |
| Lang | This is how reviewers experience it. Whether a shoe is built as a stability shoe (with support) is listed separately under "Support type". | Dit is hoe reviewers het ervaren. Of een schoen gebouwd is als stabiliteitsschoen (met steun), staat apart onder "Steuntype". |
| 2 | Unstable. Wobbly, tips easily, especially in corners or when tired. | Instabiel. Wiebelig, kantelt makkelijk, vooral in bochten of als je moe bent. |
| 5 | Neutral. No correction, but not wobbly. | Neutraal. Geen correctie, maar ook niet wiebelig. |
| 8 | Very stable. Wide, calm platform; feels guided. | Zeer stabiel. Breed, rustig platform; voelt geleid. |

### Afwikkeling (`transition`)
| | EN | NL |
|---|---|---|
| Label | Transition | Afwikkeling |
| Kort | How smoothly the shoe rolls from landing to toe-off. | Hoe soepel de schoen van landing naar afzet rolt. |
| Lang | A smooth transition makes running feel easier, especially when you get tired. A rocker shape often helps. | Een soepele afwikkeling maakt lopen makkelijker, vooral als je moe wordt. Een rocker-vorm helpt vaak. |
| 2 | Stiff or slappy. Rolling through takes effort. | Stug of klapperend. Doorrollen kost moeite. |
| 5 | Neutral. Nothing special. | Neutraal. Niets bijzonders. |
| 8 | Very smooth. Rolls through by itself. | Zeer soepel. Rolt vanzelf door. |

### Breedte voorvoet (`forefoot_width`)
| | EN | NL |
|---|---|---|
| Label | Forefoot width | Breedte voorvoet |
| Kort | How much room your forefoot and toes get. | Hoeveel ruimte je voorvoet en tenen krijgen. |
| Lang | Important if you have wide feet or your feet swell on long runs. Length is something else: see "Sizing". Some shoes also come in a Wide version. | Belangrijk als je brede voeten hebt of je voeten opzwellen op lange lopen. Lengte is iets anders: zie "Maatadvies". Sommige schoenen zijn er ook in een brede (Wide) versie. |
| 2 | Narrow or snug. Not for wide feet. | Smal of krap. Niet voor brede voeten. |
| 5 | Average. | Gemiddeld. |
| 8 | Roomy. Plenty of space for your toes. | Ruim. Veel ruimte voor je tenen. |

### Zoolduurzaamheid (`outsole_durability`)
| | EN | NL |
|---|---|---|
| Label | Outsole durability | Zoolduurzaamheid |
| Kort | How well the outsole holds up after real kilometres. | Hoe goed de buitenzool slijtage doorstaat na echte kilometers. |
| Lang | Only scored when a reviewer has actually run enough in the shoe or measured the wear. Expectations ("looks durable") don't count, so this often stays empty for new shoes. | Alleen gescoord als een reviewer er echt genoeg in heeft gelopen of de slijtage heeft gemeten. Verwachtingen ("ziet er stevig uit") tellen niet, dus bij nieuwe schoenen is dit vaak nog leeg. |
| 2 | Wears fast. Clear wear before 300 km. | Slijt snel. Duidelijke slijtage vóór 300 km. |
| 5 | Normal. Usual wear around 500 km. | Normaal. Gangbare slijtage rond 500 km. |
| 8 | Very durable. Hardly any wear after 700+ km. | Zeer duurzaam. Nauwelijks slijtage na meer dan 700 km. |

## 2. Objectieve kenmerken (specs)

| Key | Label EN | Label NL | Kort EN | Kort NL | Lang EN | Lang NL |
|---|---|---|---|---|---|---|
| `stack_heel_mm` | Stack height (heel) | Stack (hiel) | How thick the sole is under your heel, in millimetres. | Hoe dik de zool onder je hiel is, in millimeters. | More stack usually means more cushioning, but can feel less stable. Brand figures; if the brand doesn't publish them, we show a reviewer's measurement, labelled as such. | Meer stack betekent meestal meer demping, maar kan minder stabiel voelen. Waarde van het merk; publiceert het merk niets, dan tonen we een meting van een reviewer, met dat label erbij. |
| `stack_forefoot_mm` | Stack height (forefoot) | Stack (voorvoet) | How thick the sole is under the ball of your foot. | Hoe dik de zool onder de bal van je voet is. | Together with the heel stack this determines the drop. | Samen met de stack onder de hiel bepaalt dit de drop. |
| `drop_mm` | Drop | Drop | Height difference between heel and forefoot. | Hoogteverschil tussen hiel en voorvoet. | A higher drop (8–12 mm) is common and takes load off the calves; a lower drop (0–6 mm) asks more of calves and Achilles. Switch gradually. | Een hogere drop (8–12 mm) is gangbaar en ontlast de kuiten; een lagere drop (0–6 mm) vraagt meer van kuiten en achillespees. Wissel geleidelijk. |
| `weight_g` | Weight | Gewicht | Weight of one shoe. | Gewicht van één schoen. | Lighter feels faster, heavier often means more cushioning or durability. | Lichter voelt sneller; zwaarder betekent vaak meer demping of duurzaamheid. |
| `foam` | Midsole foam | Foam (tussenzool) | The material of the midsole, by brand name and type. | Het materiaal van de tussenzool, met de merknaam en het type. | Brands give foams their own names (ZoomX, NITRO, PWRRUN). We also show the type, so you can compare across brands. | Merken geven hun foam een eigen naam (ZoomX, NITRO, PWRRUN). We tonen ook het type, zodat je over merken heen kunt vergelijken. |
| `plate` | Plate | Plaat | A stiff plate in the midsole, of nylon/TPU or carbon. | Een stijve plaat in de tussenzool, van nylon/TPU of carbon. | A plate makes the shoe stiffer and helps it roll forward. Carbon is the stiffest and is mostly used in race shoes. | Een plaat maakt de schoen stijver en helpt hem naar voren te rollen. Carbon is het stijfst en zit vooral in wedstrijdschoenen. |
| `rocker` | Rocker | Rocker | A curved sole that rocks you forward. | Een gebogen zool die je naar voren laat rollen. | Helps with a smooth transition, especially in stiff or thick shoes. | Helpt bij een soepele afwikkeling, vooral in stijve of dikke schoenen. |
| `support_type` | Support type | Steuntype | Neutral, or a stability shoe with extra support. | Neutraal, of een stabiliteitsschoen met extra steun. | Stability shoes have features that limit your foot rolling inwards. Most runners do fine in a neutral shoe; how stable a shoe feels is a separate score. | Stabiliteitsschoenen hebben onderdelen die het naar binnen kantelen van je voet beperken. De meeste lopers kunnen prima in een neutrale schoen; hoe stabiel een schoen aanvoelt is een aparte score. |
| `upper_material` | Upper | Bovenwerk | The material of the upper part of the shoe. | Het materiaal van het bovenwerk van de schoen. | Engineered mesh: woven with zones of stretch and support. Knit: sock-like and stretchy. Woven: thin and strong, little stretch. | Engineered mesh: geweven met zones voor rek en steun. Knit: als een sok, rekbaar. Woven: dun en sterk, weinig rek. |
| `outsole_coverage` | Outsole rubber | Rubber buitenzool | How much of the sole is covered with rubber. | Hoeveel van de zool met rubber bedekt is. | Full coverage lasts longer and grips better; zones or minimal rubber save weight but wear faster. | Volledig rubber gaat langer mee en geeft meer grip; zones of weinig rubber scheelt gewicht maar slijt sneller. |
| `width_options` | Width options | Breedtes | Widths the brand sells this shoe in. | Breedtes waarin het merk deze schoen verkoopt. | "Wide" is the same shoe with a wider fit. | "Wide" is dezelfde schoen met een bredere pasvorm. |
| `size_range` | Size range | Maatbereik | The smallest and largest size available. | De kleinste en grootste maat die er is. | Differs for men's and women's. | Verschilt voor heren en dames. |
| `claimed_lifespan_km` | Claimed lifespan | Opgegeven levensduur | How many kilometres the brand says the shoe lasts. | Hoeveel kilometer de schoen volgens het merk meegaat. | This is the brand's claim, not a test. See outsole durability for reviewers' experience. | Dit is de claim van het merk, geen test. Zie zoolduurzaamheid voor de ervaring van reviewers. |
| `fit_length` | Sizing | Maatadvies | Whether the shoe runs small, true to size or large. | Of de schoen klein, normaal of groot valt. | Based on what reviewers say. "Mixed" means they don't agree. | Gebaseerd op wat reviewers zeggen. "Wisselend" betekent dat ze het niet eens zijn. |
| `surface` | Surface | Ondergrond | Where the shoe is made for: road, trail or both. | Waarvoor de schoen gemaakt is: weg, trail of allebei. | For now we only list road shoes. | We hebben voorlopig alleen wegschoenen. |
| `usage` | Best for | Gebruik | The kinds of runs the shoe suits, according to the brand and reviewers. | Voor welke soorten lopen de schoen geschikt is, volgens het merk en reviewers. | A shoe can suit several kinds of runs. | Een schoen kan bij meerdere soorten lopen passen. |

### 2.1 Waarden (enums)

| Key | Waarde | EN | NL |
|---|---|---|---|
| `usage` | `rustig_dagelijks` | Easy / daily | Rustig/dagelijks |
| | `lange_duurloop` | Long run | Lange duurloop |
| | `herstel` | Recovery | Herstel |
| | `tempo` | Tempo | Tempo |
| | `wedstrijd` | Race | Wedstrijd |
| `surface` | `weg` / `trail` / `hybride` | Road / Trail / Road-to-trail | Weg / Trail / Weg en trail |
| `support_type` | `neutraal` / `stabiliteit` | Neutral / Stability | Neutraal / Stabiliteit |
| `plate` | `geen` / `nylon_tpu` / `carbon` | None / Nylon or TPU / Carbon | Geen / Nylon of TPU / Carbon |
| `rocker` | ja / nee | Yes / No | Ja / Nee |
| `outsole_coverage` | `volledig` / `zones` / `minimaal` | Full / Zoned / Minimal | Volledig / In zones / Minimaal |
| `upper_material` | `engineered_mesh` / `knit` / `woven` / `overig` | Engineered mesh / Knit / Woven / Other | Engineered mesh / Knit / Woven / Anders |
| `width_options` | `normaal` / `wide` / `extra_wide` | Standard / Wide / Extra wide | Normaal / Breed (Wide) / Extra breed |
| `fit_length` | `klein` / `normaal` / `groot` / wisselend | Runs small / True to size / Runs large / Mixed | Valt klein / Valt normaal / Valt groot / Wisselend |

### 2.2 Foam-typen (`foam_type`)
| Waarde | Label EN | Label NL | Uitleg EN | Uitleg NL |
|---|---|---|---|---|
| `eva` | EVA | EVA | The classic foam: affordable and durable, firmer and less bouncy. | De klassieke foam: betaalbaar en duurzaam, steviger en minder veerkrachtig. |
| `supercritical_eva` | Supercritical EVA | Supercritical EVA | EVA foamed with gas under high pressure: lighter and bouncier than regular EVA. | EVA, opgeschuimd met gas onder hoge druk: lichter en veerkrachtiger dan gewone EVA. |
| `tpu` | TPU | TPU | Bouncy and durable, often made of small beads; on the heavy side. | Veerkrachtig en duurzaam, vaak van kleine bolletjes; aan de zware kant. |
| `peba` | PEBA | PEBA | Very light and very bouncy; common in race shoes. Wears faster. | Heel licht en heel veerkrachtig; vaak in wedstrijdschoenen. Slijt sneller. |
| `blend` | Blend | Mengsel | A mix of materials; properties depend on the mix. | Een mengsel van materialen; de eigenschappen hangen af van de mix. |
| `onbekend` | Unknown | Onbekend | The brand doesn't say which material it is. | Het merk zegt niet welk materiaal het is. |

## 3. Begrippen van de site

| Begrip | EN | NL |
|---|---|---|
| **Bereik** (6–8/10) | Reviewers don't all feel the same. We show the range from the lowest to the highest score, on a scale of 1 to 10. | Reviewers ervaren een schoen niet allemaal hetzelfde. We tonen het bereik van de laagste tot de hoogste score, op een schaal van 1 tot 10. |
| **Bronnen** | Each review site and the brand count as one source. The brand and the reviewers weigh equally. | Elke reviewsite en het merk tellen als één bron. Het merk en de reviewers wegen even zwaar. |
| **Gebaseerd op 1 bron** | Only one source has judged this so far. Treat it as an indication. | Tot nu toe heeft maar één bron dit beoordeeld. Zie het als een indicatie. |
| **Reviewers verschillen** (label EN: Reviewers disagree) | Sources clearly disagree on this point. Below you can see who scored what; read the reviews to see why. | De bronnen zijn het hier duidelijk oneens. Hieronder zie je wie wat gaf; lees de reviews om te zien waarom. |
| **Alleen geschreven reviews** | Scores come only from written reviews by reviewers who ran in the shoe themselves. Videos are linked, but don't count. | Scores komen alleen uit geschreven reviews van reviewers die de schoen zelf liepen. Video's linken we wel, maar ze tellen niet mee. |
| **Gemeten door {reviewer}** | The brand doesn't publish this value. This is a reviewer's own measurement. We replace it as soon as the brand publishes. | Het merk publiceert deze waarde niet. Dit is een eigen meting van een reviewer. We vervangen hem zodra het merk hem publiceert. |
| **Schatting (≈)** | Calculated by us, not given by the brand. | Door ons berekend, niet opgegeven door het merk. |
| **Gewicht per maat** | Brands give the weight for one size. We estimate other sizes from foot length (about 4% per EU size). | Merken geven het gewicht voor één maat. Andere maten schatten we op basis van de voetlengte (ongeveer 4% per EU-maat). |
| **Berekende drop** | The brand gives the stack but not the drop, so we subtract: heel minus forefoot. | Het merk geeft de stack maar niet de drop, dus rekenen we: hiel min voorvoet. |
| **% gelijk** (likeness) | How alike two shoes are, based on up to 9 features: cushioning, softness, responsiveness, drop, weight, heel stack, stability, usage and plate. | Hoe sterk twee schoenen op elkaar lijken, op basis van maximaal 9 kenmerken: demping, zachtheid, responsiviteit, drop, gewicht, stack (hiel), stabiliteit, gebruik en plaat. |
| **Gebaseerd op x van 9 kenmerken** | Some features are not known yet for one of the shoes; those are left out. | Van een van de schoenen zijn nog niet alle kenmerken bekend; die laten we weg. |
| **Op voorraad** | At least one size or colour was in stock on the brand's website for this country in the last 48 hours. We check the brand's website once a day; we don't check other shops. | Minstens één maat of kleur was in de afgelopen 48 uur op voorraad op de website van het merk voor dit land. We controleren de merkwebsite één keer per dag; andere winkels controleren we niet. |
| **Nu niet op voorraad** | The shoe is still sold, but the brand's website has no stock for this country right now. Other shops may still have it. | De schoen wordt nog verkocht, maar de website van het merk heeft hem nu niet op voorraad voor dit land. Andere winkels kunnen hem nog hebben. |
| **Niet op de merkwebsite voor dit land** | The brand doesn't list this shoe on its website for this country. It may still be sold here by other shops. | Het merk heeft deze schoen niet op zijn website voor dit land. Andere winkels kunnen hem hier nog verkopen. |
| **Beschikbaarheid onbekend** | We couldn't check the brand's website in the last 48 hours. | We konden de website van het merk de afgelopen 48 uur niet controleren. |
| **Vind de beste prijs met je AI-assistent** | We don't compare shop prices ourselves. This opens an AI assistant of your choice with a ready-made question about this shoe, your size and your country. You leave our site; we don't send anything and don't earn anything from it. | We vergelijken zelf geen winkelprijzen. Dit opent een AI-assistent naar keuze met een kant-en-klare vraag over deze schoen, jouw maat en jouw land. Je verlaat onze site; wij sturen niets door en verdienen er niets aan. |
| **Niet meer verkrijgbaar** | The brand no longer sells this shoe. We keep it so you can compare it with newer shoes. | Het merk verkoopt deze schoen niet meer. We bewaren hem, zodat je hem met nieuwere schoenen kunt vergelijken. |
| **Adviesprijs** | The brand's recommended retail price in this country, from the brand's website. Shops may be cheaper. | De adviesprijs van het merk in dit land, van de website van het merk. Winkels kunnen goedkoper zijn. |
| **Vertaling** | Translated from {language} with AI and checked by a person. The original quote is above. | Met AI vertaald uit het {taal} en gecontroleerd door een mens. Het originele citaat staat erboven. |
| **Samenvatting** | Suggested by AI from the approved reviews and the brand's specs, and checked by a person. Not the brand's text. | Met AI voorgesteld op basis van de goedgekeurde reviews en de specs van het merk, en gecontroleerd door een mens. Geen tekst van het merk. |
| **Met AI, gecontroleerd door een mens** (AI-label) | An AI model (Claude) suggested this; a person checked it before it went online. Specs, availability and the similar shoes don't come from AI. | Een AI-model (Claude) heeft dit voorgesteld; een mens heeft het gecontroleerd voordat het online kwam. Specs, beschikbaarheid en de vergelijkbare schoenen komen niet van AI. |
| **Op basis van je locatie** | We work out your country from your device's time zone and language, in your browser. Not from your IP address. Wrong country? Tap "change". | We leiden je land af uit de tijdzone en de taal van je toestel, in je browser. Niet uit je IP-adres. Klopt het land niet? Tik op "wijzig". |

## 4. Open punten
- **Nauwkeurigheid gewicht per maat**: de zin "nauwkeurig tot op ongeveer 10 gram" is geschrapt (D22). Na de kalibratie van `c` (data-model §9) kan backend een onderbouwde marge leveren; dan stelt UX een nieuwe zin voor.
- De **schaalbeschrijvingen (2/5/8)** zijn ingekort uit de rubric; bij een `rubric-v2` worden ze bijgewerkt.
- De **prompttekst van de AI-prijszoeker** staat in [`screens/detail.md` §3.2.2](screens/detail.md#322-prompttekst-ai-prijszoeker), niet hier.
- De **teksten van de AI-labels** (per onderdeel) staan in [design system §8.31](design-system.md); de uitleg erachter in "Hoe we werken" (`#ai`).
