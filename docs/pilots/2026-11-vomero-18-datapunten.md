# Datapunten uit reviews: Nike Vomero 18

_Backend, 30 november 2026. Input voor de datamodel-sessie (agendapunt A3). Hoort bij het [pilotverslag](2026-11-vomero-18.md)._

> **n is klein, de uitkomst is indicatief.** Basis: **2 reviews** (Believe in the Run en WearTesters, allebei het artikel) met samen **4 testers** (BITR: Robbe, Meaghan, Thomas; WT: Drew). Ben Parkes en Sagasu Running konden niet worden gebruikt (YouTube 429, geen geschreven versie). Bronnen met een opt-out of blokkade zijn niet opnieuw bezocht.

## Hoe te lezen
- **Genoemd**: reviews x van 2, en tussen haakjes testers y van 4.
- **Vorm**: schaal / categorie / ja-nee / tekst.
- **Bewijs**: E = ervaring (zelf gelopen), V = verwachting, M = meting of feit.
- **Advies**: K = kenmerk in het datamodel, P = pro/con, C = alleen context, R = metadata van de review.
- **Obj.**: te objectiveren via F = fabrikant, L = lab, – = niet.

---

## 1. Kenmerken uit de conceptrubric (ter vergelijking)

| Datapunt | Genoemd | Vorm · bewijs | Advies · obj. |
|---|---|---|---|
| Demping | 2/2 (4/4) | schaal · E | K · F (stack), L |
| Responsiviteit | 2/2 (4/4) | schaal · E | K · L (energieteruggave) |
| Zachtheid | 2/2 (4/4) | schaal · E | K · L (durometer) |
| Stabiliteit (gevoel) | 1/2 (3/4) | schaal · E | K · L (breedte, torsie) |
| Zoolduurzaamheid | 2/2 (3/4) | schaal · **alleen V** | K, alleen met E/M · L |
| Breedte voorvoet | 2/2 (3/4) | schaal · E | K · L (teenbox mm) |

Alle zes worden genoemd. Zwak: stabiliteit (WT zegt niets) en duurzaamheid (alleen verwachtingen).

## 2. Datapunten buiten de rubric

### Pasvorm en upper
| Datapunt | Genoemd | Vorm · bewijs | Advies · obj. |
|---|---|---|---|
| Lengte ("true to size") | 2/2 (3/4) | categorie · E | **K** (`fit_length`) · – |
| Comfort/padding kraag en tong | 2/2 (3/4) | tekst · E | P · L (tongdikte) |
| Materiaal upper (mesh) | 2/2 | categorie · M | K (bestaat al) · F |
| Maatadvies brede voet | 1/2 (1/4) | tekst · E | C · F (breedte-opties) |
| Tong te dik | 1/2 (1/4) | ja-nee · E | P · L |
| Warm/ademend | 1/2 (1/4) | ja-nee · **V** | P · L (ademtest) |
| Hielslip/lockdown | 1/2 (1/4) | ja-nee · E | P · – |
| Hiellus (pull tab) | 1/2 (1/4) | ja-nee · M | P · F |
| Volume/wreef | 1/2 (1/4) | tekst · E | C · – |
| Instapcomfort | 1/2 (1/4) | tekst · E | C · – |

### Rijgedrag
| Datapunt | Genoemd | Vorm · bewijs | Advies · obj. |
|---|---|---|---|
| **Afwikkeling/rocker** ("smooth", "turnover") | 2/2 (4/4) | schaal · E | **K** · F (rocker ja/nee) |
| **Gewichtsbeleving** ("runs lighter than its weight") | 2/2 (4/4) | categorie · E | P · F (gewicht) |
| Grip/tractie | 2/2 (2/4) | schaal · E | P (later K) · – |
| Rubberdekking buitenzool | 2/2 (4/4) | categorie · M | **K** (obj.) · F (foto), L |
| Flexibiliteit | 1/2 (1/4) | schaal · E | C · L (buigkracht) |
| Doorzakken voorvoet | 1/2 (1/4) | ja-nee · E | C (bij demping) · – |
| Drop-gevoel | 1/2 (1/4) | tekst · E | C · F (drop) |
| Stabiliteit in bochten | 0/2 | – | – |
| Geluid | 0/2 | – | – |
| Inloopperiode | 0/2 | – | – |

### Gebruik
| Datapunt | Genoemd | Vorm · bewijs | Advies · obj. |
|---|---|---|---|
| **Gebruiksdoel** (rustig, lang, herstel) | 2/2 (4/4) | categorie (set) · E | **K** (gebruik) · F |
| **Tempo-geschiktheid / veelzijdigheid** | 2/2 (2/4) | schaal · E | **K** (via gebruik) · – |
| Lange duurlopen (32+ km) | 2/2 (2/4) | ja-nee · E | C (bij gebruik) · – |
| Wandelen/lifestyle | 1/2 (1/4) | tekst · V | C · – |

### Prijs en overig
| Datapunt | Genoemd | Vorm · bewijs | Advies · obj. |
|---|---|---|---|
| Prijs-kwaliteit | 2/2 (2/4) | categorie · E | P · F (adviesprijs) |
| Verschil met vorige versie (V17) | 2/2 (3/4) | tekst · M/E | C ("wat is nieuw") · F |
| Uiterlijk | 1/2 (2/4) | tekst · E | weglaten |
| Claims fabrikant (CO2, +13% energie) | 1/2 (1/4) | tekst · M | C · F |

Prijs-kwaliteit gaat bij beide over de **Amerikaanse** prijs ($150). In Europa is de adviesprijs € 159,99, dus het oordeel is niet zomaar over te nemen.

