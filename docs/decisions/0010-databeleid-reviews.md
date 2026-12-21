# ADR-0010: Databeleid voor reviews: oordelen in plaats van citaten

- **Status:** voorgesteld (ter goedkeuring door de product owner)
- **Datum:** 2026-12-21
- **Betrokken:** product owner (D41), PM (opsteller), backend, UX, QA
- **Vult aan:** ADR-0004 (alleen geschreven reviews). **Wijzigt na akkoord:** ADR-0005 (`quote`, `review_pro_con`), besluiten A9.3 en D14, de brief (detailpagina: "kort citaat per reviewer"), `docs/rubric-v1.md` (wordt `rubric-v2`)
- **Hangt samen met:** ADR-0009 (data in de openbare repo, voorgesteld)
- **Onderzoek:**
  - [`docs/legal/2026-12-juridische-toets-reviewaggregatie.md`](../legal/2026-12-juridische-toets-reviewaggregatie.md): bureauonderzoek, **geen juridisch advies**
  - [`docs/sources/2026-12-voorwaardentoets.md`](../sources/2026-12-voorwaardentoets.md) (backend)
  - [`docs/spikes/2026-12-reviewtekst-opslag.md`](../spikes/2026-12-reviewtekst-opslag.md) (backend)
  - [`docs/spikes/2026-12-overlapcontrole.md`](../spikes/2026-12-overlapcontrole.md) (QA)
  - [`docs/design/reviews-zonder-citaten.md`](../design/reviews-zonder-citaten.md) (UX)
  - [`docs/legal/toestemmingsverzoek.md`](../legal/toestemmingsverzoek.md) (PM)

## Context
De PO liet onderzoeken of we reviews van derden mogen aggregeren zoals we van plan waren. De kern van het rapport:
- **Wat in beginsel mag.** Openbare reviews automatisch lezen, daaruit scores en voors en tegens in eigen woorden afleiden, en die over reviewers heen samenvoegen tot een bereik met een link. Dat is tekst- en datamining (art. 4 DSM, art. 15o Aw, § 44b UrhG), en de BGH-zaak *Perlentaucher* staat toe dat je de inhoud van recensies in eigen woorden weergeeft.
- **Waar het risico zit.** In drie dingen:
  1. letterlijke citaten, vooral een uitgelicht citaat als losse blikvanger, en de vertaling daarvan;
  2. citaten of ruwe reviewtekst in de **openbare** repo;
  3. bronnen waarvan de voorwaarden kopiëren, compileren of aggregeren verbieden.
- **Europese bronnen.** Bij bronnen uit de EU spelen ook het databankenrecht en het persuitgeversrecht mee.

De PO besloot (D41): **Believe in the Run valt af**, en **Comparun is een data- en oordeelsproduct, geen citatenproduct**. Deze ADR werkt dat uit.

## Opties

### 1. Citaten
| | Optie | Voordelen | Nadelen |
|---|---|---|---|
| A | **Geen citaten publiceren.** Het bewijscitaat is er alleen intern bij de controle door de PO, en wordt daarna gewist | Het kleinste juridische risico. Geen citaten in de repo. Eenvoudig | Minder "stem" van de reviewer op de site. De onderbouwing van een score is minder direct zichtbaar |
| B | Citaten alleen op de site, direct naast onze score, opgeslagen buiten de openbare repo | De bezoeker ziet het bewijs | Het risico van het citaat zelf blijft: de vertaling, en het persuitgeversrecht bij Runner's World NL. De build heeft dan een secret en privé-opslag nodig, wat niet past bij ADR-0009 |
| C | Citaten alleen bij bronnen die toestemming geven | Zo werken Rotten Tomatoes en Testberichte.de. Een rechtsgrond per bron | Zonder toestemmingen zijn er geen citaten. Het vraagt beheer van de toestemming per bron |

### 2. Waar staat ruwe reviewtekst tijdelijk?
| | Optie | Gevolg |
|---|---|---|
| a | **Alleen lokaal op de Mac van de PO** (`~/comparun-private/`, buiten de repo, niet in iCloud of Time Machine) | Gratis. Wissen is echt wissen. Past bij de halfautomatische extractie via Claude Code (ADR-0001) |
| b | Een privé-repo op GitHub | Wissen vraagt het herschrijven van de geschiedenis |
| c | Cloudflare R2 of andere opslag | Vraagt een secret, en bij R2 een betaalmethode. Past niet bij €0 |
| d | Actions-artifacts | **Niet toegestaan.** In een openbare repo kan iedereen met een GitHub-account ze downloaden |

