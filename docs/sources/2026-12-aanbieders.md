# Aanbiedersonderzoek: webwinkels per land (december 2026)

_Uitgevoerd door backend op 1 december 2026, voor issue #16 (besluit A8.2). Basis: databeleid "Beschikbaarheid boven prijs" in de brief, en de besluiten A1, A2.6, A5.4, A7.1 en A8.1–A8.3 (`docs/sessions/2026-12-01-besluiten.md`)._

**Dit document is een kandidatenlijst.** De PO kiest 3–4 aanbieders per land. De merkwebsite is altijd aanbieder #1 en staat hier niet in. Er is niets gebouwd.

> **Bijgewerkt op 1 december 2026 (middag), issue #22.** De PO heeft gekozen (D16–D18). De gekozen aanbieders zijn daarna gecontroleerd op voorwaarden, levering naar BE, Run2Day en Puma. Zie [Controle na keuze (D16–D18)](#controle-na-keuze-d16d18). Belangrijkste uitkomsten: **Zalando (NL, BE, DE) en Intersport NL gaven 's middags een bot-blokkade** (403), terwijl ze 's ochtends bereikbaar waren. **Sport 2000 NL levert naar BE** (Runnersworld noemt BE nergens). Engelhorn verkoopt **geen Puma-wegschoenen**. Run2Day geeft nog steeds 503.

