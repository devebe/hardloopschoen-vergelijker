# Voorwaardentoets reviewerbronnen (december 2026)

_Uitgevoerd door backend op 21 december 2026. Aanleiding: de juridische toets (`docs/legal/2026-12-juridische-toets-reviewaggregatie.md`) en besluit D41 (Believe in the Run valt af). Dit is geen juridisch advies._

**Status: voorstel.** De PO beslist over de oordelen. Wijzigingen aan de rubric, het datamodel en ADR-0004 gaan via de PM. Tot de PO deze toets heeft goedgekeurd, gebruiken we geen enkele bron.

## Samenvatting
- **8 bronnen getoetst.** Van alle 8 zijn robots.txt, TDMRep en de meta-tags gelezen. Bij 7 zijn de voorwaarden of het vervangende juridische document gelezen.
- **Toegelaten (4)**: WearTesters, Running Shoes Guru, Runner's World NL en Correr una Maratón. Bij Correr una Maratón staat er een voorbehoud bij (regel R3).
- **Reserve, toegelaten (1)**: Hardloopnieuws.nl. Deze bron reviewt geen Puma, Nike of Saucony (A4.7).
- **Onbeslist (1)**: Bieganie.pl. Het privacybeleid verwijst naar een apart "Regulamin Serwisu", maar dat document heb ik niet gevonden.
- **Alleen met toestemming (2)**: Road Trail Run en The Run Testers. Beide hebben een AI-opt-out in robots.txt. Toestemming is gevraagd op 1 december; er is nog geen antwoord.
- **Nieuw ten opzichte van eerdere aannames**:
  - Running Shoes Guru is in **Amsterdam** gevestigd (RSGMedia, ingeschreven bij de KvK). Het is dus geen Amerikaanse bron, en het databankenrecht kan meespelen.
  - De PXR-voorwaarden waren nu wel te lezen. Ze gelden alleen voor abonnees en kopers, niet voor bezoekers van de site.
  - Road Trail Run maakt in robots.txt nu een **uitdrukkelijk voorbehoud op grond van art. 4 DSM** ("Content-Signal").

## Werkwijze
- Per site gelezen: `robots.txt`, `/.well-known/tdmrep.json`, `/ai.txt`, de HTTP-headers en meta-tags van de homepage, en de juridische pagina's die in de footer of de sitemap staan (voorwaarden, disclaimer, colofon, aviso legal, privacybeleid). Daarnaast heb ik bekende paden geprobeerd (`/terms/`, `/terms-of-use/`, `/disclaimer/`, `/algemene-voorwaarden/`, `/regulamin-serwisu/` en dergelijke).
- **Client**: `curl` met één vaste, generieke user agent zonder persoonsgegevens, met 1 seconde pauze tussen verzoeken. Geen crawls. Paden die robots.txt uitsluit (zoals het forum van Bieganie.pl) heb ik niet opgehaald.
- **PXR**: `curl` kreeg op alle PXR-domeinen opnieuw een lege reactie ("Empty reply from server"). Via WebFetch kwam de pagina wel binnen. Dat was een gewoon verzoek; er is geen challenge, captcha of blokkade omzeild. Ik heb de pagina gelezen en in eigen woorden samengevat.
- **Gezocht op**: AI, machine learning, tekst- en datamining, scrapen, crawlen, robots/spiders, kopiëren, reproduceren, compileren/compilations, aggregeren, derivative works, "substitute for the service", persoonlijk/niet-commercieel gebruik. Ook in het Nederlands, Spaans en Pools.
- **Geen kopie van voorwaarden in de repo.** Hieronder staan alleen samenvattingen, met een link en hooguit een paar sleutelwoorden.
- **Vestigingsland**: uit het impressum, colofon, aviso legal, privacybeleid of de footer. KvK-, KRS- of NIF-registers zelf heb ik niet geraadpleegd. Huisadressen van privépersonen laat ik weg.

---

## 1. Uitgebreide opt-outcheck (voorstel)