### 3. Algemeen reproductieverbod ("alle rechten voorbehouden") zonder verbod op compileren of scrapen (regel R3)
| | Optie | Gevolg |
|---|---|---|
| a | **Zo'n clausule blokkeert scores en links niet, wel citaten zonder toestemming** | Correr una Maratón blijft bruikbaar. We publiceren toch geen tekst van de bron |
| b | Elk reproductieverbod telt als hard verbod, net als bij Believe in the Run | Correr una Maratón wordt "alleen met toestemming". Mogelijk geldt dat later ook voor Road Trail Run en Bieganie.pl |

## Beslissing
**Voorgesteld (ter goedkeuring door de PO):** citaten **A nu, plus C per bron die toestemming geeft**. Dat is ook je eigen voorkeur. Verder 2a en 3a. Concreet:

### Toelating van bronnen: uitgebreide toets op voorwaarden en opt-outs
- Naast de AI- en TDM-opt-outs toetsen we nu ook **clausules** op voorwaarden:
  - verbod op compileren, aggregeren of *derivative works* (C1);
  - verbod op scrapen (C2);
  - verbod op gebruik als bron van of vervanging voor de dienst, "substitute for the service" (C3);
  - licentie alleen voor persoonlijk of niet-commercieel gebruik (C4);
  - een algemeen reproductieverbod (C5, zacht).
- **De opt-outsignalen** die we toetsen:
  - robots.txt;
  - `Content-Signal`;
  - TDMRep;
  - meta-tags en `X-Robots-Tag`;
  - `ai.txt`;
  - voorwaarden en impressum.
- **Beslisregels** (R1–R6 in de voorwaardentoets):
  - Een hard signaal of een harde clausule betekent **alleen met toestemming**. De PO kan besluiten dat een bron afvalt.
  - Een document dat niet te lezen is, betekent **onbeslist**, nooit "toegelaten".
  - Toestemming geldt alleen binnen de afgesproken reikwijdte.
- **Per bron leggen we vast:**
  - de URL van de gelezen voorwaarden, de datum en een hash;
  - een **samenvatting in eigen woorden**, geen kopie;
  - de signalen;
  - het land van de uitgever, en of het databanken- en persuitgeversrecht meespelen;
  - het oordeel.
- **Herhaling:** per kwartaal een volledige toets. Vóór elke batch een automatische hashcheck op de voorwaarden. Is de hash anders, dan opnieuw lezen.
- **Geen bron gebruiken** zolang de toets niet rond is (spelregel van de PO).

**Uitkomst van de toets (21 december 2026):**
| Bron | Land uitgever | Oordeel |
|---|---|---|
| WearTesters | VS | toegelaten |
| Running Shoes Guru | **NL** (RSGMedia; niet de VS zoals eerder aangenomen) | toegelaten; databankenrecht speelt mee |
| Runner's World NL | NL (PXR Mag B.V.) | toegelaten voor scores en link; **geen citaten zonder toestemming** (persuitgever) |
| Correr una Maratón | ES (particulier) | toegelaten **als de PO R3 goedkeurt**; anders alleen met toestemming |
| Hardloopnieuws.nl | NL | toegelaten, **reserve** (mogelijk persuitgever) |
| Bieganie.pl | PL | **onbeslist**: het reglement is niet gevonden |
| Road Trail Run | VS | alleen met toestemming (AI-bots uitgesloten, `ai-train=no`) |
| The Run Testers | VK | alleen met toestemming (AI-opt-out in robots.txt) |
| Believe in the Run | VS | **valt af** (D41) |

**Wat overblijft:** 4 bronnen, en 5 als Bieganie.pl rond komt. Vóór D41 waren het er 6. Geschat aantal reviewers per schoen:
- populaire Nike- of Saucony-schoen: 2–4;
- Puma: 1–3;
- minder bekend model: 0–1.

Dat is gemiddeld ca. 1,5–2 per schoen, tegen 2,5–3 vóór D41. "Gebaseerd op 1 bron" (D2) wordt dus vaak zichtbaar.

