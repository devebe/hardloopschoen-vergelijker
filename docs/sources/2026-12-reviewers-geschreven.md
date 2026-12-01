# Bronnenonderzoek: reviewers met geschreven reviews (december 2026)

_Uitgevoerd door backend op 1 december 2026, voor issue #14 (besluit A4.1). Basis: ADR-0004 (alleen geschreven reviews) en de pilot Nike Vomero 18 (PR #13)._

**Dit document is een kandidatenlijst.** De PO kiest de startlijst. Er zijn geen scores geëxtraheerd.

## Samenvatting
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

### Eerder beoordeeld in de pilot (niet opnieuw onderzocht)
| Bron | Oordeel pilot |
|---|---|
| Doctors of Running, Road Trail Run | AI-opt-out in robots.txt |
| Runner's World (VS), The Running Channel | AI-opt-out; ook niet de hoofdactiviteit |
| Solereview, Rnnr | Bot-blokkade (403) |
| RunRepeat | Labbron; geen labdata in de MVP (A4.3) |
| Ben Parkes, Sagasu Running | Geen geschreven review; video's worden gelinkt (ADR-0004) |

## Advies voor de startlijst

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

## Bereikcijfers die de PO moet controleren
| Bron | Getal | Waarom |
|---|---|---|
| Running Shoes Guru | 35.000 nieuwsbrief | Alleen van de eigen site, ongedateerd |
| RunningBE | onbekend | Niets openbaar gevonden; Instagram/YouTube niet zelf te bekijken |
| Runner's World Nederland | onbekend | Idem |
| Believe in the Run, WearTesters, TRAIL Magazin | vidIQ-cijfers | Openbare statistieken, maar niet bij YouTube zelf geverifieerd (cookiemuur). Bij twijfel kan de PO het kanaal openen |

## Open punten
1. **Uitzondering voor magazines** (zie het advies). Beslissing van de PO.
2. **PXR-voorwaarden** van Runner's World Nederland lezen voordat de bron wordt toegelaten. De link gaf op 01-12-2026 geen antwoord.
3. **Zoekmachines** waren niet bruikbaar zonder omzeiling. Een kleiner NL- of DE-blog met een eigen schoentest kan daardoor ontbreken. De PO kan namen aandragen; ik controleer ze dan op dezelfde manier.
4. **Opt-out-status kan veranderen.** Voorstel: de opdracht uit ADR-0001 controleert robots.txt en de voorwaarden opnieuw vóór elke extractie, en legt de datum vast (pilot, les 3).
5. **Lezerscijfers** (Running Shoes Guru "user score", BITR "community grade") niet gebruiken voor scores.