### Metadata van de review
| Datapunt | Genoemd | Vorm | Advies |
|---|---|---|---|
| Testerprofiel (lengte, gewicht, voettype) | 2/2 | tekst | R (`tester_profile`) |
| Aantal testers | 2/2 (BITR 3) | getal | R (`tester_count`) |
| Totaalcijfer | 1/2 (WT 9/10, JSON-LD) | schaal + bron | R (`overall_rating`) |
| Disclosure (gratis paar) | 1/2 expliciet | ja-nee | R (`disclosure`) |
| Getest aantal km | 0/2 | getal | R (`distance_tested`), optioneel |
| Eigen gewichtsmeting | 1/2 (2/4) | getal + maat | controle, geen K |

Over de gewichtsmeting: BITR (Thomas) weegt **332 g in US M10,5**. Nike geeft 325 g in US M10 (EU 44). Een halve maat groter geeft dus +7 g, en dat past bij de interpolatie die we willen gebruiken. Meaghan noemt 246 g zonder maat. Een meting zonder maat is onbruikbaar.

**Wat nergens in staat:** stabiliteit in bochten, geluid, inloopperiode en een concreet aantal geteste km. Bij een eerste review is dat logisch. Vervolgreviews ("after 300 miles") zijn hier de betere bron.

---

## 3. Vergelijkingen met andere schoenen

Bedoeld om de likeness te controleren. "V18" = Vomero 18.

| Schoen | Richting | Bron |
|---|---|---|
| Asics Novablast | zachter, neutraler dan V18 | BITR (Thomas) |
| New Balance 1080 | zachter, neutraler dan V18 | BITR (Thomas) |
| Hoka Clifton | zachter, neutraler dan V18 | BITR (Thomas) |
| Nike InfinityRN 4 | lijkt er sterk op (ReactX-basis), zonder de boogsteun | WT; BITR (Robbe, foam) |
| Nike Vomero 17 | V18 minder squishy en bouncy | WT |
| Nike Vomero 17 | V18 zwaarder (+19%) en +6 mm stack | WT, BITR (Meaghan) |
| Nike Vomero 17 | V18 minder geschikt voor tempo | WT |
| Nike Vomero 17 | V17 voelde vlak, V18 beter | BITR (Thomas) |
| Nike Invincible | V18 stabieler, minder blokkerig, geen hielslip | BITR (Robbe) |
| Nike Pegasus Premium | even zwaar, ook "lichter dan het gewicht" | BITR (Robbe) |
| Nike Pegasus 41 | zelfde ReactX (materiaal, geen gevoel) | BITR (Robbe) |
| Vergelijkbare max-cushion (~$160) | V18 goedkoper | WT |

Wat dit betekent voor de likeness:
- **Novablast, 1080 en Clifton** zijn waarschijnlijk top-3-kandidaten (zelfde gebruik, veel demping). De reviewers zeggen dat V18 **minder zacht en stabieler** is. De uitleg moet dat verschil kunnen tonen ("iets minder zacht, stabieler").
- **InfinityRN 4** is volgens beide de meest gelijkende schoen, maar is uit de collectie. Dat bevestigt de status "niet meer verkrijgbaar": zonder archief mist de beste match.
- **Vomero 17** (voorganger) is relevant als "vorige versie", niet als alternatief. Voorstel: in de likeness de eigen voorgangers uitsluiten of apart tonen.
- Materiaalvergelijkingen (zelfde foam) zijn geen gevoelsvergelijkingen. Niet gebruiken als controle.

---

## 4. Voorstel voor de kenmerkenlijst (A3)

**Erbij**
1. **Afwikkeling** (subjectief, 1–10: hoe soepel rolt de schoen af). Genoemd door alle 4 testers, vaker dan stabiliteit. Plus een objectief veld `rocker` (ja/nee) van de fabrikant.
2. **Pasvorm lengte** als enum `fit_length` (klein / normaal / groot). 3 van de 4 testers noemen het, en het is het meest praktische advies voor een koper.
3. **Rubberdekking buitenzool** (objectief, enum: volledig / zones / minimaal). Reviewers beoordelen duurzaamheid hierop, en het is te zien op foto's van de fabrikant.

**Aanpassen**
4. **Gebruik wordt een set** in plaats van één waarde (bijv. rustig + lang + herstel). Tempo-geschiktheid volgt daaruit (zit "tempo" erin of niet). Zo is er geen apart kenmerk nodig voor veelzijdigheid.
5. **Steun/stabiliteit → "stabiliteit (gevoel)"**, met steuntype als objectief kenmerk (zoals les 4).
6. **Zoolduurzaamheid**: alleen scores met bewijs "ervaring" of "meting" tellen mee (veld `evidence_kind`). Een verwachting wordt een pro/con.
7. **Pasvorm voorvoet → "breedte voorvoet"**, zodat het naast `fit_length` duidelijk is.

**Niet als kenmerk, wel als pro/con**: grip, ademend vermogen, tongdikte, hielslip, gewichtsbeleving, prijs-kwaliteit. Ze worden genoemd, maar te weinig of te wisselend voor een score. Grip kan later een kenmerk worden als meer reviewers het noemen.

**Samenvoegen**: niets. Demping en zachtheid blijven apart. WT laat zien waarom: veel demping (8–9), maar minder zacht (5–7).

**Valt af**: niets uit de rubric. Uiterlijk en lifestyle-gebruik nemen we niet op.

**Metadata van de review** (geen kenmerk): `tester_profile`, `tester_count`, `overall_rating` (met de schaal van de bron), `disclosure`, `distance_tested`, `evidence_kind`.