### Citaten
- **Nu: geen citaten op de site.** Het bewijscitaat bij een score heet voortaan "passage". De PO ziet het alleen lokaal tijdens de controle. Daarna wordt het gewist (zie Opslag).
- **Later per bron (C):** met toestemming hooguit **één citaat per review**. Het staat altijd direct onder de score die het onderbouwt ("Waarom 8?"), nooit los, en nooit in zoekresultaten, de vergelijkingstabel of metadata.
  - **Vertaling:** alleen als de bron ook daarvoor toestemming gaf. Het origineel staat eerst, de vertaling eronder met het label "Vertaling: Comparun, met AI, gecontroleerd door een mens".
  - **Opslag:** citaten met toestemming komen in een eigen bestand, met de toestemming per bron als vlag. Of dat bestand in de openbare repo mag, hangt af van de reikwijdte van de toestemming. Het toestemmingsverzoek vraagt daar ook naar (advocaatvraag 6).
- **Waarom niet B:** het risico van het citaat zelf blijft. Het vraagt ook privé-opslag en een secret in de build, terwijl ADR-0009 juist geen secrets in de build heeft.

### Opslag en bewaartermijn van reviewtekst
- **Wat nooit in de openbare repo komt:** geen ruwe reviewtekst, geen citaten (tenzij met toestemming, zie hierboven), geen interne vertalingen, geen tekstfragment-ankers (`#:~:text=…`, die bevatten zelf woorden). Ook niet in Actions-artifacts, de cache, PR-beschrijvingen of `docs/`.
- **Waar de ruwe tekst tijdelijk staat:** alleen lokaal in `~/comparun-private/` op de Mac van de PO (optie 2a).
- **Bewaartermijn:**
  - **7 dagen** na de merge van de PR waarin de PO over alle onderdelen van die review besliste;
  - **uiterlijk 30 dagen** na het ophalen, ook zonder beslissing;
  - **direct** bij afwijzing, bij een ingetrokken toestemming of bij een nieuwe opt-out.
- **Wat openbaar blijft:** de URL, de ophaaldatum en een hash van de tekst, en per passage een hash met een zinsindex. Daarmee kan een score later opnieuw gecontroleerd worden. Het wissen wordt gelogd in `data/reviews/retention.jsonl`.
- **CI controleert** dat er geen brontekst in `data/` komt, met strikte schema's, verboden veldnamen, lengtegrenzen en geen aanhalingstekens in tekstvelden.

### Overlapcontrole op de LLM-uitvoer (de les uit *Perlentaucher*)
- **Wat gecontroleerd wordt:** elke tekst die we publiceren, dus voors en tegens, de samenvatting van 4 regels en de uitlegzinnen. Die tekst wordt vóór de goedkeuring automatisch vergeleken met de brontekst.
- **Twee maten**, na normalisatie, en met een lijst vaste termen (schoennamen, specs, vaktermen) die niet meetellen:
  - **R**, de langste gelijke woordreeks;
  - **C**, de dekking per zin.
- **Startdrempels** (een eigen inschatting, geen juridische norm):

  | | Weigeren | Waarschuwen |
  |---|---|---|
  | Zelfde taal | R ≥ 6 woorden of C ≥ 50% | R 4–5 of C 30–49% |
  | Vertaalde bron (ES, PL) | R ≥ 5 of C ≥ 40% | R = 4 of C 25–39% |

- **Waar het draait:** lokaal in de extractiesessie, als **blokkerende stap zonder overrule**. Bij vals alarm vullen we de lijst vaste termen aan via een PR, en passen we geen tekst goed. We loggen alleen getallen, nooit brontekst. CI faalt als een goedgekeurde tekst geen geldig controlelog heeft.
- **Werkregel:** de NL-tekst is een vertaling van de goedgekeurde EN-tekst (en andersom bij een NL-bron). Zo blijft de controle tegen de brontaal zinvol.
- **De PO beantwoordt bij elke goedkeuring één vaste vraag:** "Geen kenmerkende formuleringen overgenomen, ook niet vertaald?"
- **IJken:** we stellen de drempels bij na de eerste 3 schoenen.