### 1.1 Wat we controleren
| # | Signaal | Waar | Telt als |
|---|---|---|---|
| S1 | AI-/TDM-bots uitgesloten (ClaudeBot, anthropic-ai, GPTBot, CCBot, Google-Extended e.d.) | robots.txt | Opt-out (hard) |
| S2 | `Content-Signal` met `ai-input=no` of `ai-train=no`, of een tekst die verwijst naar art. 4 DSM | robots.txt | Opt-out (hard) |
| S3 | `tdm-reservation: 1` | `/.well-known/tdmrep.json`, HTTP-header, `<meta name="tdm-reservation">` | Opt-out (hard) |
| S4 | `noai`, `noimageai` of vergelijkbaar | meta robots, `X-Robots-Tag` | Opt-out (hard) |
| S5 | Regels voor AI of TDM | `/ai.txt` | Opt-out (hard) |
| S6 | AI, machine learning of tekst- en datamining verboden | voorwaarden, impressum | Opt-out (hard) |
| C1 | Verbod op **compileren** ("compilations"), **aggregeren** of **derivative works** | voorwaarden | Clausule (hard) |
| C2 | Verbod op **scrapen**, crawlen, "robots", "spiders" | voorwaarden | Clausule (hard) |
| C3 | Verbod op gebruik als bron van of vervanging voor de dienst ("substitute for the service") | voorwaarden | Clausule (hard) |
| C4 | Licentie beperkt tot **persoonlijk** of **niet-commercieel** gebruik, voor bezoekers van de site | voorwaarden | Clausule (hard) |
| C5 | Algemeen verbod op kopiëren of reproduceren zonder toestemming ("alle rechten voorbehouden", "reproducción total o parcial") zonder C1–C4 | voorwaarden, footer | Clausule (zacht) |
| B1 | Bot-blokkade (403, challenge, captcha) | elk verzoek | Geen toegang |

### 1.2 Beslisregels
- **R1**: Een hard signaal (S1–S6) of een harde clausule (C1–C4) maakt het oordeel **`alleen met toestemming`**. De PO kan besluiten dat een bron **`valt af`**, zoals bij Believe in the Run (D41: C1 en C4, plus een kopieerverbod).
- **R2**: Bij B1 is het oordeel `valt af`. We omzeilen nooit (ongewijzigd).
- **R3 (voorstel, de PO beslist)**: Een **zachte clausule (C5)** blokkeert het afleiden van scores en het linken niet. Zo'n clausule herhaalt in feite wat het auteursrecht al zegt, en wij publiceren geen tekst van de bron. Ze blokkeert wel **citaten** zonder toestemming. Leest de PO D41 als "elk reproductieverbod", dan valt C5 onder R1.
- **R4**: Bestaat een voorwaardendocument volgens de site zelf, maar kan ik het niet vinden of lezen? Dan is het oordeel **`onbeslist`**, nooit `toegelaten`.
- **R5**: Gelden de voorwaarden alleen voor kopers of abonnees (zoals bij PXR)? Dan leggen we ze vast, maar ze tellen niet als clausule voor bezoekers.
- **R6**: Toestemming (`source_consent.status = ja`) heft R1 op, maar alleen binnen de afgesproken reikwijdte (scores, link, citaat, vertaling).

### 1.3 Voorstel voor velden (datacontract, via de PM)
De bestaande velden `tdm_opt_out`, `opt_out_checked_at` en `opt_out_how` op `source` worden vervangen door een historietabel. Op `source` blijft alleen de laatste uitkomst staan.