## Samenvatting
- **20 aanbieders onderzocht** over NL, BE en DE (sommige in meer landen): 9 voor NL, 10 voor BE, 8 voor DE.
- **Voldoen**: Zalando (NL, BE, DE), Runnersworld (NL), Intersport NL, Sport 2000 NL, Runners' lab (BE), SportScheck (DE), Intersport DE, engelhorn (DE).
- **Twijfel**: bol.com (NL, BE), 21RUN (DE, en NL/BE via de EU-shop), Run2Day (NL).
- **Vallen af**: Decathlon (NL, BE, DE), Plutosport (NL, BE), Keller Sports, Bike24, JD Sports BE (bot-blokkade); Intersport BE (AI-opt-out); FuturumShop, Sport 2000 BE, A.S.Adventure (geen passend assortiment of geen webshop gevonden).
- **BE is het dunst.** Er zijn twee aanbieders die zonder voorbehoud voldoen (Zalando BE, Runners' lab). Voor 3–4 is een keuze van de PO nodig (zie [Twijfelgevallen](#twijfelgevallen-voor-de-po)).
- **Eén parser voor meer landen**: Zalando (NL, BE, DE), bol.com (NL, BE), 21RUN (DE, EU). Runnersworld en Sport 2000 NL draaien op hetzelfde platform (NextChapter) en delen dus ook een parser.

## Werkwijze
Zelfde methode als de bronnenverkenning per merk (`docs/data-model-concept.md` §1).
- Eenmalige steekproef op **1 december 2026**, vanaf één thuis-IP.
- Alleen `curl` met één vaste, generieke user agent zonder persoonsgegevens: `Mozilla/5.0 (compatible; shoe-availability-research/0.1)`. Geen headless browser, geen cookies, geen andere user agents.
- Per aanbieder: `robots.txt`, de homepage, zo nodig één overzichtspagina om een productlink te vinden, en 1 productpagina. Minstens 3 seconden pauze tussen verzoeken. Geen sitemaps, geen crawls.
- **Blokkade** = 403, captcha, Cloudflare-/Akamai-challenge of een vergelijkbare botpagina. Niet omzeild.
- **robots.txt**: volledig gelezen per user-agentgroep. Gezocht naar regels voor productpagina's en naar een AI-opt-out (`Disallow: /` voor ClaudeBot, anthropic-ai, GPTBot, Google-Extended, PerplexityBot e.d.). Een AI-opt-out betekent: valt af.
- **Beschikbaarheid**: alleen gekeken naar de server-HTML. JSON-LD (`offers.availability`) of microdata (`itemprop="availability"`). Daarnaast genoteerd wat er verder in de HTML staat (bijv. voorraad per maat in een data-attribuut).
- **Niveau**: per maat, per kleur (colorway) of per product. En hoe heren/dames te herkennen is (A2.6).
- **Adviesprijs**: of er een oorspronkelijke prijs of UVP zichtbaar is (doorgestreepte prijs, `ListPrice`, "UVP").
- Voorwaarden (AV/ToS) en een eventueel TDM-voorbehoud zijn **niet** gelezen. Zie [Open punten](#open-punten).

## Wat "voldoet" betekent
Toetsing tegen de vier criteria uit A8.2:
1. Verkoopt wegschoenen van Puma, Nike en/of Saucony.
2. Gestructureerde beschikbaarheid op de productpagina (JSON-LD of microdata).
3. robots.txt staat productpagina's toe en er is geen bot-blokkade.
4. Levert in het betreffende land.

Voor A8.1 ("op voorraad = minstens één maat of kleur, ≤ 48 uur") is availability **per maat** het fijnst. Availability **per product** is ook bruikbaar: een winkel zet het product op `InStock` zolang er een maat leverbaar is. Dat moet de parser per aanbieder wel controleren.

---

## Nederland (NL)

| Aanbieder | URL | Merken (weg) | robots.txt productpagina's | Blokkade | Voorbeeldpagina | Beschikbaarheid in server-HTML | Niveau en heren/dames | Adviesprijs zichtbaar | Oordeel |
|---|---|---|---|---|---|---|---|---|---|
| **Zalando NL** | zalando.nl | Nike, Saucony (Puma als merk aanwezig, niet getest) | Toegestaan. Alleen winkelwagen, account, `/api/*` en filtercombinaties geblokkeerd. Geen AI-regels | Nee | [Saucony Guide 19](https://www.zalando.nl/saucony-guide-19-hardloopschoenen-voor-op-de-weg-fuegocyber-s2342a0bf-h11.html) | **Ja, JSON-LD** `ProductGroup` met `hasVariant`: per maat een `Offer` met `availability` (13× InStock, 1× OutOfStock), prijs en **GTIN** | Per maat. Eén pagina per colorway. Heren/dames via `<meta name="gender">` en de categorie; titel zegt "voor op de weg" | Ja, doorgestreepte prijs in de paginadata (€ 159,95 bij € 119,95). Niet in JSON-LD | **Voldoet** |
| **Runnersworld** | runnersworld.nl | Nike, Puma, Saucony (alle drie in het filter; Saucony Guide/Ride/Triumph/Endorphin gezien) | Toegestaan. Alleen SEO-bots (Ahrefs, MJ12 e.d.) geblokkeerd | Nee | [Saucony Guide 19](https://www.runnersworld.nl/nl/4967164/saucony-guide-19-hardloopschoenen/) | **Ja, JSON-LD** `Product` met één `Offer`, `availability: "InStock"` (zonder schema.org-prefix) | Per product in JSON-LD. Daarnaast `data-variants` in de HTML met **voorraad per kleur en maat**, plus EAN. Heren/dames via `data-property-sport="Heren"`. Eén pagina per model per gender, met kleuren | Ja, veld `oldPriceHtml` (leeg als er geen korting is) | **Voldoet** |
| **Intersport NL** | intersport.nl | Nike, Saucony (Puma wel als merk, niet in het hardloopoverzicht gezien) | Toegestaan (Shopify-standaard; alleen checkout, account, sorteer-/filter-URL's) | Nee | [Nike Pegasus 42](https://intersport.nl/products/pegasus-42-hardloopschoenen-inl-nike-ib1881-005) | **Ja, JSON-LD** `Product` met een `Offer` per maat (`availability`, prijs, SKU = EAN) | Per maat. Eén pagina per colorway; **Nike-stijlcode in de URL** (ib1881-005). Heren/dames via Shopify-tags (`Gender--Dames`) | Ja, `compare_at_price` in de productdata (bij dit product leeg) | **Voldoet** |
| **Sport 2000 NL** | sport2000.nl | Nike, Puma, Saucony (alle drie in het hardlopen-filter) | Toegestaan (zelfde robots.txt als Runnersworld) | Nee | [Nike Pegasus 42 heren](https://www.sport2000.nl/nl/5007433/nike-men-pegasus-42-hardloopschoenen/) | **Ja, JSON-LD** `Product` met één `Offer` (`InStock`) | Zelfde platform als Runnersworld (NextChapter): `data-variants` met voorraad per maat. Gender in de naam ("Men"). Extra: `data-property-terrein="Asfalt/weg"` | Ja, `oldPriceHtml` | **Voldoet** (zelfde parser als Runnersworld) |
| **bol.com** | bol.com/nl/nl/ | Nike gezien (lifestyle); hardloopassortiment van de 3 merken niet bevestigd | Toegestaan voor `/p/`. Zoeken (`/s/`) is geblokkeerd. Geen AI-regels | Nee | [Nike Air Pegasus Wave](https://www.bol.com/nl/nl/p/nike-air-pegasus-wave-sneakers-mannen-grijs-wit-maat-42-5/9300000336555418/) (sneaker, geen wegschoen) | **Ja, JSON-LD** `ProductGroup` met per maat een `Offer` (`availability`), GTIN | Per maat. Gender en maat in de productnaam | Niet gezien | **Twijfel**: marktplaats; wegschoenen komen van externe verkopers, niet zeker dat die er structureel zijn. Geen wegschoen gevonden binnen de steekproef |
| **Run2Day** | run2day.nl | Onbekend | Niet te lezen: `robots.txt` gaf **503** | 503 op robots.txt en homepage | – | – | – | – | **Twijfel**: 503 op elk verzoek. Storing of blokkade is niet vast te stellen. Opnieuw proberen op een ander moment |
| **Decathlon NL** | decathlon.nl | – | Toegestaan; ClaudeBot `Crawl-delay: 5` | **Ja**: 403 + Cloudflare "Just a moment..." op de homepage | – | – | – | – | **Valt af**: bot-blokkade |
| **Plutosport NL** | plutosport.nl | – | Toegestaan | **Ja**: 403 + Cloudflare-challenge | – | – | – | – | **Valt af**: bot-blokkade |
| **FuturumShop** | futurumshop.nl | – | Toegestaan | Nee | – | – | – | – | **Valt af**: fietswinkel ("De Shop voor Wielrenners en Mountainbikers"), geen hardloopassortiment van betekenis |

## België (BE)

| Aanbieder | URL | Merken (weg) | robots.txt productpagina's | Blokkade | Voorbeeldpagina | Beschikbaarheid in server-HTML | Niveau en heren/dames | Adviesprijs zichtbaar | Oordeel |
|---|---|---|---|---|---|---|---|---|---|
| **Zalando BE** | zalando.be | Nike, Saucony (Puma niet getest) | Identiek aan zalando.nl | Nee | [Nike Vomero Plus](https://www.zalando.be/nike-performance-vomero-plus-hardloopschoenen-voor-op-de-weg-anthraciteblackbright-crimsonuniversity-redtough-red-n1242a2z2-q16.html) | **Ja, JSON-LD** `ProductGroup`, per maat `availability` (8× InStock, 9× OutOfStock), GTIN | Per maat, per colorway. Merknaam is "Nike Performance" (mapping nodig) | Ja, doorgestreepte prijs in de paginadata | **Voldoet** (zelfde parser als NL en DE) |
| **Runners' lab** | shop.runnerslab.be (site: runnerslab.be) | Nike, Puma, Saucony (alle drie in het merkenoverzicht) | Toegestaan, maar **`Crawl-delay: 20`** en `Disallow: /*.html`. AI-bots hebben dezelfde regels (crawl-delay 30), **geen** `Disallow: /` | Nee | [Nike Structure 26 dames](https://shop.runnerslab.be/nl/nike-structure-26-loopschoenen-dames-runners-lab-hj1101?colour=857719) | **Ja, JSON-LD** `Product` met één `Offer` (`availability: "InStock"`, zonder prefix) | Per product in JSON-LD. Voorraad per maat in `data-stock` in de HTML. Eén pagina per model per gender ("Dames" in naam), kleur via `?colour=` | Niet gezien (`data-is-promo` aanwezig) | **Voldoet**. Belgische hardloopspeciaalzaak. Crawl-delay van 20 s respecteren |
| **bol.com BE** | bol.com/be/nl/ | Zie bol.com NL | Zelfde robots.txt; `/be/fr/p/` is geblokkeerd, `/be/nl/p/` niet | Nee | (zie NL) | Zie NL | Zie NL | Niet gezien | **Twijfel**: marktplaats, zie NL. Zelfde parser als NL |
| **21RUN (EU-shop)** | 21run.com/eu/ | Nike, Saucony (geen Puma) | Zie DE | Nee | (zie DE) | Microdata, zie DE | Zie DE | Ja, UVP | **Twijfel**: levering naar BE niet bevestigd (leverpagina niet server-side te lezen) |
| **Decathlon BE** | decathlon.be | – | Toegestaan | **Ja**: 403 + Cloudflare-challenge | – | – | – | – | **Valt af**: bot-blokkade |
| **Plutosport BE** | plutosport.be | – | Toegestaan | **Ja**: 403 + Cloudflare-challenge | – | – | – | – | **Valt af**: bot-blokkade |
| **Intersport BE** | intersport.be | Niet bekeken | **AI-opt-out**: `Disallow: /` voor GPTBot, Google-Extended en PerplexityBot | – | – | – | – | – | **Valt af**: AI-opt-out. Niet verder opgehaald |
| **JD Sports BE** | jdsports.be | – | `robots.txt` gaf **403** | **Ja** | – | – | – | – | **Valt af**: blokkade (en vooral lifestyle) |
| **Sport 2000 BE** | sport2000.be | – | Alles toegestaan | Nee | – | – | – | – | **Valt af**: geen webshop gevonden (informatieve site); los van Sport 2000 NL |
| **A.S.Adventure** | asadventure.com/nl | Geen van de 3 gevonden | Toegestaan voor `/nl/p/` (wel `/en/p/` en listers geblokkeerd) | Nee | Geen productlink van de 3 merken gevonden | – | – | – | **Valt af** voor nu: outdoorwinkel; hardloopoverzicht niet in de server-HTML, geen Puma/Nike/Saucony-wegschoen gevonden |

## Duitsland (DE)

| Aanbieder | URL | Merken (weg) | robots.txt productpagina's | Blokkade | Voorbeeldpagina | Beschikbaarheid in server-HTML | Niveau en heren/dames | Adviesprijs zichtbaar | Oordeel |
|---|---|---|---|---|---|---|---|---|---|
| **Zalando DE** | zalando.de | Nike, Saucony (Puma niet getest) | Identiek aan zalando.nl | Nee | [Saucony Endorphin Speed 5](https://www.zalando.de/saucony-endorphin-speed-5-laufschuh-strasse-whitemulti-coloured-s2342a0bb-a11.html) | **Ja, JSON-LD** `ProductGroup`, per maat `availability` (12× InStock, 3× OutOfStock), GTIN | Per maat, per colorway. "Laufschuh Straße" in de titel | Ja, doorgestreepte prijs in de paginadata | **Voldoet** (zelfde parser als NL en BE) |
| **SportScheck** | sportscheck.com | Nike, Saucony, Puma (alle drie in het laufschuh-filter) | Toegestaan. Alleen `demandware.store`, zoeken en prijsfilters geblokkeerd | Nee | [Nike Vomero 18 heren](https://www.sportscheck.com/nike/nike-vomero-18-laufschuhe-herren-in-black-summit-white-coconut-milk/643175815cac7e.html) | **Ja, JSON-LD** `Product` met één `Offer` (`availability: http://schema.org/InStock`, let op: `http`) | Per product: kleuren en maten zitten samen in één `Product`. Gender in URL en naam ("herren") | **Ja, in JSON-LD**: `priceSpecification` met `priceType: ListPrice` (€ 159,99 bij € 125,99) en "UVP" in de HTML | **Voldoet**. Enige met de adviesprijs gestructureerd |
| **Intersport DE** | intersport.de | Nike, Saucony, Puma (alle drie in het laufschuhoverzicht) | Toegestaan. Alleen `/search` geblokkeerd | Nee | [Nike Vomero 18 dames](https://www.intersport.de/p/nike-damen-laufschuhe-w-vomero-18-p2333413) | **Ja, JSON-LD** `Product` met één `Offer` (`availability`), `mpn` = Nike-stijlcode (HM6804), GTIN | Per product (één artikel). Gender in de naam ("Damen", "W") | Ja, "UVP" (Unverbindlicher Verkaufspreis) in de HTML | **Voldoet**. Andere techniek dan Intersport NL: aparte parser |
| **engelhorn** | engelhorn.de | Nike, Saucony (Puma niet gezien in het dames-laufschuhoverzicht) | Toegestaan. Alleen account/winkelwagen | Nee (reCAPTCHA alleen voor formulieren) | [Saucony Endorphin Speed 5 dames](https://www.engelhorn.de/de-de/saucony-damen-laufschuhe-endorphin-speed-5-mehrfarbig-V1112103X.html) | **Ja, JSON-LD** `Product` met `AggregateOffer` en per maat een `Offer` (1× InStock, 7× OutOfStock) | Per maat, per kleur (`dwvar_..._color`). Gender in de naam ("Damen") | Ja, doorgestreepte prijs (`pricing__strike-through`) | **Voldoet** |
| **21RUN** | 21run.com/de/ (ook /eu/, /fr/, /dk/, /se/) | Nike, Saucony. **Geen Puma** | Toegestaan voor nette product-URL's. Wel `Disallow: /*?*=*` (alle query-URL's) | Nee | [Saucony Guide 19 dames](https://21run.com/saucony-guide-19-damen-s11058-100) | **Ja, microdata** `Product` > `Offer` met `itemprop="availability"` (InStock) | Per product. Eén pagina per colorway en gender (SKU S11058-100, "Damen") | Ja, "UVP" en `oldPrice` (€ 159,95 bij € 98,95) | **Twijfel**: voldoet technisch, maar geen Puma. Goede reserve, en mogelijk ook voor NL/BE |
| **Decathlon DE** | decathlon.de | – | Toegestaan | **Ja**: 403 + Cloudflare-challenge | – | – | – | – | **Valt af**: bot-blokkade |
| **Keller Sports** | keller-sports.de | – | Toegestaan | **Ja**: botpagina "Making sure you're not a bot!" | – | – | – | – | **Valt af**: bot-blokkade |
| **Bike24** | bike24.de | – | Toegestaan | **Ja**: Akamai-challenge (`bm-verify`) | – | – | – | – | **Valt af**: bot-blokkade |

---

## Controle na keuze (D16–D18)

_Issue #22, uitgevoerd op 1 december 2026 tussen 16:41 en 16:46. Zelfde werkwijze als hierboven: alleen `curl`, dezelfde vaste user agent, geen cookies, geen headless browser. Per aanbieder alleen robots.txt, de homepage (om de juridische links te vinden) en de benodigde voorwaarden-, verzend- en productpagina's. Verzoeken aan dezelfde host lagen minstens 10 seconden uit elkaar; bij Runners' lab minstens 20 seconden (`Crawl-delay: 20`)._

**Dit is geen juridisch advies.** Het is een inschatting op basis van letterlijke citaten.

### Toetsingskader voor de voorwaarden
- **Wettelijke basis.** Tekst- en datamining (TDM) is toegestaan voor rechtmatig toegankelijke content, tenzij de rechthebbende dat "uitdrukkelijk" en "op passende wijze" heeft voorbehouden, bij online content bijvoorbeeld met machineleesbare middelen. Dat is art. 4 van de DSM-richtlijn (EU) 2019/790, omgezet in **art. 15o Auteurswet** (NL), **§ 44b UrhG** (DE) en **boek XI van het Wetboek van economisch recht** (BE). Dezelfde uitzondering geldt voor het databankenrecht.
- **Wat wij ophalen** zijn vooral feiten: beschikbaarheid, prijs, EAN/GTIN, maat. Geen teksten, foto's of reviews van de winkel. Feiten zijn op zich niet auteursrechtelijk beschermd; het databankenrecht kan wel gelden bij een substantieel deel van een databank. Ons volume is klein (enkele honderden productpagina's per dag over alle aanbieders).
- **Oordelen:**
  - **Geen voorbehoud**: robots.txt staat ons toe en de voorwaarden zeggen niets over gebruik van de inhoud. Of ze stellen alleen vast dat de inhoud beschermd is, zonder een verbod.
  - **Onduidelijk**: een algemeen verbod op kopiëren, downloaden of gebruik zonder toestemming, zonder TDM, scraping, bots of geautomatiseerde toegang te noemen. Of zo'n algemene clausule een "uitdrukkelijk" TDM-voorbehoud is, staat niet vast. Een clausule die geautomatiseerde toegang wél uitdrukkelijk noemt, telt naar ons beeld wel als voorbehoud, ook in gewone taal.
  - **Voorbehoud (valt af)**: de voorwaarden of robots.txt sluiten TDM, scraping of geautomatiseerde toegang uitdrukkelijk uit.
  - **Niet te lezen**: de pagina gaf een blokkade.

### 1. Voorwaarden per aanbieder
| Land | Aanbieder | Gelezen pagina's | Relevante passage (letterlijk) | Oordeel |
|---|---|---|---|---|
| NL | **Zalando NL** | Geen: `robots.txt` gaf **403** (Akamai, header `x-edge-error: halt`, pagina "Site is momenteel niet bereikbaar") | – | **Niet te lezen (blokkade)** |
| BE | **Zalando BE** | Geen: `robots.txt` gaf **403** (zelfde Akamai-pagina) | – | **Niet te lezen (blokkade)** |
| DE | **Zalando DE** | Geen: `robots.txt` gaf een time-out (30 s) en daarna **403** (`x-edge-error: halt`) | – | **Niet te lezen (blokkade)** |
| NL | **Runnersworld** | [Algemene voorwaarden](https://www.runnersworld.nl/nl/pages/algemene-voorwaarden/), [Disclaimer](https://www.runnersworld.nl/nl/pages/disclaimer/) | AV, art. 3 Gebruikersrechten: "Runnersworld.nl verleent een licentie op het gebruik van de website resp. de dienstverlening daarvan. Deze licentie heeft een beperkt, persoonlijk, herroepelijk, niet-exclusief, niet-overdraagbaar karakter en geeft geen recht op verlening van sublicenties. De licentie omvat het recht om de beschikbaar gestelde bestanden via Runnersworld.nl te bekijken en/of te beluisteren zoals deze in het format zoals op de website van Runnersworld.nl of de Runnersworld domeinen ter beschikking worden gesteld. Andere rechten worden niet verleend, in het bijzonder niet het recht om bestanden, gegevens en/of materialen te downloaden." Disclaimer, "Informatie gebruiken": "Runnersworld behoudt zich alle intellectuele eigendomsrechten en andere rechten voor met betrekking tot alle op of via deze website aangeboden informatie (waaronder alle teksten, grafisch materiaal en logo's). Het is niet toegestaan informatie op deze website over te kopiëren, te downloaden of op enigerlei wijze openbaar te maken, te verspreiden of te verveelvoudigen zonder voorafgaande schriftelijke toestemming van Runnersworld of de rechtmatige toestemming van de rechthebbende. U mag informatie op deze website wel afdrukken en/of downloaden voor eigen persoonlijk gebruik." | **Onduidelijk.** Algemeen verbod op downloaden en kopiëren van "gegevens" en "informatie", zonder TDM, bots of scraping te noemen. robots.txt blokkeert alleen SEO-bots |
| NL | **Intersport NL** | Geen: `robots.txt` en [`/policies/terms-of-service`](https://intersport.nl/policies/terms-of-service) gaven **403** met "Verifying your connection... Enable JavaScript and cookies to continue" | – | **Niet te lezen (blokkade)** |
| NL (en BE) | **Sport 2000 NL** | [Algemene voorwaarden](https://www.sport2000.nl/nl/pages/algemene-voorwaarden/) (verwijst voor de koop naar de Thuiswinkel-voorwaarden) | "Zonder toestemming van SPORT 2000 mag niets van deze site door derden worden gebruikt. Alle rechten worden voorbehouden aan: Benesita Trading B.V." | **Onduidelijk.** Algemeen "alle rechten voorbehouden", geen TDM, bots of scraping genoemd. Er is geen aparte disclaimer- of gebruiksvoorwaardenpagina gevonden. robots.txt is gelijk aan die van Runnersworld |
| BE | **Runners' lab** | [Algemene voorwaarden](https://shop.runnerslab.be/nl/content/terms), [Disclaimer](https://shop.runnerslab.be/nl/content/disclaimer). (`/terms.html` en `/policy.html` staan op `Disallow` en zijn niet opgehaald) | AV, "Intellectuele eigendom": "Onze website, logo's, teksten, foto's, namen en in het algemeen al onze communicatie zijn beschermd door intellectuele eigendomsrechten die hetzij bij ons, hetzij bij onze toeleveranciers of andere rechthebbenden liggen. Het is verboden gebruik te maken van en/of wijzigingen aan te brengen in de intellectuele eigendomsrechten zoals beschreven in dit artikel. Zo mag je bijvoorbeeld tekeningen, foto's namen, teksten, logo's kleurencombinatie, etc … niet kopiëren of reproduceren zonder onze voorafgaande en uitdrukkelijke schriftelijke toestemming." Disclaimer, art. 3: "De inhoud van de website, met inbegrip van de merken, logo's, tekens, foto's, tekeningen, data, product- of bedrijfsnamen, teksten, beelden e.d., zijn beschermd door intellectuele rechten en behoren toe aan Runners' lab Webshop of rechthoudende derden. Ze mogen dan ook niet gekopieerd worden zonder voorafgaande schriftelijke toestemming van Runners' lab Webshop" | **Onduidelijk.** Algemeen kopieerverbod dat ook "data" noemt, maar geen TDM, bots of scraping. robots.txt geeft AI-bots dezelfde regels als andere bots (geen `Disallow: /`) en vraagt een crawl-delay |
| DE | **SportScheck** | [AGB](https://www.sportscheck.com/agb.html), [Impressum](https://www.sportscheck.com/impressum.html) | Niets gevonden. De AGB gaan alleen over koop, levering en herroeping; het Impressum bevat alleen bedrijfsgegevens | **Geen voorbehoud** |
| DE | **Intersport DE** | [AGB](https://www.intersport.de/b/agb), [Impressum](https://www.intersport.de/b/impressum) | Niets gevonden. De AGB gaan over koop en levering; het Impressum over verantwoordelijkheid en geschillenbeslechting | **Geen voorbehoud** |
| DE | **engelhorn** | [AGB](https://www.engelhorn.de/de-de/AGB.html), [Impressum](https://www.engelhorn.de/de-de/Impressum.html) | Impressum, "Copyright": "Das Layout der Homepage, die verwendeten Grafiken und Bilder, die Sammlung sowie die einzelnen Beiträge sind urheberrechtlich geschützt." AGB: niets gevonden | **Geen voorbehoud.** Een vaststelling van bescherming, geen verbod of voorbehoud van gebruik. Wij nemen geen layout, grafieken, beelden of beiträge over |

Gezocht is op (in de zichtbare tekst): mining, TDM, 15o, 44b, scraping, crawl, robot, bot, spider, geautomatiseerd/automatisiert, downloaden, kopiëren, verveelvoudigen/Vervielfältigung, Urheber, vorbehalten, intellectuele eigendom, databank.

### 2. Levering naar België
| Winkel | Bron | Uitkomst |
|---|---|---|
| **Runnersworld** | [Bezorgen & ophalen](https://www.runnersworld.nl/nl/pages/bezorgen-en-ophalen/), [Bestellen](https://www.runnersworld.nl/nl/pages/bestellen/), [Veelgestelde vragen](https://www.runnersworld.nl/nl/veelgestelde-vragen/), AV | **Niet bevestigd.** België en "buitenland" komen op geen van deze pagina's voor. Wel: "Bestellingen worden geleverd vanuit onze winkels" en "Het is niet mogelijk om je bestelling op te halen bij een extern afhaalpunt." |
| **Sport 2000 NL** | [Bezorgen & afhalen](https://www.sport2000.nl/nl/pages/bezorgen-en-afhalen/) | **Bevestigd.** "Levering in buitenland SPORT2000.nl levert ook in het buitenland. Verzendkosten verschillen per Europees land. In onderstaand schema is weergegeven aan welke landen SPORT2000.nl levert en wat de verzendkosten per land zijn. Verzendkosten per land België € 8,00 […] Duitsland € 8,00" |
| **Intersport NL** | Niet te lezen (403) | Niet onderzocht |

**Gevolg voor BE:** volgens D16 wordt **Sport 2000 NL** de derde aanbieder voor BE. Er komt geen extra parser bij (zelfde NextChapter-platform als Runnersworld). Let op: de prijs op sport2000.nl is een Nederlandse prijs en de verzendkosten naar BE zijn € 8,00. Beschikbaarheid weegt zwaarder dan prijs, dus voor de MVP is dat geen probleem. Wel moet de UI bij een BE-bezoeker niet suggereren dat dit een Belgische winkel is.

### 3. Run2Day
| Verzoek | Tijd | Uitkomst |
|---|---|---|
| `https://www.run2day.nl/robots.txt` | 16:41 | **503**, pagina "Error 503: Service Unavailable" (82 KB, `<base href=".../errors/custom/">`, New Relic-script) |
| `https://www.run2day.nl/` | 16:42 | **503**, dezelfde pagina |

De foutpagina is een vaste foutsjabloon van de winkelsoftware (pad `errors/custom`). Run2Day gaf ook 's ochtends op elk verzoek 503. Twee keer op één dag, met uren ertussen, een 503 op robots.txt en de homepage: dat kan een filter op user agent of verkeer zijn, of een langdurige storing. Vaststellen kunnen we het niet. **Oordeel: valt af.** Niet verder geprobeerd. Run2Day stond ook niet in de keuze van de PO (D16).

### 4. Puma
| Aanbieder | Wat gedaan | Uitkomst |
|---|---|---|
| **Zalando (NL, DE)** | Niets: Zalando gaf op alle drie de domeinen al op robots.txt een 403 | **Niet te controleren (blokkade)** |
| **engelhorn** | [Laufschuhe Herren](https://www.engelhorn.de/de-de/herren/sport/sportschuhe/laufschuhe/) (geen enkel Puma-product in de server-HTML; wel Nike, Asics e.d.), [Puma Herren](https://www.engelhorn.de/de-de/herren/marken/p/puma/) (24 producten: voetbal, teamwear) en [Puma Herren Sportschuhe](https://www.engelhorn.de/de-de/herren/marken/p/puma/sport/sportschuhe/) (alleen 4 voetbalschoenen) | **Geen Puma-wegschoenen.** Samen met de ochtendsteekproef (geen Puma in het dames-laufschuhoverzicht): engelhorn verkoopt nu geen Puma-hardloopschoenen. Er was dus geen productpagina om op beschikbaarheid te controleren |

In DE blijft Puma gedekt via SportScheck en Intersport DE (Puma in hun laufschuhfilter). Engelhorn blijft bruikbaar voor Nike en Saucony. De alternatieve vierde, 21RUN, heeft ook geen Puma. Een wissel levert dus niets op.

### 5. Zalando en Intersport NL: blokkade sinds de middag
- **'s Ochtends** (eerste steekproef) waren zalando.nl, zalando.be, zalando.de en intersport.nl gewoon bereikbaar met dezelfde user agent, inclusief productpagina's met JSON-LD.
- **'s Middags** gaven ze een blokkade: Zalando een 403 van Akamai (`x-edge-error: halt`) al op `robots.txt`, Intersport NL een JavaScript-/cookiechallenge (403) op `robots.txt` en de voorwaarden.
- De oorzaak is niet vast te stellen. Mogelijk telt het eerdere onderzoeksverkeer vanaf hetzelfde IP mee (vandaag is vanaf dit IP ook ander onderzoek voor dit project gedaan), of beide sites hebben hun botfilter aangescherpt.
- **Volgens de regels is dit een blokkade.** Niet omzeild en niet herhaald (per domein 1–2 verzoeken).
- **Gevolg als het blijft:** Zalando valt af in alle drie de landen, en daarmee de enige parser die per maat en met GTIN werkt in elk land. Intersport NL valt af in NL. Ook voor Zalando en Intersport NL zijn de voorwaarden dan nog niet gelezen.

### Bijgewerkt advies
| Land | Aanbieders (na controle) | Status |
|---|---|---|
| **NL** | Runnersworld, Sport 2000 NL | Bereikbaar; voorwaarden **onduidelijk** (algemene kopieerclausule) |
| | Zalando NL, Intersport NL | **Blokkade** op 1 december 's middags; opnieuw te testen (zie besluit hieronder) |
| **BE** | Runners' lab, **Sport 2000 NL** (levert naar BE, € 8,00) | Bereikbaar; voorwaarden **onduidelijk** |
| | Zalando BE | **Blokkade**; opnieuw te testen |
| **DE** | SportScheck, Intersport DE, engelhorn (geen Puma) | Bereikbaar; **geen voorbehoud** |
| | Zalando DE | **Blokkade**; opnieuw te testen |

**Voor de PO om te beslissen:**
1. **Algemene kopieerclausules** (Runnersworld, Sport 2000 NL, Runners' lab). Ze noemen geen TDM, bots of scraping, en robots.txt laat ons toe. Wij nemen alleen feiten over (beschikbaarheid, prijs, EAN), geen teksten of beelden, op kleine schaal. **Voorstel:** behandelen als "geen uitdrukkelijk voorbehoud" en doorgaan, met deze beperking vastgelegd in de parser (alleen feitenvelden, geen teksten of foto's opslaan behalve de ruwe pagina voor de normalisatiestap). Alternatief: de PO vraagt de drie winkels per e-mail om toestemming. Dan wacht NL en BE daarop.
2. **Zalando en Intersport NL** (blokkade). **Voorstel:** één hertest na minstens een dag rust, alleen `robots.txt`, met dezelfde user agent, en bij voorkeur vanaf de omgeving waar de scraper gaat draaien (GitHub Actions). Is het dan nog 403: beide vallen af. Dan houdt NL er 2 over (Runnersworld en Sport 2000 NL, één platform) plus de merkwebsite. Kandidaten om aan te vullen: bol.com (marktplaats, D17) en 21RUN (EU-shop, levering naar NL nog te bevestigen). Bij een geslaagde hertest: eerst de voorwaarden van Zalando en Intersport NL lezen (deze controle) voordat er een parser komt.
3. **Runnersworld in BE**: niet bevestigd, dus volgens D16 niet voor BE. Geen actie nodig, tenzij de PO Runnersworld zelf wil vragen.

## Advies: 3–4 per land

> _Dit is het advies van vóór de keuze van de PO. Zie [Bijgewerkt advies](#bijgewerkt-advies) voor de stand na de controle van issue #22._

### NL: Zalando NL, Runnersworld, Intersport NL (+ Sport 2000 NL als vierde)
| # | Aanbieder | Merken | Beschikbaarheid lezen | Waarom |
|---|---|---|---|---|
| 1 | Zalando NL | Nike, Saucony, (Puma) | JSON-LD `ProductGroup` → `hasVariant[].offers.availability` per maat; GTIN per maat | Grootste platform, per maat, en dezelfde parser voor alle drie de landen. |
| 2 | Runnersworld | Nike, Puma, Saucony | JSON-LD `Product.offers.availability`; voorraad per maat in `data-variants` | Hardloopspeciaalzaak met alle drie de merken en een expliciete heren/dames-markering. |
| 3 | Intersport NL | Nike, Saucony, (Puma) | JSON-LD `Product.offers[]` per maat (Shopify) | Per maat, met de stijlcode van de fabrikant in de URL: dat maakt matchen met de merkpagina makkelijk. |
| 4 | Sport 2000 NL (optioneel) | Nike, Puma, Saucony | Zelfde als Runnersworld | Kost geen extra parser (zelfde platform) en heeft een veld "terrein: Asfalt/weg". |

### BE: Zalando BE, Runners' lab, + keuze PO
| # | Aanbieder | Merken | Beschikbaarheid lezen | Waarom |
|---|---|---|---|---|
| 1 | Zalando BE | Nike, Saucony, (Puma) | Zelfde parser als NL | Voldoet volledig; geen extra werk. |
| 2 | Runners' lab | Nike, Puma, Saucony | JSON-LD `Product.offers.availability`; `data-stock` per maat | Belgische hardloopspeciaalzaak met alle drie de merken; wel crawl-delay 20 s. |
| 3 | bol.com BE **of** 21RUN (EU) | Zie twijfelgevallen | Zelfde parser als bol NL / 21RUN DE | Beide technisch in orde, maar met een voorbehoud. Keuze aan de PO. |

### DE: Zalando DE, SportScheck, Intersport DE, engelhorn
| # | Aanbieder | Merken | Beschikbaarheid lezen | Waarom |
|---|---|---|---|---|
| 1 | Zalando DE | Nike, Saucony, (Puma) | Zelfde parser als NL | Voldoet volledig; per maat. |
| 2 | SportScheck | Nike, Puma, Saucony | JSON-LD `Product.offers.availability` (normaliseer `http://`) | Grote Duitse sportketen; de adviesprijs staat als `ListPrice` in JSON-LD. |
| 3 | Intersport DE | Nike, Puma, Saucony | JSON-LD `Product.offers.availability`; `mpn` = stijlcode | Alle drie de merken; stijlcode en GTIN helpen bij het matchen. |
| 4 | engelhorn | Nike, Saucony | JSON-LD `AggregateOffer.offers[]` per maat | Per maat en kleur; reserve: 21RUN (geen Puma). |

### Afweging
- **Beschikbaarheid boven prijs.** Alle adviezen hebben `availability` in JSON-LD of microdata in de server-HTML. Een adviesprijs is bij de meeste zichtbaar, maar alleen SportScheck heeft hem gestructureerd. Volgens de brief is de fabrikant leidend voor de adviesprijs; de aanbiederprijs is hooguit een controle.
- **Parsers beperken.** Advies NL + BE + DE vraagt 7 parsers: Zalando (3 landen), NextChapter (Runnersworld + Sport 2000), Shopify (Intersport NL), Runners' lab, SportScheck (Salesforce Commerce Cloud), Intersport DE, engelhorn (ook Salesforce Commerce Cloud; mogelijk delen SportScheck en engelhorn code, niet gecontroleerd).
- **Speciaalzaak + platform.** Per land minstens één hardloopspeciaalzaak (Runnersworld, Runners' lab; in DE geen bereikbare speciaalzaak met Puma) en één groot platform (Zalando).
- **Gender (A2.6).** Alle adviezen maken heren/dames herkenbaar: via aparte pagina's, de naam, een tag of een meta-veld. De parser moet dit per aanbieder vastleggen.
- **Matchen met onze versie.** Zalando, Intersport NL/DE, bol en Runnersworld geven GTIN/EAN of de stijlcode van de fabrikant. Dat is betrouwbaarder dan matchen op naam. Runners' lab, SportScheck, engelhorn en 21RUN geven alleen naam en eigen SKU.

## Eén parser, meer landen
| Aanbieder / platform | Landen | Opmerking |
|---|---|---|
| Zalando | NL, BE, DE (en meer) | Zelfde JSON-LD en robots.txt. Slug verschilt per land en taal; de artikelcode (bijv. `s2342a0bf-h11`) is gelijk |
| bol.com | NL, BE (nl) | `/be/fr/p/` is geblokkeerd; alleen `/be/nl/p/` gebruiken |
| 21RUN | DE, EU-shop (en FR, DK, SE) | Levering naar NL/BE niet bevestigd |
| NextChapter (Runnersworld, Sport 2000 NL) | NL | Twee winkels, één parser |
| Intersport | NL ≠ DE | Verschillende bedrijven en platforms (Shopify vs. eigen). Intersport BE valt af (AI-opt-out) |
| Decathlon, Plutosport | NL, BE, DE / NL, BE | Overal geblokkeerd |

## Twijfelgevallen voor de PO

> _Beantwoord door D16–D18. Stand na issue #22: (1) BE krijgt Sport 2000 NL als derde; (2) Run2Day valt af; (3) ja, zie D17; (4) engelhorn blijft, geen Puma; (5) engelhorn heeft geen Puma-wegschoenen, Zalando niet te controleren. Zie [Controle na keuze](#controle-na-keuze-d16d18)._
1. **BE heeft maar twee aanbieders zonder voorbehoud.** Opties voor de derde (en vierde):
   - a) **bol.com BE**: technisch goed (per maat, GTIN), maar een marktplaats. Wegschoenen van de 3 merken komen van externe verkopers; niet zeker dat ze er structureel zijn.
   - b) **21RUN EU-shop**: technisch goed, maar levering naar BE is niet bevestigd en Puma ontbreekt.
   - c) **Een NL-winkel die naar BE levert** (Runnersworld, Intersport NL). Niet onderzocht; telt een winkel mee als hij levert maar geen eigen BE-site heeft?
   - d) Accepteren dat BE er 2 heeft (plus de merkwebsite).
2. **Run2Day (NL)** gaf op elk verzoek een 503. Dat kan een storing zijn of een blokkade. Opnieuw proberen? Zo ja, op een ander moment en met dezelfde user agent.
3. **Marktplaatsen** (Zalando, bol.com). Bij Zalando kan een aanbieding van een partner komen. Telt "te koop via een partner op het platform" als "zeker te koop"? Voorstel: ja, zolang de pagina `InStock` geeft.
4. **21RUN in DE** voldoet technisch, maar heeft geen Puma. Als vierde in DE kan de PO kiezen tussen engelhorn (geen Puma gezien in het damesoverzicht) en 21RUN.
5. **Puma** is bij Zalando en engelhorn niet met een productpagina gecontroleerd. Bij Runnersworld, Sport 2000 NL, Runners' lab, SportScheck en Intersport DE staat Puma in het merk- of hardloopfilter. Puma's wegschoenen (Deviate, Velocity, Magnify) zijn bij veel winkels kleiner in aantal.

## Open punten
- **Voorwaarden** (issue #22): gelezen voor de gekozen aanbieders, behalve Zalando en Intersport NL (blokkade). Zie [Controle na keuze](#controle-na-keuze-d16d18).
- **Blokkades kunnen per dagdeel verschillen.** Zalando en Intersport NL waren 's ochtends bereikbaar en 's middags niet. De scraper moet een 403 of challenge per aanbieder duidelijk loggen en die aanbieder dan overslaan, zonder opnieuw te proberen in dezelfde run.
- **Per-product availability** (Runnersworld, Sport 2000 NL, Runners' lab, SportScheck, Intersport DE, 21RUN) is grover dan per maat. Voor A8.1 volstaat het als de winkel `InStock` zet zolang er minstens één maat is. Te controleren met een uitverkocht product (fixture) zodra de parser er is.
- **Notatie van `availability` verschilt**: `https://schema.org/InStock`, `http://schema.org/InStock` en `InStock`. De normalisatiestap moet alle drie aankunnen.
- **Steekproef van 1 dag, 1 IP.** Blokkades kunnen per dag, IP of volume verschillen. Een dagelijkse scraper vanuit een cloud-IP (GitHub Actions) kan anders behandeld worden dan een thuis-IP. Eerste run goed loggen per aanbieder (zie werkafspraak "faal duidelijk").
- **Volume.** Bij ~50 schoenen × 2 genders × 3–4 aanbieders × 3 landen gaat het om enkele honderden productpagina's per dag. Met pauzes per host is dat te doen, ook met de crawl-delay van Runners' lab (20 s).
- **Productpagina's vinden.** Bij Runnersworld zijn de overzichtspagina's deels client-side; productlinks stonden wel op de homepage. Voor de scraper is een handmatige koppeling (aanbieder-URL per versie, per gender) het eenvoudigst en het netst voor robots.txt. Zie het datamodel (`availability_observation.url`).

## Naleving van de regels
- Geen headless browser, geen cookies, geen andere user agents. Geblokkeerde sites zijn niet opnieuw of anders benaderd.
- Geen sitemaps doorlopen, niets geïnstalleerd, geen affiliateprogramma's bekeken.
- **Afwijkingen (klein):**
  - Bij **Runners' lab** zat tussen het ophalen van `robots.txt` van `shop.runnerslab.be` en de eerste productpagina ~3 seconden, terwijl de robots.txt `Crawl-delay: 20` vraagt. Latere verzoeken aan die host hielden 20 seconden of meer aan.
  - **Controle na keuze (issue #22):** de robots.txt-verzoeken aan de verschillende hosts gingen kort na elkaar (verschillende hosts, per host één verzoek). Bij Zalando DE ging naast de GET (time-out) één `HEAD`-verzoek op robots.txt om de statuscode te zien; bij zalando.nl twee GET-verzoeken op robots.txt, waarvan de eerste lokaal niet werd opgeslagen. Bij engelhorn waren drie overzichtspagina's nodig om vast te stellen dat er geen Puma-wegschoen is (in plaats van één productpagina).
  - Een paar aanbieders kregen één verzoek meer dan het plafond (robots.txt + homepage + 1 overzicht + 1–2 producten): bij **Zalando DE** een geraden product-URL die een 404 gaf; bij **21RUN** de EU-homepage en de leverpagina om levering naar NL/BE te controleren; bij **Runners' lab** de merkenpagina om Saucony en Puma te bevestigen.