### Presentatie
- **Geen samenvatting per afzonderlijke review.** Op de site staan alleen geaggregeerde oordelen per schoen: de samenvatting, de voors en tegens, en de bereiken. Voors en tegens per review worden een vaste lijst sleutels zonder vrije tekst. Zo kan de site tonen "genoemd door 3 van 5 reviewers".
- **Per review tonen we** het medium (als tekst), de reviewer, de datum, de taal, **onze interpretatie** (de scores) en de links naar het artikel en de video.
  - Altijd als "onze interpretatie van de review van X", nooit "X geeft 8".
  - **Geen logo's** van reviewers, en geen schijn van keurmerk of partnerschap.
- **Geen scores die overlopen naar een andere versie.** Een review telt alleen voor de versie waar hij over gaat. We vullen nooit aan vanuit een voorganger of variant. Een vergelijking van een reviewer (`shoe_comparison`) hoort bij de versie van die review.
- **"Hoe we werken"** (AI Act art. 50 lid 4) zegt kort dat de oordelen met AI zijn opgesteld en door een mens gecontroleerd. Daarbij staat de naam van de verantwoordelijke redacteur. Dat is dezelfde naam als in de privacyverklaring (D34). UX heeft de tekst en de mock al bijgewerkt in deze PR.

### Toestemmingsverzoeken
- **Een standaardverzoek** (`docs/legal/toestemmingsverzoek.md`) vraagt expliciet om drie dingen:
  1. scores afleiden en linken;
  2. optioneel één zin citeren;
  3. optioneel die zin vertalen.
- **Wat de bron terugkrijgt:**
  - naamsvermelding bij elke score;
  - een prominente link en verkeer;
  - geen logo's;
  - geen samenvatting die de review vervangt;
  - altijd terug te trekken: we verwijderen dan binnen 7 dagen.
- **De drie lopende verzoeken** (Doctors of Running, Road Trail Run, The Run Testers) krijgen een korte **follow-up** met die drie punten. De oorspronkelijke tekst staat niet in de repo. Of we toen expliciet om het afleiden van scores en om vertalen vroegen, is dus niet na te gaan.
- **Nieuwe verzoeken stel ik voor aan:**
  - Correr una Maratón en Runner's World NL, voor citaten;
  - Running Shoes Guru, voor zekerheid over het databankenrecht;
  - Bieganie.pl, samen met de vraag om hun reglement;
  - PXR, met de vraag of de voorwaarden van Hearst ook voor runners.nl gelden.

### PR #13 (pilot Vomero 18)
- **Voorstel: sluiten.** De redenen:
  - Na D41 blijft alleen WearTesters over (n = 1). Met één bron leert de pilot weinig.
  - 12 van de 16 lessen zijn al verwerkt.
  - De PR-branch bevat letterlijke citaten.
- De lessen gaan zonder citaten en zonder scores naar `docs/pilots/2026-11-vomero-18-lessen.md`. Daarna verwijdert de PO de branch.
- De gesloten PR blijft zichtbaar op GitHub. Alleen GitHub Support kan de inhoud weghalen. Dat doen we pas na advies (advocaatvraag 6).
- De eerste extractie met `rubric-v2` wordt de nieuwe pilot.

### Geen echte citaten in `docs/` en PR-teksten
Op `main` stonden echte citaten van Believe in the Run, in `rubric-v1.md` §7 en in design system §8.9. In deze PR zijn ze vervangen door verzonnen voorbeeldzinnen. Nieuwe afspraak voor het hele team (komt in TEAM.md): **in `docs/`, specs, issues en PR-teksten alleen verzonnen voorbeeldzinnen, nooit echte reviewtekst.** Wat al in de geschiedenis van `main` staat, blijft daar staan. Of dat weg moet, is onderdeel van advocaatvraag 6.

## Gevolgen

