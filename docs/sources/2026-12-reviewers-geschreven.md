# Bronnenonderzoek: reviewers met geschreven reviews (december 2026)

_Uitgevoerd door backend op 1 december 2026, voor issue #14 (besluit A4.1). Basis: ADR-0004 (alleen geschreven reviews) en de pilot Nike Vomero 18 (PR #13)._

**Dit document is een kandidatenlijst.** De PO kiest de startlijst. Er zijn geen scores geëxtraheerd.

> **Bijgewerkt op 1 december 2026 (ronde 2).** Na de besluiten A4.4–A4.6 zijn alle bronnen opnieuw beoordeeld en zijn er 13 nieuwe kandidaten onderzocht. **Het geldende advies voor de startlijst staat in [Ronde 2](#ronde-2-a44a46).** Het advies van ronde 1 hieronder is vervangen. De tabellen van ronde 1 hebben waar nodig een regel "Oordeel ronde 2".

## Samenvatting (ronde 1)
- **16 bronnen onderzocht**: 7 Engelstalig, 5 Nederlandstalig (NL/BE), 4 Duitstalig (DE/CH).
- **3 bronnen voldoen**: Believe in the Run, WearTesters en Running Shoes Guru. Alle drie Engelstalig.
- **3 twijfelgevallen**: RunningBE (NL), Runner's World Nederland (NL) en TRAIL Magazin (DE). Het zijn hardloopmagazines met eigen schoentests. Schoenreviews zijn daar niet de hoofdactiviteit. De PO beslist of dat telt.
- **10 vallen af**: 4 door een AI-/TDM-opt-out, 6 door de hoofdactiviteit, geen recente reviews of geen eigen tests.
- **Geen enkele NL- of DE-bron voldoet strikt.** De Nederlandstalige en Duitstalige markt heeft weinig sites die alleen schoenen reviewen. Wat er is, zijn magazines.

## Werkwijze
- Per site: `robots.txt`, de homepage, een over-/voorwaardenpagina en hooguit 1–2 reviewpagina's. Met `curl` en één vaste, generieke user agent. Geen crawls.
- **Opt-out**: robots.txt volledig gelezen (groepen per user agent), plus de voorwaarden/het impressum als die te vinden waren. Gezocht op termen als AI, machine learning, data mining, scrapers, § 44b UrhG.
- **Bereik**: alleen uit de eigen site van de bron (mediakit, over-pagina) of de openbare statistiekpagina van vidIQ (`vidiq.com/youtube-stats`). vidIQ staat AI-bots en alle crawlers expliciet toe in robots.txt. Niets van YouTube zelf opgehaald.
- **Zoekmachines werkten niet**: DuckDuckGo en Mojeek gaven een captcha, Bing gaf zonder cookies alleen algemene resultaten. Niet omzeild. Kandidaten komen daarom uit eigen kennis en het controleren van bekende domeinen. Kleinere NL-/DE-blogs kunnen daardoor ontbreken (zie "Open punten").
- Alle controles: **1 december 2026**.

## Kandidaten

### 1. Believe in the Run
| Punt | Uitkomst |
|---|---|
| URL | https://believeintherun.com |
| Taal | Engels (VS) |
| Bereik | **129.000** abonnees YouTube (vidIQ, 30-11-2026). Eigen mediakit: 260.000 unieke gebruikers per maand op de site, 172.000+ Instagram-volgers, 123.000+ YouTube-abonnees (ongedateerd, [mediakit](https://believeintherun.com/about-us/media-kit/), gelezen 01-12-2026) |
| Hoofdactiviteit | Ja. Reviews van hardloopschoenen en -gear, met meerdere testers per artikel |
| Opt-out | Geen. robots.txt: alleen `User-agent: *` met `Disallow` op `/admin`, `/studio`, `/account`, `/api/`, `/preview/`, `/go/`. Geen regels voor AI-bots. De [voorwaarden](https://believeintherun.com/terms-of-conditions-and-use/) noemen geen AI, scraping of data mining |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Puma Deviate Nitro Elite 4](https://believeintherun.com/shoe-reviews/puma-deviate-nitro-elite-4-review) (09-01-2026, ca. 2.700 woorden) |
| Oordeel | **Voldoet.** Al bevestigd in de pilot |

### 2. WearTesters
| Punt | Uitkomst |
|---|---|
| URL | https://weartesters.com |
| Taal | Engels (VS) |
| Bereik | **951.000** abonnees YouTube (vidIQ, 01-12-2026). Hiermee is het open punt uit de pilot gesloten |
| Hoofdactiviteit | Ja. Schoenreviews: basketbal, hardlopen en training. Hardlopen is één van de hoofdcategorieën. Opgericht in 2009 als "video based performance reviews" |
| Opt-out | Geen. robots.txt: alleen `User-agent: *` met `Disallow: /wp/wp-admin/`. Geen voorwaardenpagina gevonden; het [privacybeleid](https://weartesters.com/privacy/) noemt geen AI of scraping |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Nike Vomero Premium](https://weartesters.com/nike-vomero-premium-performance-review/) (16-09-2025, Drew Whitcomb) |
| Oordeel | **Voldoet.** Kanttekening: veel content gaat over basketbal. De hoofdactiviteit is wel schoenreviews, dus volgens de regel telt het |

### 3. Running Shoes Guru
| Punt | Uitkomst |
|---|---|
| URL | https://www.runningshoesguru.com |
| Taal | Engels |
| Bereik | **35.000** op de mailinglijst (eigen [over-pagina](https://www.runningshoesguru.com/about/), ongedateerd, gelezen 01-12-2026). "1.300+ reviews sinds 2009". **PO controleert** het getal; het komt alleen van de bron zelf |
| Hoofdactiviteit | Ja. Alleen hardloopschoenen: reviews, vergelijkingen en lijsten |
| Opt-out | Geen. robots.txt: `User-agent: *` met `Allow: /`. Alleen SEO-bots (Ahrefs, Semrush, Bytespider e.a.) krijgen `Disallow: /`; geen AI-bots. De [juridische disclaimer](https://www.runningshoesguru.com/running-shoes-guru-legal-disclaimer/) noemt geen AI of data mining |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Saucony Ride 19](https://www.runningshoesguru.com/reviews/road/saucony-ride-19-review/) (08-03-2026, Brandon Law) |
| Oordeel | **Voldoet.** In de pilot alleen afgevallen omdat er geen Vomero 18-review was. Let op: de site toont ook een "user score" van lezers. Die valt buiten ons databeleid |

### 4. RunnerClick
| Punt | Uitkomst |
|---|---|
| URL | https://runnerclick.com |
| Taal | Engels |
| Bereik | Niet onderzocht (valt al af) |
| Hoofdactiviteit | Reviews van hardloopschoenen en -gear |
| Opt-out | **Ja.** robots.txt: `Content-Signal: search=yes,ai-train=no,use=reference` met een expliciet voorbehoud onder artikel 4 van EU-richtlijn 2019/790 (TDM). Daarnaast `User-agent: ClaudeBot`, `anthropic-ai`, `GPTBot` e.a. met `Disallow: /` |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | Niet gezocht |
| Oordeel | **Valt af**: AI-/TDM-opt-out |

### 5. The Run Testers
| Punt | Uitkomst |
|---|---|
| URL | https://theruntesters.com |
| Taal | Engels (VK) |
| Bereik | 124.000 abonnees YouTube (uit de pilot, 30-11-2026) |
| Hoofdactiviteit | Ja, reviews van hardloopschoenen |
| Opt-out | **Ja.** robots.txt (blok van advertentienetwerk Raptive): `User-agent: GPTBot`, `ChatGPT-User`, `anthropic-ai`, `Claude-Web`, `CCbot` e.a. met `Disallow: /`. ClaudeBot staat er niet in, maar de bedoeling is duidelijk |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | Niet gezocht |
| Oordeel | **Valt af**: AI-opt-out. Kandidaat om om toestemming te vragen (zie advies) |

### 6. iRunFar
| Punt | Uitkomst |
|---|---|
| URL | https://www.irunfar.com |
| Taal | Engels (VS) |
| Bereik | Niet onderzocht (valt al af) |
| Hoofdactiviteit | Twijfel: trailrunning-nieuws, races en interviews, plus gear-reviews |
| Opt-out | **Ja, in de voorwaarden.** robots.txt heeft geen AI-regels, maar de [voorwaarden van AllGear Digital](https://allgeardigital.com/terms-of-service/) (eigenaar) verbieden gebruik "in connection with the development or operation of a machine learning or artificial intelligence (AI) system (including … grounding … or as part of retrieval-augmented generation)" en het gebruik van "scrapers, crawlers, … data mining tools" |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Saucony Peregrine 16](https://www.irunfar.com/saucony-peregrine-16-review) (alleen de link gezien, niet geopend) |
| Oordeel | **Valt af**: AI-/TDM-verbod in de voorwaarden |

### 7. Runblogger
| Punt | Uitkomst |
|---|---|
| URL | https://runblogger.com |
| Taal | Engels (VS) |
| Bereik | Niet onderzocht (valt al af) |
| Hoofdactiviteit | Was schoenreviews (Peter Larson) |
| Opt-out | Geen. robots.txt: alleen `User-agent: *` met `Allow`-regels |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Nike Zoom Elite 9](https://runblogger.com/2017/08/nike-zoom-elite-9-shoe-review.html) (2017) |
| Oordeel | **Valt af**: niet meer actief. De nieuwste reviews op de homepage zijn van 2017–2021. Geen reviews van de huidige collectie |

### 8. RunningBE
| Punt | Uitkomst |
|---|---|
| URL | https://running.be |
| Taal | Nederlands (België) |
| Bereik | **Niet gevonden. PO controleert.** Geen cijfers op de site of de [adverteerderspagina](https://running.be/magazine/adverteren/). Kanalen: Instagram `running_be`, Facebook `runningbe`, een YouTube-kanaal (niet bij vidIQ bekend), nieuwsbrief en een papieren magazine |
| Hoofdactiviteit | **Twijfel.** Een hardloopmagazine (training, voeding, evenementen) met een aparte rubriek [Reviews](https://running.be/reviews/): schoenen, maar ook loopvesten en loopbanden |
| Opt-out | Geen. robots.txt: `User-agent: *` met een lege `Disallow:`. Het [privacybeleid](https://running.be/privacybeleid/) noemt geen AI of data mining. Geen aparte voorwaardenpagina gevonden |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Nike Vomero 18](https://running.be/review-nike-vomero-18-runningbe/): eigen testruns van 5–10 km en 25 km |
| Oordeel | **Twijfel**: hoofdactiviteit (magazine) en bereik onbekend. Wel de beste Nederlandstalige kandidaat: eigen tests, geschreven, geen opt-out |
| Oordeel ronde 2 | **Twijfel**: magazines mogen nu meedoen (A4.5), maar ik vond maar ca. 17 schoenreviews (< 20) en het bereik is nog onbekend. Zie ronde 2 |

### 9. Runner's World Nederland
| Punt | Uitkomst |
|---|---|
| URL | https://www.runners.nl (vroeger runnersweb.nl; uitgever PXR) |
| Taal | Nederlands |
| Bereik | **Niet gevonden. PO controleert.** Geen cijfers in het [colofon](https://www.runners.nl/pagina/colofon). Kanalen: Instagram `runnersworldnl`, TikTok, YouTube, Strava-club, nieuwsbrief |
| Hoofdactiviteit | **Twijfel.** Een algemeen hardloopmagazine. Er zijn wel schoenreviews (rubriek [Reviews](https://www.runners.nl/dossiers/reviews)) |
| Opt-out | robots.txt: geen. Alleen `User-agent: *` met `Disallow` op o.a. `/admin/` en `/zoeken`. **Voorwaarden niet te controleren**: de link `pxr.nl/voorwaarden-pxrmag` gaf geen antwoord. Let op: dit is een andere uitgever dan de Amerikaanse Runner's World (die AI uitsluit) |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | Geen losse review van Puma, Nike of Saucony gevonden op de overzichtspagina's. Wel [ASICS Gel-Nimbus 29](https://www.runners.nl/nieuws/asics-gel-nimbus-29-review-saai-stabiel-en-juist-daarom-goed) en een lijst [beste Nike-hardloopschoenen](https://www.runners.nl/nieuws/beste-nike-hardloopschoenen) |
| Oordeel | **Twijfel**: hoofdactiviteit, bereik onbekend en voorwaarden niet gelezen |
| Oordeel ronde 2 | **Voldoet, op één punt na**: 4.710 abonnees op YouTube, ruim 20 schoenreviews, actief en de schoen is zelf gelopen. De PXR-voorwaarden zijn nog steeds niet te lezen (de server geeft een lege reactie). Zie ronde 2 |

### 10. Runnersweb.be
| Punt | Uitkomst |
|---|---|
| URL | https://www.runnersweb.be |
| Taal | Nederlands (België) |
| Bereik | Niet onderzocht (valt al af) |
| Hoofdactiviteit | Lijstjes als "beste Nike-hardloopschoenen" |
| Opt-out | Niet onderzocht |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Beste Nike-hardloopschoenen](https://www.runnersweb.be/beste-nike-hardloopschoenen/): algemene productteksten, geen eigen testervaring |
| Oordeel | **Valt af**: geen eigen reviews (lijstjes) |

### 11. Zatopek Magazine
| Punt | Uitkomst |
|---|---|
| URL | https://www.zatopekmagazine.com/be-nl/ |
| Taal | Nederlands en Frans (België, Zwitserland) |
| Bereik | Niet onderzocht (valt al af) |
| Hoofdactiviteit | Een magazine over "running en gezondheid" |
| Opt-out | Geen. robots.txt: `User-agent: *` met een lege `Disallow:` |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | Geen schoenreviews gevonden op de NL-homepage |
| Oordeel | **Valt af**: geen online schoenreviews gevonden |

### 12. Hardloopnieuws.nl
| Punt | Uitkomst |
|---|---|
| URL | https://www.hardloopnieuws.nl |
| Taal | Nederlands |
| Bereik | Niet onderzocht (valt al af) |
| Hoofdactiviteit | Nieuws over wedstrijden en uitslagen. Het menu heeft "Reviews", maar dat is bijzaak |
| Opt-out | Niet onderzocht |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | Niet gevonden |
| Oordeel | **Valt af**: hoofdactiviteit is nieuws |
| Oordeel ronde 2 | **Voldoet, met kanttekeningen**: in ronde 1 gemist. De rubriek [Producten](https://www.hardloopnieuws.nl/category/producten/) bevat ca. 48 schoentests ("Getest: …"). Zie ronde 2 |

### 13. Runner's World Deutschland
| Punt | Uitkomst |
|---|---|
| URL | https://www.runnersworld.de |
| Taal | Duits |
| Bereik | Niet onderzocht (valt al af) |
| Hoofdactiviteit | Algemeen hardloopmagazine met veel schoentests |
| Opt-out | **Ja.** robots.txt: "Legal notice: [https://www.runnersworld.de/] expressly reserves the right to use its content for commercial text and data mining (§ 44b UrhG)." en "The use of robots or other automated means to access … or collect or mine data without the express permission … is strictly prohibited." |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | Niet gezocht |
| Oordeel | **Valt af**: TDM-voorbehoud |

### 14. TRAIL Magazin
| Punt | Uitkomst |
|---|---|
| URL | https://trail-magazin.de |
| Taal | Duits |
| Bereik | **7.190** abonnees YouTube (vidIQ, 30-11-2026) |
| Hoofdactiviteit | **Twijfel.** Een trailrunningmagazine (print en online) met een rubriek "Test & Produkt". Alleen trailschoenen en ook kleding en gear |
| Opt-out | Geen. robots.txt: alleen `User-agent: *` met WooCommerce- en `wp-admin`-regels. Het [impressum](https://trail-magazin.de/impressum/) en de [AGB](https://trail-magazin.de/agb/) noemen geen § 44b UrhG, AI of data mining |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Saucony Peregrine 16 – Praxistest](https://trail-magazin.de/test-saucony-peregrine-16/) (Denis Wischniewski, ca. 3.300 woorden) |
| Oordeel | **Twijfel**: hoofdactiviteit (magazine) en alleen trail. Bereik voldoet |
| Oordeel ronde 2 | **Valt af** (A4.4): alleen trail, en de MVP kent alleen wegschoenen (A5.4) |

### 15. Aktiv Laufen
| Punt | Uitkomst |
|---|---|
| URL | https://aktiv-laufen.de |
| Taal | Duits |
| Bereik | Niet onderzocht (valt al af) |
| Hoofdactiviteit | Algemeen hardloopmagazine |
| Opt-out | Geen. robots.txt: `User-agent: *` met een lege `Disallow:`. Het [impressum](https://aktiv-laufen.de/impressum/) noemt geen TDM |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | Niet gevonden: de sitezoeker gaf niets op "saucony" (1 zoekopdracht) |
| Oordeel | **Valt af**: hoofdactiviteit, en geen review van Puma, Nike of Saucony gevonden |
| Oordeel ronde 2 | **Valt af**: ook als magazine te weinig schoentests. In de post-sitemap staan maar 2 schoenartikelen met "test" (een vragenlijst voor een ASICS-testloop en een trailschoenentest, beide februari 2026) |

### 16. FIT for LIFE
| Punt | Uitkomst |
|---|---|
| URL | https://fitforlife.ch |
| Taal | Duits (Zwitserland) |
| Bereik | Niet onderzocht (valt al af) |
| Hoofdactiviteit | Algemeen sport- en fitnessmagazine (ook schneeschuhlaufen e.d.) |
| Opt-out | Geen. robots.txt: alleen `User-agent: *` met WooCommerce-regels. Het [impressum](https://fitforlife.ch/impressum/) noemt geen TDM |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | Niet gevonden: de sitezoeker op "saucony" gaf alleen een adviesartikel |
| Oordeel | **Valt af**: hoofdactiviteit |
| Oordeel ronde 2 | **Valt af**: ook als magazine geen schoentests. De post-sitemap heeft geen schoenartikel met "test" of "review" |

### Eerder beoordeeld in de pilot (niet opnieuw onderzocht)
| Bron | Oordeel pilot |
|---|---|
| Doctors of Running, Road Trail Run | AI-opt-out in robots.txt |
| Runner's World (VS), The Running Channel | AI-opt-out; ook niet de hoofdactiviteit |
| Solereview, Rnnr | Bot-blokkade (403) |
| RunRepeat | Labbron; geen labdata in de MVP (A4.3) |
| Ben Parkes, Sagasu Running | Geen geschreven review; video's worden gelinkt (ADR-0004) |

## Advies voor de startlijst (ronde 1, vervangen door ronde 2)

**Kern (voldoet, direct bruikbaar):**
1. **Believe in the Run** (EN, 129.000 YouTube): meerdere testers per artikel, breed aanbod, al getest in de pilot.
2. **WearTesters** (EN, 951.000 YouTube): grootste bereik, lange reviews, totaalcijfer in JSON-LD.
3. **Running Shoes Guru** (EN, 35.000 nieuwsbrief, PO controleert): alleen hardloopschoenen, 1.300+ reviews sinds 2009.

**Aanvulling, als de PO een hardloopmagazine met eigen schoentests laat meetellen:**

4. **RunningBE** (NL, bereik PO controleert): eigen testruns, geschreven in het Nederlands, geen opt-out.
5. **TRAIL Magazin** (DE, 7.190 YouTube): uitgebreide praktijktests, maar alleen trail.
6. **Runner's World Nederland** (NL, bereik PO controleert): alleen na het lezen van de PXR-voorwaarden.

**Afweging**
- Met alleen de 3 kernbronnen komen we onder het doel van 5–8. Elke schoen heeft dan hooguit 3 reviewerstemmen, en alleen uit Amerikaans perspectief.
- De regel "schoenreviews als hoofdactiviteit" sluit alle NL- en DE-bronnen uit. Het zijn magazines. **Voorstel aan de PO**: voeg een uitzondering toe voor hardloopmagazines met een eigen, geschreven schoentest (met testkilometers), mits het bereik ≥ 5.000 is. Dan komen 4 en 5 erbij, en 6 na controle van de voorwaarden.
- TRAIL Magazin helpt alleen bij trailschoenen. Voor de MVP (wegschoenen van 2–3 merken) levert het weinig op.
- **Toestemming vragen** (optie 4 uit ADR-0003) is voor de beste afgevallen bronnen de enige route: Doctors of Running, Road Trail Run en The Run Testers. Een korte mail per bron. Alleen met akkoord van de PO.

## Bereikcijfers die de PO moet controleren (ronde 1)
| Bron | Getal | Waarom |
|---|---|---|
| Running Shoes Guru | 35.000 nieuwsbrief | Alleen van de eigen site, ongedateerd |
| RunningBE | onbekend | Niets openbaar gevonden; Instagram/YouTube niet zelf te bekijken |
| Runner's World Nederland | onbekend | Idem |
| Believe in the Run, WearTesters, TRAIL Magazin | vidIQ-cijfers | Openbare statistieken, maar niet bij YouTube zelf geverifieerd (cookiemuur). Bij twijfel kan de PO het kanaal openen |

## Open punten (ronde 1)
_Punt 1 is besloten (A4.5). Punt 2 en 3 zijn opnieuw geprobeerd in ronde 2._

1. **Uitzondering voor magazines** (zie het advies). Beslissing van de PO.
2. **PXR-voorwaarden** van Runner's World Nederland lezen voordat de bron wordt toegelaten. De link gaf op 01-12-2026 geen antwoord.
3. **Zoekmachines** waren niet bruikbaar zonder omzeiling. Een kleiner NL- of DE-blog met een eigen schoentest kan daardoor ontbreken. De PO kan namen aandragen; ik controleer ze dan op dezelfde manier.
4. **Opt-out-status kan veranderen.** Voorstel: de opdracht uit ADR-0001 controleert robots.txt en de voorwaarden opnieuw vóór elke extractie, en legt de datum vast (pilot, les 3).
5. **Lezerscijfers** (Running Shoes Guru "user score", BITR "community grade") niet gebruiken voor scores.

---

## Ronde 2 (A4.4–A4.6)

_Uitgevoerd door backend op 1 december 2026, na de besluiten A4.4–A4.6 en A5.4 (`docs/sessions/2026-12-01-besluiten.md`) en ADR-0004._

### Criteria in ronde 2
Een bron **voldoet** als alles hieronder klopt:
1. **Geschreven review** (ADR-0004). Een video telt niet.
2. **Bereik ≥ 1.000** op het grootste kanaal, vastgelegd met bron en datum (A4.6).
3. **Minstens 20 geschreven schoenreviews** (A4.6).
4. **Actief**: een schoenreview in de afgelopen 12 maanden, dus na 1 december 2025 (A4.6).
5. **Zelf gelopen**: de review laat zien dat de tester de schoen echt heeft gelopen (A4.6).
6. **Geen AI-/TDM-opt-out** in robots.txt of de voorwaarden, en **geen bot-blokkade** (ongewijzigd).
7. **Wegschoenen**: een bron met alleen trail telt niet (A4.4, A5.4).
8. **Magazines** mogen meedoen met een eigen geschreven test, met oordelen over onze kenmerken. Een NL-/DE-perspectief heeft de voorkeur (A4.5).
9. Lezerscores gebruiken we niet (A4.4).

"Hoofdactiviteit" is geen criterium meer. Een magazine of nieuwssite kan dus voldoen.

### Werkwijze in ronde 2
- Zelfde aanpak als in ronde 1: `curl` met één vaste, generieke user agent, robots.txt, de homepage of over-pagina, de voorwaarden, een overzicht om te tellen en hooguit 1–2 reviewpagina's per site.
- **Tellen**: via de overzichtspagina van de reviewrubriek (doorbladeren met 2 seconden pauze) of via de openbare sitemap (zoeken op "review", "getest" of "test" plus een merknaam). Per bron staat erbij hoe ik telde. De getallen zijn ondergrenzen.
- **Bereik**: alleen van de eigen site (mediadaten) of de openbare statistiekpagina van vidIQ (`vidiq.com/youtube-stats/channel/…`), net als in ronde 1. Niets van YouTube zelf opgehaald. Het kanaal-ID of de handle komt van de link op de eigen site van de bron.
- **Kandidaten zoeken**: zoekmachines zijn niet gebruikt. Eén poging met alternatieve zoekmachines is vooraf door het permissiesysteem tegengehouden; er is niets opgehaald. Feedspot (overzichtslijsten van blogs) gaf 404. Wikipedia (NL/DE) linkt geen reviewers. De kandidaten komen daarom uit: (a) eigen kennis van NL-, BE-, DE-, FR-, ES- en PL-sites, (b) het controleren van ca. 70 domeinnamen op bestaan (alleen de homepage; de meeste bestonden niet of reageerden niet) en (c) de rubrieken van sites die ik al kende. Zo vond ik de schoentests van Hardloopnieuws.
- **PXR**: `www.pxr.nl` geeft over HTTP/2 een protocolfout en over HTTP/1.1 een lege reactie ("Empty reply from server"). Een andere user agent of een browser heb ik niet geprobeerd.
- Alle controles: **1 december 2026**.

### Samenvatting ronde 2
- **29 bronnen in totaal**: 16 uit ronde 1 en 13 nieuwe. Daarnaast reageerden 3 domeinen niet (zie "Niet bereikbaar").
- **Voldoen (6)**: Believe in the Run, WearTesters, Running Shoes Guru (EN), **Hardloopnieuws.nl (NL)**, Correr una Maratón (ES) en Bieganie.pl (PL).
- **Voldoet op één punt na (1)**: **Runner's World Nederland (NL)**. De PXR-voorwaarden zijn nog niet gelezen.
- **Twijfel (3)**: RunningBE (BE: minder dan 20 reviews gevonden, bereik onbekend), Runnea (ES/DE: vergelijkingssite met een eigen lab), Jogging International (FR: korte tests, bereik onbekend).
- **Kleine NL-, BE- en DE-blogs met eigen schoentests heb ik niet gevonden.** Wat ik vond, waren tipsites, winkels, coaches en één site die andermans reviews samenvat. De Nederlandstalige kandidaten zijn magazines en nieuwssites.
- **Duitstalig voldoet geen enkele bron.** laufen.de heeft 94 schoentests, maar uit de teksten blijkt niet dat de schoen gelopen is.

### Herbeoordeling: Hardloopnieuws.nl (nr. 12, in ronde 1 gemist)
| Punt | Uitkomst |
|---|---|
| URL | https://www.hardloopnieuws.nl, rubriek [Producten](https://www.hardloopnieuws.nl/category/producten/) |
| Taal | Nederlands |
| Bereik | **1.380** abonnees YouTube (vidIQ, 29-11-2026; kanaal-ID via de link op de homepage). Ook Instagram `hardloopnieuws.nl` en Facebook, niet gecontroleerd |
| Aantal schoenreviews | **Ca. 48**. Geteld: 8 pagina's van de rubriek Producten, links met "getest-" plus een schoenmodel. Vooral ASICS, Brooks en Hoka; ook Adidas en Skechers |
| Laatste review | [Getest: ASICS Gel-Nimbus 29](https://www.hardloopnieuws.nl/getest-asics-gel-nimbus-29/), 17-11-2026 |
| Zelf gelopen | Ja, maar summier: "Wij hebben de herenversie getest." en "Op nat asfalt of klinkers en gladde bospaden heeft de zool voldoende grip. Heerlijk rennen door het bos met veel herfstbladeren." Geen kilometers vermeld |
| Opt-out | Geen. robots.txt: alleen `User-agent: *` met `Disallow: /ads`. Geen voorwaardenpagina gevonden. Onder de review: "Hardloopnieuws is onafhankelijk." |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview Puma/Nike/Saucony | **Geen gevonden** in de rubriek Producten. Wel [ASICS Gel-Nimbus 29](https://www.hardloopnieuws.nl/getest-asics-gel-nimbus-29/) (ca. 400 woorden) |
| Oordeel | **Voldoet**, met kanttekeningen: korte reviews (deels tekst van de fabrikant), auteur "Admin" en geen Puma, Nike of Saucony. In de technische kenmerken staat "Stack 8 mm" waar de drop bedoeld is. De waarde zit vooral bij ASICS en Brooks |

### Nieuwe kandidaten

#### 17. Correr una Maratón
| Punt | Uitkomst |
|---|---|
| URL | https://www.correrunamaraton.com |
| Taal | Spaans |
| Bereik | **32.600** abonnees YouTube (vidIQ, 30-11-2026; handle `@correrunamaraton` via de link op de homepage) |
| Aantal schoenreviews | **Ca. 120**. Geteld: de [overzichtspagina](https://www.correrunamaraton.com/reviews-zapatillas-running/) heeft 10 pagina's (eerste pagina: ca. 12 reviews). Aparte merkpagina's voor Nike, Puma en Saucony |
| Laatste review | Op de homepage o.a. Adidas Adizero Evo SL 2 (afbeelding uit november 2026). De Puma-review is bijgewerkt op 13-08-2026 |
| Zelf gelopen | Ja: "Después de unos 70-80 kilómetros con ellas, desde rodajes tranquilos en Z2 hasta bloques largos a ritmo de maratón en torno a 4:20" |
| Opt-out | Geen. robots.txt: `User-agent: *` zonder `Disallow: /`. Alleen SEO-bots (Ahrefs, Semrush, Bytespider e.a.) en `Scrapy` krijgen `Disallow: /`, geen AI-bots. Het [aviso legal](https://www.correrunamaraton.com/aviso-legal/) heeft een algemene copyrightregel ("Queda prohibida su reproducción total o parcial sin autorización expresa") maar noemt geen AI of data mining |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Puma Deviate Pure Nitro](https://www.correrunamaraton.com/puma-deviate-pure-nitro-review-opinion/) ("review y opinión tras 80 km", Eduardo Mateos) |
| Oordeel | **Voldoet.** Eén tester, lange reviews met kilometers. Kanttekening: Spaanstalig (zie twijfelgevallen) |

#### 18. Bieganie.pl
| Punt | Uitkomst |
|---|---|
| URL | https://bieganie.pl |
| Taal | Pools |
| Bereik | **33.600** abonnees YouTube (vidIQ, 30-11-2026; kanaal-ID via de link op de homepage) |
| Aantal schoenreviews | **Ruim 20.** Geteld: in 4 van de 18 post-sitemaps al ca. 30 URL's met "recenzja"/"test" plus een merknaam. Op de homepage nog 6 recente schoenrecensies |
| Laatste review | [Puma Deviate Nitro 4](https://bieganie.pl/sprzet/puma-deviate-nitro-4-czyli-jeden-but-do-zadan-specjalnych-recenzja-okiem-amatorow/), 15-09-2026 |
| Zelf gelopen | Ja: "W Deviate Nitro 4 testerzy przebiegli łącznie 133 kilometry. Mateusz pokonał 83 km …" (de testers liepen samen 133 km) |
| Opt-out | Geen. robots.txt: `User-agent: *` zonder `Disallow: /`. Het [privacybeleid](https://bieganie.pl/polityka-prywatnosci/) noemt geen AI of data mining (gezocht op "eksploracja", "sztuczna", "scrap"). Geen aparte voorwaarden gevonden |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Puma Deviate Nitro 4](https://bieganie.pl/sprzet/puma-deviate-nitro-4-czyli-jeden-but-do-zadan-specjalnych-recenzja-okiem-amatorow/) (amateurtesters, Adam Kszczot) |
| Oordeel | **Voldoet.** Een hardloopportal (magazine) met eigen tests door meerdere amateurs. Kanttekening: Pools. De review zegt dat de technische gegevens uit "openbare reviews" komen; dat raakt ons niet, want specs komen van de fabrikant |

#### 19. Runnea
| Punt | Uitkomst |
|---|---|
| URL | https://www.runnea.com (ES), Duitse versie https://www.runnea.de |
| Taal | Spaans. De Duitse site heeft vertalingen van dezelfde tests |
| Bereik | **224.000** abonnees YouTube (vidIQ, 30-11-2026; handle `@runnea`) |
| Aantal schoenreviews | **Ruim 20**: de [reviewpagina](https://www.runnea.com/zapatillas-running/reviews/) toont op de eerste pagina al ca. 25 schoenreviews en 13 vaste testers ("probadores") |
| Laatste review | Puma Deviate Pure Nitro: gepubliceerd 11-06-2026, bijgewerkt 17-08-2026 |
| Zelf gelopen | Aanwijzing: "la zapatilla que me ha hecho olvidar la placa de carbono" en "rodaje suave por la mañana, series por la tarde". Geen kilometers gezien |
| Opt-out | Geen. robots.txt: `User-agent: *` zonder `Disallow: /`; alleen SEO-bots en `Scrapy` geblokkeerd. Het [aviso legal](https://www.runnea.com/aviso-legal.html) en het Duitse impressum noemen geen AI of TDM |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Puma Deviate Pure Nitro](https://www.runnea.com/zapatillas-running/puma/deviate-pure-nitro/1065173/) (Gorka Cabañas) |
| Oordeel | **Twijfel.** Voldoet aan de criteria, maar het is een prijsvergelijker met affiliatelinks, en de review mengt testervaring met een eigen "RUNNEA Test Lab" (labdata gebruiken we niet, A4.3). De Duitse versie is vertaald, dus geen eigen Duits perspectief |

#### 20. Jogging International
| Punt | Uitkomst |
|---|---|
| URL | https://jogging-international.net |
| Taal | Frans (Frankrijk; ook gelezen in Wallonië) |
| Bereik | **Niet gevonden. PO controleert.** Geen YouTube-link op de homepage, geen mediakit gevonden |
| Aantal schoenreviews | **Ca. 100–150**. Geteld: 196 URL's met "le-test"/"notre-test" in de 5 post-sitemaps; een deel gaat over horloges en kleding |
| Laatste review | [ASICS Novablast 6: le test](https://jogging-international.net/actu-chaussures-running/asics-novablast-6-le-test/), 22-10-2026 |
| Zelf gelopen | Aanwijzing: "J'ai trouvé le rebond sur la route hallucinant !" en "249g pour ma taille 44". Geen kilometers |
| Opt-out | Geen. robots.txt: `User-agent: *` met een lege `Disallow:`. De [CGU](https://jogging-international.net/conditions-generales-dutilisation/) en de [mentions légales](https://jogging-international.net/mentions-legales/) noemen geen AI, fouille de textes of scraping |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Saucony Ride 18: le test](https://jogging-international.net/actu-chaussures-running/saucony-ride-18-le-test/) (13-03-2025, ca. 350 woorden) |
| Oordeel | **Twijfel**: korte tests met weinig detail, bereik onbekend, Frans |

#### 21. laufen.de
| Punt | Uitkomst |
|---|---|
| URL | https://www.laufen.de, rubriek [Laufschuhe im Test](https://www.laufen.de/laufschuheimtest) |
| Taal | Duits. Uitgever: DLM RunMedia GmbH (marketingtak van de Duitse atletiekbond) |
| Bereik | Eigen [mediadaten](https://www.laufen.de/d/mediadaten) (ongedateerd, gelezen 01-12-2026): "über 150.000 Follower" op Instagram, TikTok en Facebook, "fast 70.000 Mitglieder", gemiddeld 6.000 bezoekers per dag. **PO controleert** |
| Aantal schoenreviews | **94** links naar tests op de overzichtspagina (ook trail) |
| Laatste review | O.a. Puma Deviate Nitro 4, 20-02-2026 |
| Zelf gelopen | **Niet aangetoond.** De test leest als een productbeschrijving: "Fotos: Puma", algemene zinnen ("Jeder Schritt fühlt sich energiegeladen an"), geen kilometers of testsituatie, wel bestellinks |
| Opt-out | Geen. robots.txt: `user-agent:*` zonder regels. Het [impressum](https://www.laufen.de/impressum) heeft de standaardzin over copyright ("Die Vervielfältigung … bedürfen der schriftlichen Zustimmung"), maar geen voorbehoud volgens § 44b UrhG en geen AI-regel. Een deel van de site is betaald (Club/Abo) |
| Blokkade | Geen (HTTP 200) |
| Voorbeeldreview | [Puma Deviate Nitro 4 im Test](https://www.laufen.de/d/pumadeviatenitro4test) (Anja Herrlitz) |
| Oordeel | **Valt af**: niet aangetoond dat de schoen gelopen is. Wil de PO een Duitse bron, dan is dit de enige kandidaat met genoeg tests. Dan eerst bij de redactie navragen hoe ze testen |

#### 22. Lopen.nl
| Punt | Uitkomst |
|---|---|
| URL | https://lopen.nl |
| Taal | Nederlands |
| Bereik | Niet onderzocht (valt al af) |
| Aantal schoenreviews | Ca. 10 schoenartikelen in [Producten](https://lopen.nl/category/producten/) (4 pagina's) |
| Zelf gelopen | **Nee.** De [Endorphin Speed 6-review](https://lopen.nl/saucony-endorphin-speed-6-review-drukplekken/) (Daan van Hout, 16-10-2026) vat de tests van Runner's World (VS) en Doctors of Running samen: "op 15 oktober publiceerde Runner's World een test met vier testers" |
| Opt-out | Geen in robots.txt |
| Blokkade | Geen (HTTP 200) |
| Oordeel | **Valt af**: geen eigen test, maar een samenvatting van andermans reviews. Die bronnen hebben zelf een AI-opt-out |

#### 23. Hardlooptips.nl
| Punt | Uitkomst |
|---|---|
| URL | https://www.hardlooptips.nl |
| Taal | Nederlands |
| Opt-out | Geen. robots.txt: `User-agent: *` met een lege `Disallow:` |
| Inhoud | Tips, schema's en lijstjes ("De top vijf Saucony-hardloopschoenen"). Geen eigen schoentests in de rubriek of de tag over hardloopschoenen |
| Oordeel | **Valt af**: geen eigen reviews |

#### 24. Runners' Lab
| Punt | Uitkomst |
|---|---|
| URL | https://runnerslab.be |
| Taal | Nederlands (België) |
| Inhoud | Hardloopwinkel met webshop en loopanalyse. Het nieuws gaat over diensten en producten; geen schoenreviews gevonden |
| Oordeel | **Valt af**: winkel, geen reviews |

#### 25. Hardlopen.nl
| Punt | Uitkomst |
|---|---|
| URL | https://www.hardlopen.nl |
| Taal | Nederlands (platform van de Atletiekunie) |
| Inhoud | Training, kalender, cursussen en de Running Coach-app. Geen schoenreviews |
| Oordeel | **Valt af**: geen reviews |

#### 26. Loopwijzer.nl
| Punt | Uitkomst |
|---|---|
| URL | https://loopwijzer.nl |
| Taal | Nederlands |
| Inhoud | Coaching voor looptechniek, met een blog. Geen schoenreviews op de homepage |
| Oordeel | **Valt af**: geen reviews |

#### 27. RUN Magazin
| Punt | Uitkomst |
|---|---|
| URL | https://run-magazin.de |
| Taal | Duits |
| Opt-out | Geen. robots.txt: `User-agent: *` met een lege `Disallow:` |
| Aantal schoenreviews | **Ca. 15** in de rubriek [Produkttest](https://run-magazin.de/category/produkttest/) (2 pagina's) |
| Laatste review | CEP Omnispeed Bowtech, 04-09-2025 (langer dan 12 maanden geleden) |
| Voorbeeldreview | [Puma MagMax Nitro](https://run-magazin.de/puma-magmax-nitro-produkttest/) (24-02-2025) |
| Oordeel | **Valt af**: minder dan 20 reviews en niet actief in de afgelopen 12 maanden |

#### 28. Lauftipps.ch
| Punt | Uitkomst |
|---|---|
| URL | https://lauftipps.ch |
| Taal | Duits (Zwitserland) |
| Inhoud | Advies over loopschoenen (kopen, schoonmaken, drop). Geen tests van modellen |
| Oordeel | **Valt af**: geen reviews |

#### 29. U Run
| Punt | Uitkomst |
|---|---|
| URL | https://www.u-run.fr |
| Taal | Frans. Hoort bij de webwinkel i-Run: de YouTube-link op de site gaat naar het kanaal van i-Run (4.610 abonnees, vidIQ, 29-11-2026) |
| Opt-out | Geen. robots.txt: `User-agent: *` zonder `Disallow: /` |
| Inhoud | De rubriek [chaussures tests produits](https://www.u-run.fr/equipement-3/tests-produits/chaussures-tests-produits) mengt tests met productaankondigingen ("dispo sur i-run", "arrive bientôt sur i-run.fr") |
| Voorbeeldreview | [Puma Velocity Nitro 2](https://www.u-run.fr/106595-puma-velocity-nitro-2-la-polyvalence-a-letat-pur) (21-07-2023): geen aanwijzing dat de schoen gelopen is |
| Oordeel | **Valt af**: content van een winkel, en niet aangetoond dat de schoen gelopen is |

#### Niet bereikbaar (niet omzeild)
| Bron | Wat er gebeurde |
|---|---|
| Running Addict (FR, running-addict.fr) | HTTP 520 |
| Achim Achilles (DE, achim-achilles.de) | Geen antwoord (time-out), met en zonder `www` |
| Run2Day (NL, run2day.nl; winkel met blog) | HTTP 503 |

### Herbeoordeling van alle bronnen
| # | Bron | Taal | Bereik (kanaal, bron, datum) | Schoenreviews | Actief (laatste) | Zelf gelopen | Opt-out / blokkade | Oordeel ronde 2 |
|---|---|---|---|---|---|---|---|---|
| 1 | Believe in the Run | EN | 129.000 YouTube (vidIQ, 30-11-2026) | Honderden | Ja (RSS, 01-12-2026) | Ja (pilot) | Geen | **Voldoet** |
| 2 | WearTesters | EN | 951.000 YouTube (vidIQ, 01-12-2026) | Honderden (ook basketbal) | Ja: o.a. On Cloudpulse Pro (21-11-2025), een ASICS-review bijgewerkt op 14-05-2026; site actief (29-11-2026) | Ja | Geen | **Voldoet** |
| 3 | Running Shoes Guru | EN | 35.000 nieuwsbrief (eigen site, ongedateerd) | 1.300+ | Ja (RSS, 28-06-2026) | Ja | Geen | **Voldoet** (bereik: PO controleert) |
| 4 | RunnerClick | EN | – | – | – | – | AI-/TDM-opt-out | Valt af |
| 5 | The Run Testers | EN | 124.000 YouTube | – | – | – | AI-opt-out | Valt af |
| 6 | iRunFar | EN | – | – | – | – | AI-verbod in de voorwaarden | Valt af |
| 7 | Runblogger | EN | – | – | Nee (laatste 2017–2021) | – | Geen | Valt af |
| 8 | RunningBE | NL (BE) | Onbekend (YouTube-kanaal niet bij vidIQ) | Ca. 17 (14 weg, 3 trail) | Ja (Brooks Ghost Amp, 14-08-2026) | Ja ("testruns van 5–10 km en 25 km") | Geen | **Twijfel** |
| 9 | Runner's World NL | NL | 4.710 YouTube (vidIQ, 29-11-2026) | Ca. 55 in 2025–2026 | Ja (01-12-2026) | Ja ("Kilometers op gelopen: 15 kilometer") | robots.txt: geen. PXR-voorwaarden niet leesbaar | **Voldoet, mits de voorwaarden OK zijn** |
| 10 | Runnersweb.be | NL (BE) | – | 0 (lijstjes) | – | Nee | – | Valt af |
| 11 | Zatopek Magazine | NL/FR | – | 0 online | – | – | Geen | Valt af |
| 12 | Hardloopnieuws.nl | NL | 1.380 YouTube (vidIQ, 29-11-2026) | Ca. 48 | Ja (17-11-2026) | Ja, summier | Geen | **Voldoet** (met kanttekeningen) |
| 13 | Runner's World DE | DE | – | – | – | – | TDM-voorbehoud (§ 44b) | Valt af |
| 14 | TRAIL Magazin | DE | 7.190 YouTube | – | – | – | Geen | Valt af (A4.4: trail) |
| 15 | Aktiv Laufen | DE | – | 2 | – | – | Geen | Valt af |
| 16 | FIT for LIFE | DE (CH) | – | 0 | – | – | Geen | Valt af |
| 17 | Correr una Maratón | ES | 32.600 YouTube (vidIQ, 30-11-2026) | Ca. 120 | Ja (nov. 2026) | Ja (70–80 km) | Geen | **Voldoet** |
| 18 | Bieganie.pl | PL | 33.600 YouTube (vidIQ, 30-11-2026) | Ruim 20 | Ja (15-09-2026) | Ja (133 km) | Geen | **Voldoet** |
| 19 | Runnea | ES (DE vertaald) | 224.000 YouTube (vidIQ, 30-11-2026) | Ruim 20 | Ja (aug. 2026) | Aanwijzing | Geen | **Twijfel** |
| 20 | Jogging International | FR | Onbekend | Ca. 100–150 | Ja (22-10-2026) | Aanwijzing | Geen | **Twijfel** |
| 21 | laufen.de | DE | 150.000+ social (eigen mediadaten, ongedateerd) | 94 | Ja (20-02-2026) | Niet aangetoond | Geen | Valt af |
| 22–29 | Lopen.nl, Hardlooptips.nl, Runners' Lab, Hardlopen.nl, Loopwijzer.nl, RUN Magazin, Lauftipps.ch, U Run | NL/BE/DE/CH/FR | – | – | – | – | – | Valt af |
| – | Pilot: Doctors of Running, Road Trail Run, Runner's World (VS), The Running Channel | EN | – | – | – | – | AI-opt-out | Valt af (ongewijzigd) |
| – | Pilot: Solereview, Rnnr | EN | – | – | – | – | Blokkade (403) | Valt af (ongewijzigd) |
| – | Pilot: RunRepeat | EN | – | – | – | – | – | Valt af: labbron (A4.3) |
| – | Pilot: Ben Parkes, Sagasu Running | EN | – | – | – | – | – | Valt af: geen geschreven review (ADR-0004) |

De lagere drempel (1.000) maakt geen bron uit ronde 1 alsnog geschikt: geen enkele bron viel alleen op het bereik af. Wat wel verandert, is dat magazines meetellen (A4.5). Daardoor voldoen Runner's World NL en Hardloopnieuws.nl.

### Advies voor de startlijst (ronde 2)
**Startlijst (7 bronnen, waarvan 2 Nederlandstalig):**

| # | Bron | Taal | Bereik | Waarom |
|---|---|---|---|---|
| 1 | **Believe in the Run** | EN | 129.000 YouTube (vidIQ, 30-11-2026) | Meerdere testers per artikel, breed aanbod, al getest in de pilot |
| 2 | **WearTesters** | EN | 951.000 YouTube (vidIQ, 01-12-2026) | Grootste bereik en lange reviews, ook van Nike-hardloopschoenen |
| 3 | **Running Shoes Guru** | EN | 35.000 nieuwsbrief (eigen site; PO controleert) | Alleen hardloopschoenen, 1.300+ reviews, ook Saucony (Ride 19) |
| 4 | **Runner's World Nederland** | NL | 4.710 YouTube (vidIQ, 29-11-2026) | Het grootste Nederlandstalige aanbod (ca. 55 schoenreviews in 2 jaar), met gelopen kilometers per review en ook Puma en Saucony. **Alleen na controle van de PXR-voorwaarden** |
| 5 | **Hardloopnieuws.nl** | NL | 1.380 YouTube (vidIQ, 29-11-2026) | Nederlandstalige tests van ca. 48 schoenen en actief; vooral ASICS en Brooks, dus vooral nuttig bij de uitbreiding naar meer merken |
| 6 | **Correr una Maratón** | ES | 32.600 YouTube (vidIQ, 30-11-2026) | Lange reviews met gelopen kilometers, ook Puma, Nike en Saucony; een Europees perspectief |
| 7 | **Bieganie.pl** | PL | 33.600 YouTube (vidIQ, 30-11-2026) | Meerdere amateurtesters per schoen met gelopen kilometers; een Europees perspectief van gewone lopers |

**Reserve (als de PO de twijfel wegneemt):** RunningBE (BE: als het bereik ≥ 1.000 is en de PO 17 reviews genoeg vindt), Runnea (ES) en Jogging International (FR).

**Afweging**
- **Met 7 bronnen** krijgt een populaire schoen 3 tot 6 reviewerstemmen. Voor de merken in de MVP dragen vooral bronnen 1–4, 6 en 7 bij. Hardloopnieuws helpt vooral bij ASICS en Brooks.
- **Valt Runner's World NL af** (als PXR AI uitsluit), dan blijft er voor de MVP-merken bijna geen Nederlandstalige stem over. RunningBE is dan de beste vervanger.
- **Spaans en Pools**: onze site is Engels en Nederlands. We tonen alleen scores en een link naar de review, dus de taal van de bron hindert de lezer niet. Wel moet de opdracht uit ADR-0001 de rubric op niet-Engelse tekst toepassen. Citaten als bewijs blijven in de oorspronkelijke taal.
- **Toestemming vragen** blijft de route voor Doctors of Running, Road Trail Run en The Run Testers (optie 4 uit ADR-0003), alleen met akkoord van de PO.

### Bereikcijfers die de PO moet controleren (ronde 2)
| Bron | Getal | Waarom |
|---|---|---|
| Runner's World NL | 4.710 YouTube | vidIQ; niet bij YouTube zelf geverifieerd |
| Hardloopnieuws.nl | 1.380 YouTube | vidIQ; vlak boven de drempel, en het kanaal verloor 10 abonnees in 28 dagen |
| Correr una Maratón, Bieganie.pl, Runnea | 32.600 / 33.600 / 224.000 YouTube | vidIQ; niet bij YouTube zelf geverifieerd |
| Running Shoes Guru | 35.000 nieuwsbrief | Alleen van de eigen site, ongedateerd (al uit ronde 1) |
| RunningBE | Onbekend | YouTube-kanaal niet bij vidIQ; Instagram `running_be` en Facebook kan ik niet zelf bekijken |
| Jogging International | Onbekend | Geen kanaal of mediakit gevonden |
| laufen.de | 150.000+ social, 70.000 leden | Eigen mediadaten, ongedateerd (alleen nodig als de PO laufen.de toch wil) |

### Twijfelgevallen voor de PO
1. **Runner's World NL en de PXR-voorwaarden.** Op 01-12-2026 gaf `www.pxr.nl/voorwaarden-pxrmag` een lege reactie aan onze client. Dat heb ik niet omzeild. **Vraag**: wil de PO de pagina in een browser openen en zoeken op "AI", "kunstmatige intelligentie", "tekst- en datamining" en "scrapen"? Staat er een verbod, dan valt de bron af. Staat er niets, dan voldoet de bron.
2. **RunningBE**: ca. 17 schoenreviews gevonden (drempel 20) en bereik onbekend. **Vraag**: tellen trailreviews mee, controleert de PO het bereik op Instagram, en is 17 genoeg?
3. **Niet-doeltalen (Spaans, Pools, Frans)**: tellen bronnen buiten EN/NL/DE mee? Ze voldoen aan alle criteria, maar A4.5 geeft de voorkeur aan een NL- of DE-perspectief.
4. **Hardloopnieuws.nl**: voldoet formeel, maar de reviews zijn kort, zonder kilometers en zonder MVP-merken. Nu opnemen, of pas bij de uitbreiding naar ASICS en Brooks?
5. **Runnea**: een vergelijkingssite met affiliatelinks en een eigen lab. Mogen we alleen het deel van de testers gebruiken?
6. **Duitstalig**: geen enkele bron voldoet. laufen.de heeft 94 tests, maar nergens blijkt dat de schoen gelopen is. Navragen bij de redactie, of na de MVP opnieuw zoeken naar een Duits perspectief?

### Open punten (ronde 2)
1. **Kleine NL-, BE- en DE-blogs** heb ik zonder zoekmachine niet gevonden. Van de geprobeerde blognamen bestonden de meeste domeinen niet. Kent de PO namen (bijv. via Instagram of Strava), dan controleer ik ze op dezelfde manier.
2. **De tellingen zijn ondergrenzen.** Bij RunningBE kan een volledige telling via de sitemap (12 delen) boven de 20 uitkomen. Dat gaat verder dan "kleine schaal", dus alleen op verzoek van de PO.
3. **Opt-out-status opnieuw controleren** vóór elke extractie (zoals ronde 1, punt 4).
4. **Gesponsorde tests**: veel NL-tests (RunningBE, Hardloopnieuws, Runner's World NL) gaan over schoenen die het merk heeft geleverd. De criteria zeggen daar niets over. Voorstel: de opdracht legt "schoen geleverd door het merk" vast als metadata bij de review.