**Nieuw: `source_terms_check`**, één rij per toets per bron.
| Veld | Type | Toelichting |
|---|---|---|
| id, source_id | | |
| checked_at | datum | Bijv. 2026-12-21 |
| checked_by | tekst | `backend`, `po`, `opdracht` |
| terms_url | lijst van URL's | Gelezen documenten: voorwaarden, disclaimer, colofon, impressum, aviso legal, privacy |
| terms_version_date | datum, leeg | "Laatst gewijzigd" volgens het document zelf |
| terms_hash | tekst | SHA-256 van de genormaliseerde tekst. Daarmee zien we wijzigingen zonder een kopie te bewaren |
| terms_found | enum | `gelezen`, `niet_gevonden`, `niet_bereikbaar`, `alleen_kopers` (R5) |
| terms_flags | set | `c1_compileren_aggregeren_derivative`, `c2_scrapen`, `c3_substitute`, `c4_persoonlijk_niet_commercieel`, `c5_generiek_reproductieverbod`, `s6_ai_tdm` |
| terms_summary | tekst | **In eigen woorden**, hooguit enkele sleutelwoorden tussen aanhalingstekens. Nooit een kopie |
| robots_result | tekst | Bijv. "ClaudeBot Disallow /", "geen AI-regels" |
| robots_hash | tekst | SHA-256 van robots.txt |
| tdm_signals | object | `tdmrep_file`, `tdm_header`, `tdm_meta`, `noai_meta`, `ai_txt`, `content_signal`: elk `afwezig`, `toegestaan` of `voorbehoud`, met waarde |
| publisher_name | tekst | Rechtspersoon of handelsnaam. Geen huisadres van privépersonen |
| publisher_country | ISO-code | Bijv. `NL`, `US`, `GB` |
| publisher_in_eu | bool | Bepaalt of het databanken- en persuitgeversrecht meespelen |
| publisher_kind | enum | `persuitgever_mogelijk` (redactie met hoofdredacteur), `reviewsite`, `blog_particulier` |
| database_right_relevant | bool | Waar bij `publisher_in_eu` |
| press_right_relevant | bool | Waar bij `publisher_in_eu` en `persuitgever_mogelijk` |
| verdict | enum | `toegelaten`, `alleen_met_toestemming`, `valt_af`, `onbeslist` |
| verdict_reason, missing | tekst | Bij `onbeslist`: wat er ontbreekt |
| quotes_allowed | bool | Alleen waar met toestemming (§3 van de citatenopties van de PM) |
| next_check_due | datum | Zie 1.4 |

**Op `source`**: `terms_verdict`, `terms_checked_at` en `terms_check_id` (de laatste toets). `admitted` vereist `terms_verdict = toegelaten`, of een toestemming die R1 opheft.

### 1.4 Herhaling
- **Volledig (handmatig)**: elk kwartaal (de eerste keer op 21 maart 2027), bij elke nieuwe bron, en na een besluit van de PO.
- **Licht (automatisch, zonder LLM)**: vóór elke batch extracties (rubric §1 punt 3) en in de dagelijkse scraper. Die haalt robots.txt, TDMRep en de voorwaardenpagina op en vergelijkt de hashes.
  - Wijzigt een hash, dan zet de check de bron op `onbeslist` en stopt de extractie. Er volgt een handmatige herlezing.
  - Is de voorwaardenpagina onbereikbaar, dan stopt de check ook en logt de fout per bron.
- **Bewijs**: we bewaren per toets de URL, de datum, de hash en een samenvatting, niet de tekst. Dat dekt de toets "op het moment van kopiëren" (LAION).

### 1.5 Voorstel voor rubric §1 punt 3 (nieuwe tekst)
> 3. De bron heeft een **geldige voorwaardentoets** (`terms_verdict = toegelaten`, niet ouder dan een kwartaal, en de hashes zijn niet gewijzigd), of heeft **toestemming** gegeven binnen de reikwijdte. De toets omvat AI- en TDM-opt-outs (robots.txt, TDMRep, meta-tags, ai.txt, Content-Signal, voorwaarden) **en** clausules die compileren, aggregeren, scrapen, derivative works, "substitute" of alleen persoonlijk gebruik voorschrijven (`docs/sources/2026-12-voorwaardentoets.md`).

---

## 2. Toets per bron (21 december 2026)