### Na akkoord te wijzigen
| Waar | Wat |
|---|---|
| **Brief**, detailpagina | "met een kort citaat per reviewer (met vertaling…)" wordt "met per reviewer onze interpretatie (bereik), medium, datum en links naar hun review; een kort citaat alleen bij reviewers die daar toestemming voor gaven". "Laatst bijgewerkt" wordt bijgewerkt |
| **Besluitenlog** | A9.3 (citaten op de site) en D14 (vertaling citaten) worden vervangen door deze ADR |
| **ADR-0004** | Krijgt een verwijzing: het bewijs per score is een interne passage, geen gepubliceerd citaat |
| **ADR-0005 / `docs/data-model.md`** (backend) | `quote` wordt een privé-entiteit `evidence`, met openbaar alleen een hash en een zinsindex. `purpose = uitgelicht`, `highlight_quote_id` en de openbare vertalingen vervallen. Nieuw: `source_terms_check`, `source_consent` (reikwijdte per bron), `retention.jsonl`. `review_pro_con` wordt een vaste lijst sleutels. Er komen checks per versie. In totaal 13 wijzigingen, zie de spike over opslag §2.3 |
| **Rubric** (backend) | `rubric-v2` en `extraction-v2`. §1 punt 3 krijgt de nieuwe opt-outtoets. Regel 5 wordt een "passage, alleen intern". In totaal 10 wijzigingen, zie de spike over opslag §2.4 |
| **Design system en schermen** (UX) | `Quote` (§8.9) vervalt als los component en wordt `ReviewSource`, met optioneel `EvidenceQuote` alleen bij toestemming. Aanpassingen in detail.md, compare.md, jargon.md ("Onze interpretatie") en de mocks. Believe in the Run vervalt als voorbeeld |
| **TEAM.md** (PM) | De afspraak "geen echte citaten in docs en PR's" |
| **Bronnenonderzoek** (backend) | `2026-12-reviewers-geschreven.md` en de juridische notities: Running Shoes Guru is Nederlands, niet Amerikaans |

### Per rol
- **Backend:** de uitgebreide toets per bron, de privé-map met de bewaartermijn en het wislog, en de overlapcontrole in de extractiesessie. Daarnaast `rubric-v2`, `extraction-v2` en de wijzigingen in het datamodel.
- **QA:** automatiseert de 36 testcases van de overlapcontrole. Bouwt de CI-checks: geen brontekst in `data/`, een geldig controlelog per goedgekeurde tekst, en scores alleen bij de eigen versie.
- **UX en frontend:** de reviewers-sectie zonder citaten volgens `reviews-zonder-citaten.md`, en de mock bijwerken.
- **PO:** het standaardverzoek en de follow-ups versturen vanaf het projectadres. Bij elke goedkeuring de vaste controlevraag beantwoorden.

### Wat we uitsluiten
- Citaten zonder toestemming.
- Samenvattingen per review.
- Logo's van reviewers.
- Ruwe reviewtekst of citaten in de openbare repo, in artifacts of in PR-teksten.
- Bronnen gebruiken waarvan de toets niet rond is.

### Risico's
| Risico | Kans | Maatregel |
|---|---|---|
| **Weinig reviewers per schoen** (ca. 1,5–2) | Zeker | "Gebaseerd op 1 bron" tonen. Toestemmingsverzoeken versturen. Bieganie.pl afronden. Hardloopnieuws.nl als reserve |
| **Juridische inschatting klopt niet** (het is bureauonderzoek, geen advies) | Middel | De vragen voor een IE-advocaat in `docs/STATUS.md`, met het moment waarop het antwoord nodig is |
| **Echte citaten in de geschiedenis van `main` en in PR #13** | Zeker (staat er) | Vervangen op `main`. PR #13 sluiten en de branch verwijderen. Eventueel GitHub Support, pas na advies |
| **De overlapcontrole mist vertaalde overname** | Middel | De werkregel "NL vertaalt EN" en de vaste controlevraag van de PO |
| **Lokale privé-map** (Mac kwijt of kapot) | Laag | Geen probleem: de tekst is tijdelijk en we halen hem opnieuw op. De `content_hash` toont of hij veranderd is |
| **Claude Code bewaart sessielogs** met reviewtekst | Onbekend | Niet geverifieerd. DevOps zoekt de bewaarinstellingen van Claude Code en Anthropic uit (advocaatvraag 5) |

## Ter beslissing door de PO
1. Akkoord op deze ADR: citaten **A nu, plus C per bron**.
2. Regel **R3**: blokkeert een algemeen reproductieverbod alleen citaten (voorstel), of telt het als hard verbod?
3. **De bewaartermijn**: 7 dagen na de beslissing, uiterlijk 30 dagen na het ophalen.
4. **PR #13 sluiten** en de lessen zonder citaten bewaren.
5. **Het standaardverzoek en de follow-ups** versturen (na akkoord op de tekst).
