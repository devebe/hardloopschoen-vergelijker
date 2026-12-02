# Perspakketten en fotovoorwaarden: Puma, Nike en Saucony (december 2026)

_Uitgevoerd door backend op 1 december 2026, voor issue #32 (route C uit ADR-0008, `docs/decisions/0008-productfotos.md`)._

**Dit is onderzoek, geen juridisch advies.** De inschattingen hieronder zijn die van een ontwikkelaar. Er is niets gebouwd en er zijn geen foto's gedownload. ADR-0008 blijft staan: we starten met route A (linken naar de foto op de merkwebsite).

## Samenvatting
| Merk | Persportaal | Toegang | Productfoto's | Voorwaarden in één zin | Advies |
|---|---|---|---|---|---|
| Puma | [PUMA Media Hub](https://mediahub.puma.com/) | Openbaar, geen account | Per launch-artikel een zip met 2–7 beelden. Mix van campagnebeelden en soms een productshot. Geen vaste set per versie of per gender | "Cleared for editorial and news use" | **Alleen met toestemming** |
| Nike | [NIKE, Inc. Newsroom](https://about.nike.com/en/newsroom) | Openbaar, geen account | Per persbericht 2 beelden per schoen plus "Download all assets". Geen set per gender gezien. Galerijen kunnen verlopen | Geen voorwaarden op de newsroom. Algemene Nike-voorwaarden: alleen "personal, non-commercial use" | **Alleen met toestemming** |
| Saucony | Geen persportaal gevonden | n.v.t. | Niets gevonden | saucony.com en Wolverine: geen gebruik voor publieke of commerciële doeleinden zonder schriftelijke toestemming | **Niet bruikbaar** zonder toestemming |

Kern:
- **Geen enkel merk geeft vooraf toestemming voor ons gebruik.** Puma beperkt zich tot "editorial and news use". Nike en Saucony noemen geen persvoorwaarden en vallen terug op hun algemene voorwaarden.
- **Geen enkel portaal levert wat wij nodig hebben**: één schone foto per versie per gender. Persbeelden bestaan alleen rond een launch en zijn vaak campagnebeelden.
- Route C betekent dus: **schriftelijk toestemming vragen per merk**. Een perspakket alleen is niet genoeg.

## Werkwijze
- Eenmalige steekproef op **1 december 2026**, met `curl` en één vaste, generieke user agent zonder persoonsgegevens: `Mozilla/5.0 (compatible; shoe-availability-research/0.1)` (dezelfde als in `docs/sources/2026-12-aanbieders.md`).
- Geen headless browser, geen cookies, geen accounts, geen foto's gedownload. Minstens 3 seconden pauze tussen verzoeken.
- `robots.txt` per host gelezen. Per merk: de portaalpagina's, de voorwaarden, de contactpagina en één voorbeeld van een recente wegschoen.
- Wat er op een foto staat (vrijstaand of campagne) is afgeleid uit bestandsnamen, titels en alt-teksten. De foto's zelf zijn niet bekeken.
- Citaten zijn letterlijk overgenomen uit de server-HTML.

---

## Puma

| Onderdeel | Bevinding |
|---|---|
| Portaal | [PUMA Media Hub](https://mediahub.puma.com/), met een [Running-sectie](https://mediahub.puma.com/sport-hub/running). De [corporate newsroom](https://about.puma.com/en/en/newsroom/corporate-news) verwijst ernaar: "Visit the PUMA Media Hub for product related news and assets." ([Images and Footage](https://about.puma.com/en/en/newsroom/corporate-news/images-and-footage)) |
| Toegang | Openbaar. Geen account nodig. Downloads zijn zip-bestanden op een publieke opslagbucket. Er is een "Subscribe"-functie (niet gebruikt) |
| robots.txt | `mediahub.puma.com`: `User-agent: *` / `Allow: /`. `about.puma.com`: alleen technische paden uitgesloten |
| Voorbeeld 1 | [Deviate NITRO 3 en Elite 3](https://mediahub.puma.com/articles/puma-drops-two-new-deviate-shoes-destined-to-deliver-your-personal-best) (3 juni 2024). Bestanden: `deviate-nitro-3-fireglow.jpg`, `deviate-nitro-3-fireglow-2.jpg`, `deviate-nitro-elite-3-fireglow-1.png`, `deviate-nitro-elite-3-fireglow-5.jpg` en twee naamloze png's. Eén kleurstelling (Fireglow). Geen aparte heren/dames. Een artikel over Deviate NITRO 4 vond ik niet (zoeken op "deviate" gaf alleen dit artikel en een ouder over Elite 2) |
| Voorbeeld 2 | [FAST-RB NITRO Elite 2](https://mediahub.puma.com/articles/puma-unveils-fast-rb-nitrotm-elite-2-marking-a-new-frontier-in-speed) (23 oktober 2026). Drie beelden: twee campagnebeelden (`26aw_run_fast-rb2_01_rgb.jpg`, `_02_rgb.jpg`) en één bestand met een artikelnummer (`314984_04.jpg`), waarschijnlijk een productshot |
| Wat is er per schoen | Alleen rond een launch. Meestal campagnebeelden, soms één productshot in één kleur. Geen vaste set per versie of per gender |

**Voorwaarden (letterlijk)**
- Media Hub, homepage ([bron](https://mediahub.puma.com/)): "Discover a collection of stories, photos, videos, and audio content—available for free and cleared for editorial and news use across media channels."
- Media Hub, [Legal](https://mediahub.puma.com/legal), sectie 2: "User agrees that it will not change, modify and or exploit the marks, nor participate in any activity which modifies and or exploits such marks. All rights to these marks are reserved. Any use of the marks without expressed written authorization is strictly prohibited."
- Verder bevat die Legal-pagina **geen** regels over persfoto's: geen bronvermelding, geen vervaldatum, geen verbod op bijsnijden. Ook niets over commercieel of niet-commercieel.
- Fotocredits staan alleen bij corporate foto's (bijv. "Photo Credits: Christoph Maderer"), niet bij de productbeelden.

**Inschatting.** "Editorial and news use" past bij een artikel over een launch. Een vaste productfoto op een vergelijkingspagina is eerder catalogusgebruik. Dat valt er naar mijn inschatting niet duidelijk onder, ook al zijn we niet-commercieel. De Legal-tekst verbiedt gebruik van de merken zonder schriftelijke toestemming; een productfoto toont het logo. Het aanbod dekt bovendien niet elke versie en geen dames-/herenvariant.

**Contact (openbaar gepubliceerd, zakelijk)**
- Product PR, Running & Training: `stefan.popovic@puma.com` ([Media Contacts](https://about.puma.com/en/en/newsroom/corporate-news/media-contacts)).
- Product and Brand PR, Europe: `samuelpatrick.kenny@puma.com` (zelfde pagina).
- Global PR: `mario.almeida@puma.com` ([Media Hub Contact](https://mediahub.puma.com/contact)).
- Let op: de Media Contacts-pagina zegt "Please understand that we will only respond to journalists' requests." Een antwoord is dus niet zeker.

**Advies: alleen met toestemming.** Vraag Product PR Running om schriftelijke toestemming voor één productfoto per versie per gender, met bronvermelding en link naar puma.com. Puma is van de drie het meest open en de beste kandidaat om mee te beginnen.

---

## Nike

| Onderdeel | Bevinding |
|---|---|
| Portaal | [NIKE, Inc. Newsroom](https://about.nike.com/en/newsroom) (`news.nike.com` stuurt hierheen door). Media-assets via [Collections](https://about.nike.com/en/newsroom/collections) en per persbericht |
| Toegang | Openbaar. Geen account. Per persbericht een knop "Download all assets" (zip) en per beeld een download |
| robots.txt | `about.nike.com/robots.txt` geeft 200 met een lege inhoud: geen beperkingen |
| Voorbeeld | [Vomero 19 en Vaporfly 5](https://about.nike.com/en/newsroom/releases/nike-vomero-19-and-vaporfly-5-deliver-innovation-for-everday-miles-and-race-day-performance) (16 november 2026). Per schoen 2 beelden (`nike-inc-world-of-athletes-nike-vomero-19-1.jpg`, `-2.jpg`), plus quote-beelden van atleten en een video. Titels "Nike Vomero 19", lege alt-teksten. Geen heren/dames-variant. Een persbericht voor Vomero 18 heb ik niet opgezocht; Vomero 19 is de recentste versie |
| Wat is er per schoen | Alleen rond een launch, 1–2 beelden per schoen. De bestandsnamen ("world-of-athletes") wijzen op campagnebeelden; of het vrijstaande productfoto's zijn, is niet vastgesteld zonder te downloaden |
| Vervaldatum | De paginadata bevatten per galerij een veld `"has_expired":false`. Galerijen kunnen dus verlopen. Een datum is niet zichtbaar |

**Voorwaarden (letterlijk)**
- Op de newsroom en bij de downloads staan **geen** gebruiksvoorwaarden: geen "editorial use", geen bronvermelding, geen vervaldatum.
- Bedrijfspagina, blok "Media Requests" ([bron](https://about.nike.com/en/company)): "For high-resolution, downloadable logos and images for media usage, please visit our Media Assets page."
- [NIKE Terms of Use](https://agreementservice.svs.nike.com/rest/agreement?agreementType=termsOfUse&country=NL&language=en&requestType=redirect&uxId=4fd2d5e7db76e0f85a6bb56721bd51df) ("Date of last revision: October 2025"), gelden voor "the NIKE websites":
  - "all of the content on our Services, including text, software, scripts, code, designs, graphics, photos, [...] is owned by NIKE or our licensors and is protected by copyright, trademark, patent and other laws. Content is part of the Services, and you may only use the Services as expressly permitted by these Terms. NIKE reserves all rights not expressly granted to you in these Terms."
  - "NIKE grants you a limited, non-exclusive, non-transferable, non-sublicensable, revocable licence to access and use our Services for your own personal, non-commercial use"
  - "Do not change, obscure, or delete any ownership or proprietary notices appearing in the Services, including materials downloaded or printed from the Services."
  - "The NIKE name, the Swoosh design, [...] may not be copied, imitated, or used, in whole or in part, without our prior written permission."

**Inschatting.** "Media usage" is niet gedefinieerd. Een vergelijkingssite is geen pers, ook niet als hij niet-commercieel is. De algemene licentie is "personal" gebruik; publiceren op een website valt daar niet onder. Zonder schriftelijke toestemming is zelf hosten dus niet gedekt. Ook hier: geen set per versie of per gender.

**Contact (openbaar gepubliceerd, zakelijk)**
- Media Requests, U.K. and Europe: `media.europe@nike.com` ([bron](https://about.nike.com/en/company)).
- Media Requests, U.S. and global: `media.relations@nike.com` (zelfde pagina).
- Een aparte contactpagina voor de newsroom bestaat niet (`/en/newsroom/media-contacts` toont de gewone newsroom).

**Advies: alleen met toestemming.** Vraag het via `media.europe@nike.com`. Verwacht weinig: Nike noemt alleen "media usage".

---

## Saucony

| Onderdeel | Bevinding |
|---|---|
| Portaal | **Geen** persportaal of newsroom gevonden. saucony.com (US en NL) heeft geen pers- of medialink in de footer. `press.saucony.com` en `media.saucony.com` gaven geen verbinding. `saucony.com/en/press` geeft 404. Moederbedrijf Wolverine World Wide heeft alleen corporate persberichten op [wolverineworldwide.gcs-web.com](https://wolverineworldwide.gcs-web.com/press-releases); die host gaf **Access Denied** (Akamai), ook op `robots.txt`. Niet omzeild |
| Toegang | n.v.t. Mogelijk krijgt pers beelden via een PR-bureau per land; dat is niet openbaar gepubliceerd |
| robots.txt | `www.saucony.com`: productpagina's toegestaan; AI-crawlers expliciet `Allow: /`. `wolverineworldwide.com`: alleen `/cpresources/` uitgesloten |
| Voorbeeld | Endorphin Speed: geen persmateriaal gevonden. Alleen de productfoto's op saucony.com zelf (route A) |

**Voorwaarden (letterlijk)**
- [Gebruiksvoorwaarden saucony.com NL](https://www.saucony.com/NL/nl_NL/content?caid=terms-of-use):
  - "Wij zijn eigenaar of licentiehouder van alle auteursrechten, ontwerprechten, databaserechten, handelsmerken en intellectuele-eigendomsrechten op deze Site en op het materiaal dat daarop wordt gepubliceerd."
  - "Wij verschaffen u uitsluitend toegang tot de Site voor persoonlijk, niet-commercieel gebruik. U kunt voor uw persoonlijke raadpleging een kopie van een of meerdere pagina's afdrukken en passages daarvan downloaden."
  - "U mag enig deel van het materiaal op deze Site niet gebruiken voor commerciële doeleinden zonder vergunning daartoe van ons of onze licentiegevers."
- [Terms & Conditions Wolverine World Wide](https://wolverineworldwide.com/terms-and-conditions):
  - "The information, materials, and other content of this Site may not be copied, displayed, distributed, licensed, modified, published, reposted, reproduced, reused, sold, transmitted, used to create a derivative work, or otherwise used for public or commercial purposes without the express written consent of Wolverine."
  - "You may download, copy, or print the contents of the Site for your personal reference only."

**Inschatting.** De Saucony-voorwaarden verbieden letterlijk alleen commercieel gebruik zonder vergunning. Maar de toegang is "uitsluitend [...] voor persoonlijk, niet-commercieel gebruik" en kopiëren mag alleen "voor uw persoonlijke raadpleging". Publiceren op een openbare site is geen persoonlijke raadpleging. Wolverine zegt het expliciet: niet "for public [...] purposes". Zelf hosten kan dus alleen met schriftelijke toestemming.

**Contact (openbaar gepubliceerd, zakelijk)**
- Wolverine World Wide, Public Relations: `publicrelations@wwwinc.com` ([Contact](https://wolverineworldwide.com/contact)).
- Saucony Europa (klantenservice, Wolverine Europe): `info@saucony.eu` ([Contact NL](https://www.saucony.com/NL/nl_NL/content?caid=_cs-contact)). Bruikbaar om naar de Europese PR-contactpersoon te vragen.

**Advies: niet bruikbaar** (er is geen perspakket). Zelf hosten alleen na schriftelijke toestemming. Begin bij `publicrelations@wwwinc.com` en vraag om doorverwijzing naar Saucony PR Europa.

---

## Wat we bij toestemming moeten vragen
Een voorstel voor de PO. Kort en per merk gelijk:
1. Wie we zijn: niet-commerciële vergelijkingssite, geen advertenties, geen affiliatelinks, altijd een link naar de productpagina van het merk.
2. Wat we willen: per schoenversie één productfoto per gender, zelf gehost en verkleind (formaat, webp), niet bijgesneden of bewerkt.
3. Bron: bij voorkeur de productfoto van de eigen merkwebsite (die dekt elke versie en elke gender; persbeelden doen dat niet).
4. Vermelding: welke bronvermelding het merk wil (bijv. "Foto: Puma").
5. Duur en intrekking: hoe lang, en hoe we verwijderen als het merk dat vraagt.
6. Schriftelijk: toestemming per e-mail bewaren in de repo-documentatie (zonder persoonsgegevens) of bij de PO.

## Open punten
- **Gender en versie**: geen enkel portaal heeft per versie aparte heren- en damesfoto's. Toestemming moet dus vooral gaan over de productfoto's op de merkwebsite zelf, niet over persbeelden.
- **Puma reageert mogelijk niet**: de pagina met contacten zegt alleen journalisten te antwoorden. De Media Hub-contactpagina heeft die zin niet.
- **Nike-galerijen verlopen** (`has_expired`). Ook met toestemming voor persbeelden zou de bron kunnen verdwijnen.
- **Saucony**: een Europees PR-bureau kan bestaan, maar is niet openbaar vermeld. De corporate persberichtensite van Wolverine was geblokkeerd (Akamai) en is niet bekeken.
- Of een foto vrijstaand is, is afgeleid uit bestandsnamen. Er is niets gedownload of bekeken.