### Overzicht
| Bron | Uitgever, land | EU | Soort | Databank / pers | Opt-out | Clausules | Oordeel |
|---|---|---|---|---|---|---|---|
| WearTesters | WearTesters (VS) | Nee | Reviewsite | Nee / nee | Geen | Geen voorwaarden gevonden | **Toegelaten** |
| Running Shoes Guru | RSGMedia, Amsterdam (NL) | Ja | Reviewsite | Ja / waarschijnlijk niet | Geen | Geen | **Toegelaten** |
| Road Trail Run | Road Trail Run, New Hampshire (VS) | Nee | Reviewsite (blog) | Nee / nee | **Ja** (S1, S2) | Geen voorwaarden gevonden | **Alleen met toestemming** (gevraagd 1-12) |
| The Run Testers | The Run Testers Ltd, Londen (VK) | Nee | Reviewsite (journalisten) | Nee (vermoedelijk) / nee | **Ja** (S1) | Geen | **Alleen met toestemming** (gevraagd 1-12) |
| Hardloopnieuws.nl | Running&Sound, Emmen (NL) | Ja | Nieuwsportaal met hoofdredacteur | Ja / mogelijk | Geen | Geen voorwaarden gevonden | **Toegelaten** (reserve) |
| Runner's World NL | PXR Mag B.V., Amsterdam (NL), onder licentie van Hearst | Ja | Tijdschrift | Ja / **ja** | Geen | Alleen voor kopers (R5) | **Toegelaten**, geen citaten zonder toestemming |
| Bieganie.pl | AIR SPORT Sp. z o.o., Międzyzdroje (PL) | Ja | Portaal met hoofdredacteur | Ja / mogelijk | Geen | "Regulamin Serwisu" niet gevonden | **Onbeslist** |
| Correr una Maratón | Eduardo Mateos González, Estepona (ES) | Ja | Blog van een particulier | Ja / nee (blog) | Geen | C5 (zacht) | **Toegelaten** onder R3 |

