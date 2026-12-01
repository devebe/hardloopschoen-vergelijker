# Aanbiedersonderzoek: webwinkels per land (december 2026)

_Uitgevoerd door backend op 1 december 2026, voor issue #16 (besluit A8.2). Basis: databeleid "Beschikbaarheid boven prijs" in de brief, en de besluiten A1, A2.6, A5.4, A7.1 en A8.1–A8.3 (`docs/sessions/2026-12-01-besluiten.md`)._

**Dit document is een kandidatenlijst.** De PO kiest 3–4 aanbieders per land. De merkwebsite is altijd aanbieder #1 en staat hier niet in. Er is niets gebouwd.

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

## Advies: 3–4 per land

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
- **Voorwaarden niet gelezen.** Voor het reviewersonderzoek (`2026-12-reviewers-geschreven.md`) zijn ook de voorwaarden en het impressum gelezen op een TDM-voorbehoud (bijv. § 44b UrhG in DE). Dat is hier niet gedaan. Voorstel: dat doen voor de 3–4 gekozen aanbieders per land, voordat de parser wordt gebouwd.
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
  - Een paar aanbieders kregen één verzoek meer dan het plafond (robots.txt + homepage + 1 overzicht + 1–2 producten): bij **Zalando DE** een geraden product-URL die een 404 gaf; bij **21RUN** de EU-homepage en de leverpagina om levering naar NL/BE te controleren; bij **Runners' lab** de merkenpagina om Saucony en Puma te bevestigen.