### WearTesters
| Punt | Uitkomst |
|---|---|
| Gelezen | [robots.txt](https://weartesters.com/robots.txt), [privacybeleid](https://weartesters.com/privacy/) (bijgewerkt 5-9-2018), [about](https://weartesters.com/about-weartesters/), [contact](https://weartesters.com/contact/), page-sitemap |
| Voorwaarden | **Geen voorwaardenpagina.** De page-sitemap bevat er geen, en `/terms/` en vergelijkbare paden verwijzen door naar de homepage. Het privacybeleid gaat alleen over persoonsgegevens |
| robots.txt | Alleen `User-agent: *` met een Disallow op het beheerpad. Geen AI-regels |
| TDMRep / meta / ai.txt | Geen tdmrep.json (de site geeft een HTML-pagina terug), geen TDM-header, meta robots "index, follow". `/ai.txt` verwijst door (301) en is geen ai.txt-bestand |
| Vestiging | VS. De oprichters en testers zijn Amerikaans, en het privacybeleid heeft een paragraaf over Californië. Geen bedrijfsadres gevonden. Eén medewerker woont in Spanje (de Spaanstalige tak), maar dat verandert niets aan de uitgever |
| Databank / pers | Niet van toepassing (geen EU-maker, geen EU-uitgever) |
| Oordeel | **Toegelaten.** Er is geen contractuele beperking; het auteursrecht blijft gelden, dus geen citaten zonder grondslag |

### Running Shoes Guru
| Punt | Uitkomst |
|---|---|
| Gelezen | [robots.txt](https://www.runningshoesguru.com/robots.txt), [juridische disclaimer](https://www.runningshoesguru.com/running-shoes-guru-legal-disclaimer/), [about](https://www.runningshoesguru.com/about/) |
| Voorwaarden | De disclaimer gaat alleen over garanties, aansprakelijkheid en affiliatelinks. **Geen** verbod op kopiëren, scrapen of compileren, en geen AI-clausule. `/terms/` en `/terms-of-use/` geven 404 |
| robots.txt | `User-agent: *` met `Allow: /`. Alleen SEO-bots en Bytespider worden uitgesloten. Geen AI-regels |
| TDMRep / meta / ai.txt | Geen |
| Vestiging | **Nederland.** De footer noemt "RSGMedia" met een KvK-inschrijving in Amsterdam ("Made in Amsterdam"). De oprichter woont in Amsterdam; de meeste testers wonen in de VS |
| Databank / pers | **Databankenrecht: ja** (EU-maker). Persuitgeversrecht: waarschijnlijk niet (een reviewsite zonder redactionele structuur zoals een tijdschrift; twijfel voor de advocaat) |
| Oordeel | **Toegelaten.** Let op: de site toont ook een "user score" van lezers; die gebruiken we niet (A4.4) |

### Road Trail Run
| Punt | Uitkomst |
|---|---|
| Gelezen | [robots.txt](https://www.roadtrailrun.com/robots.txt), [about](https://www.roadtrailrun.com/p/about-us.html), [contact](https://www.roadtrailrun.com/p/contact-us.html), [overzicht](https://www.roadtrailrun.com/p/blog-page.html) |
| Voorwaarden | Geen voorwaardenpagina gevonden. In de footer alleen "All Rights Reserved" (C5). Het platform is Blogger |
| robots.txt | **Uitdrukkelijk voorbehoud.** De bron gebruikt "Content-Signal" van Cloudflare: `search=yes`, `ai-train=no`, `use=reference`. Een commentaar noemt dit een "express reservation" onder art. 4 van de DSM-richtlijn. ClaudeBot, anthropic-ai, Claude-Web, GPTBot, CCBot en andere bots krijgen `Disallow: /`. Aan het eind staat `User-agent: *` met `Disallow: /`, naast een eerdere `*`-groep met `Allow: /`. Dat is dubbelzinnig; ik lees het als "onbekende bots niet welkom" |
| TDMRep / meta / ai.txt | Geen tdmrep.json, geen ai.txt |
| Vestiging | **VS** (postadres in New Hampshire, op de contactpagina) |
| Databank / pers | Niet van toepassing |
| Oordeel | **Alleen met toestemming** (R1: S1 en S2). Toestemming gevraagd op 1 december 2026, nog geen antwoord |

### The Run Testers
| Punt | Uitkomst |
|---|---|
| Gelezen | [robots.txt](https://theruntesters.com/robots.txt), [privacybeleid](https://theruntesters.com/privacy-policy/) (bevat ook "Terms of Service" van advertentienetwerk Raptive), ["Using This Website"](https://theruntesters.com/using-this-website/), [contact](https://theruntesters.com/contact/) |
| Voorwaarden | De Raptive-voorwaarden gaan over arbitrage, aansprakelijkheid en dataverzameling. "Using This Website" is een disclaimer over juistheid en links. **Geen** verbod op kopiëren, scrapen of compileren, en geen AI-clausule. `/terms/` geeft 404 |
| robots.txt | **AI-opt-out** (blok van Raptive): ChatGPT-User, GPTBot, anthropic-ai, Claude-Web, CCBot, FacebookBot en PiplBot krijgen `Disallow: /`. ClaudeBot staat er niet in, maar de bedoeling is duidelijk |
| TDMRep / meta / ai.txt | Geen |
| Vestiging | **Verenigd Koninkrijk** (The Run Testers Ltd, Londen, volgens het privacybeleid). Het is een groep Britse journalisten |
| Databank / pers | Na de Brexit vermoedelijk een maker uit een derde land (niet gecontroleerd). Persuitgeversrecht: nee (niet in de EU gevestigd) |
| Oordeel | **Alleen met toestemming** (R1: S1). Toestemming gevraagd op 1 december 2026, nog geen antwoord |

### Hardloopnieuws.nl
| Punt | Uitkomst |
|---|---|
| Gelezen | [robots.txt](https://www.hardloopnieuws.nl/robots.txt), [colofon](https://www.hardloopnieuws.nl/colofon/), [privacybeleid](https://www.hardloopnieuws.nl/privacybeleid/) |
| Voorwaarden | Geen algemene voorwaarden of disclaimer gevonden (`/disclaimer/` en `/algemene-voorwaarden/` geven 404). Het privacybeleid gaat alleen over persoonsgegevens en kiest Nederlands recht |
| robots.txt | Alleen `/ads` uitgesloten. Geen AI-regels |
| TDMRep / meta / ai.txt | Geen |
| Vestiging | **Nederland**: Running&Sound in Emmen, met een KvK-nummer in het privacybeleid |
| Databank / pers | Databankenrecht: ja. **Persuitgeversrecht: mogelijk.** Het is een nieuwsportaal met een hoofdredacteur en vaste medewerkers. Het colofon zegt ook dat de redactie dagelijks nieuws van andere sites overneemt, met een korte inleiding en een link |
| Oordeel | **Toegelaten.** Blijft reserve (A4.7): geen reviews van Puma, Nike of Saucony |

### Runner's World Nederland (PXR)
| Punt | Uitkomst |
|---|---|
| Gelezen | [robots.txt](https://www.runners.nl/robots.txt), [colofon](https://www.runners.nl/pagina/colofon), [PXR-voorwaarden](https://www.pxr.nl/voorwaarden-pxrmag) (versie "laatst gewijzigd 28 maart 2025", via WebFetch). Het [privacybeleid](https://privacy.pxr.nl) gaf een lege reactie en is niet gelezen |
| Voorwaarden | Volgens art. 1 en 2 gelden de voorwaarden voor **abonnees en kopers**, niet voor bezoekers van de gratis site (R5). Art. 22 zegt dat het intellectuele eigendom bij PXR of zijn licentiegevers ligt. Art. 56–58 en 66–68 beperken digitale edities en e-courses tot "eigen gebruik", met een persoonlijk, niet-overdraagbaar gebruiksrecht. Er is **geen** clausule over websiteartikelen, scrapen, aggregeren, TDM of AI. Dat bevestigt en verbreedt de controle van de PO op 1 december |
| robots.txt | Alleen beheer- en zoekpaden uitgesloten (ook een pad `*/aggregate`, dat een technisch pad is en geen verbod). Geen AI-regels |
| TDMRep / meta / ai.txt | Geen. Meta robots "all" |
| Vestiging | **Nederland**: PXR Mag B.V., Amsterdam (KvK volgens de voorwaarden). De site draait "by Permission of Hearst Magazines, Inc." (VS) |
| Databank / pers | **Databankenrecht: ja. Persuitgeversrecht: ja.** Het is een tijdschrift met een hoofdredacteur en een redactie. Het recht vervalt twee jaar na publicatie (niet gecontroleerd) |
| Oordeel | **Toegelaten** voor scores en een link. **Geen citaten zonder toestemming** (persuitgeversrecht; één zin kan meer zijn dan "very short extracts"). Kanttekening: de Amerikaanse Runner's World (Hearst) sluit AI uit. Of de licentievoorwaarden van Hearst doorwerken naar runners.nl, is niet te zien (open punt) |

### Bieganie.pl
| Punt | Uitkomst |
|---|---|
| Gelezen | [robots.txt](https://bieganie.pl/robots.txt), [privacybeleid](https://bieganie.pl/polityka-prywatnosci/), [contact](https://bieganie.pl/kontakt/), [redactie](https://bieganie.pl/redakcja/), page-sitemap, [kampreglement](https://bieganie.pl/obozybiegowe/regulamin/) (niet relevant) |
| Voorwaarden | **Niet gevonden.** Het privacybeleid verwijst naar een apart "Regulamin Serwisu Bieganie.pl" met de regels voor registratie en gebruik. Dat staat niet in de sitemap of de footer, en de geprobeerde paden geven 404. De forumpaden sluit robots.txt uit; die heb ik niet opgehaald. In de footer alleen "Wszelkie prawa zastrzeżone" (alle rechten voorbehouden, C5) |
| robots.txt | Alleen beheer- en forumpaden uitgesloten. Geen AI-regels |
| TDMRep / meta / ai.txt | Geen |
| Vestiging | **Polen**: AIR SPORT Sp. z o.o. (KRS, rechtbank Szczecin). De contactpagina noemt een hoofdredacteur en een juridisch adviseur. Het privacybeleid noemt twee verschillende huisnummers voor dezelfde vestiging |
| Databank / pers | Databankenrecht: ja. **Persuitgeversrecht: mogelijk** (een redactie met een hoofdredacteur) |
| Oordeel | **Onbeslist** (R4). Ontbreekt: het Regulamin Serwisu. Voorstel: de redactie (`redakcja@`) om het reglement vragen, gecombineerd met een toestemmingsverzoek. Waarschijnlijk gaat het reglement vooral over het forum, maar dat is niet aangetoond |

### Correr una Maratón
| Punt | Uitkomst |
|---|---|
| Gelezen | [robots.txt](https://www.correrunamaraton.com/robots.txt), [aviso legal](https://www.correrunamaraton.com/aviso-legal/) (bijgewerkt februari 2026) |
| Voorwaarden | Onder "Propiedad intelectual" staat dat alle inhoud van de eigenaar is en dat **reproductie, geheel of gedeeltelijk, zonder uitdrukkelijke toestemming verboden** is (C5). Er is **geen** verbod op compileren, aggregeren, scrapen of derivative works, geen beperking tot persoonlijk gebruik en geen AI- of TDM-clausule. Spaans recht is van toepassing. Productmonsters van merken worden in het artikel vermeld |
| robots.txt | De Engelse versie `/en/` is uitgesloten voor alle bots; de Spaanse reviews niet. SEO-bots, Bytespider, Amazonbot en de bibliotheek "Scrapy" krijgen `Disallow: /`. Geen regels voor AI-bots. Onze scraper gebruikt geen Scrapy-user agent, maar mag ook niet zo heten |
| TDMRep / meta / ai.txt | Geen |
| Vestiging | **Spanje**: een particulier (eenmanszaak met NIF) in Estepona, Málaga |
| Databank / pers | Databankenrecht: mogelijk (een EU-ingezetene als maker). Persuitgeversrecht: nee (blog van één persoon, overweging 56) |
| Oordeel | **Toegelaten onder R3**: scores en een link wel, citaten niet zonder toestemming. Wijst de PO R3 af, dan wordt het oordeel `alleen met toestemming` |

---

## 3. Wat blijft er over

### Startlijst na deze toets
| Bron | Vóór D41 (A4.8) | Na D41 en deze toets |
|---|---|---|
| Believe in the Run | Startlijst | **Valt af** (D41) |
| WearTesters | Startlijst | Toegelaten |
| Running Shoes Guru | Startlijst | Toegelaten |
| Runner's World NL | Startlijst | Toegelaten (geen citaten) |
| Correr una Maratón | Startlijst | Toegelaten onder R3 |
| Bieganie.pl | Startlijst | **Onbeslist** |
| Hardloopnieuws.nl | Reserve | Toegelaten (reserve) |
| Road Trail Run | Toestemming gevraagd | Alleen met toestemming |
| The Run Testers | Toestemming gevraagd | Alleen met toestemming |

**Nu bruikbaar na goedkeuring van de PO: 4 bronnen** (EN 2, NL 1, ES 1). Komt Bieganie.pl rond, dan zijn het er 5. Vóór D41 waren het er 6.

### Reviewers per schoen (schatting)
_Een schatting op basis van wat ik weet over welke merken deze bronnen reviewen, en de steekproeven uit ronde 2. Niet per schoen geteld._

| Merk (wegschoenen) | WT | RSG | RW NL | CuM | Bieganie | Populair model | Minder bekend model |
|---|---|---|---|---|---|---|---|
| Nike (Pegasus, Vomero, Vaporfly, Alphafly, Invincible) | Vaak | Vaak | Soms | Vaak | Soms | 2–4 | 0–1 |
| Saucony (Ride, Guide, Triumph, Endorphin) | Soms | Vaak | Soms | Vaak | Soms | 2–4 | 0–2 |
| Puma (Deviate Nitro, Velocity Nitro, MagMax, ForeverRun) | Soms | Soms | Soms | Soms | Soms | 1–3 | 0–1 |

- **Met de 4 toegelaten bronnen**: een populaire schoen krijgt naar schatting **2–3 stemmen**, een minder bekende **0–1**. Over 30–50 schoenen gemiddeld ongeveer **1,5–2**.
- **Vóór D41** (6 bronnen, met Believe in the Run, dat bijna elke Nike-, Saucony- en Puma-wegschoen reviewt): naar schatting **3–5** voor een populaire schoen en gemiddeld ongeveer **2,5–3**.
- **Gevolg**: veel schoenen krijgen "gebaseerd op 1 bron" of geen reviewerbereik. De pilot Nike Vomero 18 houdt alleen WearTesters over (n = 1; Running Shoes Guru had geen review van de Vomero 18).
- **Met toestemming** van Road Trail Run en The Run Testers komt er voor populaire schoenen 1–2 stemmen bij. Beide reviewen Nike, Saucony en Puma uitgebreid.

---

## 4. Open punten voor de PM en de PO
1. **Goedkeuring van regel R3** (een zachte clausule C5 blokkeert scores en links niet, maar wel citaten). Dit bepaalt het oordeel over Correr una Maratón, en mogelijk later ook over Road Trail Run en Bieganie.pl (beide "alle rechten voorbehouden").
2. **Bieganie.pl**: de redactie om het Regulamin Serwisu vragen, en het toestemmingsverzoek meteen meesturen. Tot die tijd: `onbeslist`, en niet gebruiken.
3. **Toestemmingsverzoeken die het waard zijn** (met het standaardverzoek uit opdracht punt 7):
   - Correr una Maratón en Runner's World NL: voor citaten. Bij Runner's World NL speelt het persuitgeversrecht.
   - Bieganie.pl: zie punt 2.
   - Running Shoes Guru: een Nederlandse uitgever; geeft extra zekerheid over het databankenrecht.
   - De drie lopende verzoeken (Doctors of Running, Road Trail Run en The Run Testers) aanvullen met de expliciete reikwijdte: scores afleiden, linken, en optioneel één zin citeren en vertalen.
4. **Hearst-licentie**: runners.nl draait onder licentie van Hearst, dat in de VS AI uitsluit. Vraag aan PXR of Hearst-voorwaarden voor de site gelden.
5. **Datacontract**: `source_terms_check` en de nieuwe velden op `source` (§1.3) zijn een contractwijziging. De PM meldt ze aan frontend. De site toont deze velden niet; QA toetst de checks.
6. **Rubric §1 punt 3** en **ADR-0004** (of een nieuwe ADR voor het reviewdatabeleid): de nieuwe tekst uit §1.5 wacht op akkoord van de PO.
7. **Eerdere documenten corrigeren**: in de juridische notities en in `docs/sources/2026-12-reviewers-geschreven.md` staat Running Shoes Guru als (waarschijnlijk) Amerikaans. Het is Nederlands.
8. **Vragen voor de IE-advocaat** (aanvulling op de lijst in het rapport):
   - a. Is een algemeen reproductieverbod in de voorwaarden (C5) een voorbehoud tegen TDM in de zin van art. 4 lid 3 DSM, of in de Spaanse en Poolse implementatie daarvan? _Vóór livegang._
   - b. Is het "Content-Signal" van Road Trail Run (`ai-train=no`, `use=reference`, zonder `ai-input`) een voorbehoud tegen onze extractie, ook als we niet trainen? _Alleen relevant als de toestemming uitblijft._
   - c. Running Shoes Guru (NL) en de vier andere EU-bronnen: hoe ver reikt het databankenrecht bij een dagelijkse scraper die per review een paar scores afleidt? _Vóór livegang met die bronnen._
   - d. Zijn Hardloopnieuws.nl en Bieganie.pl perspublicaties? _Vóór livegang met die bronnen._
9. **Niet geverifieerd**: de KvK-, KRS- en NIF-registers zelf; het privacybeleid van PXR; het Regulamin Serwisu van Bieganie.pl; het bedrijfsadres van WearTesters; of het Verenigd Koninkrijk als derde land geldt voor het databankenrecht; de geldigheidsduur van het persuitgeversrecht.
