# Datamodel

_Backend, 1 december 2026. Status: **voorgesteld** (ADR-0005). Bron: de besluitenlog van de datamodel-sessie (`docs/sessions/2026-12-01-besluiten.md`, V1–V12 en A1–A10). Vervangt het concept uit PR #9._

Verwijzingen tussen haakjes, zoals (A2.1), wijzen naar een besluit in de besluitenlog. "Uitwerking backend" betekent: niet door de sessie besloten, wel nodig om het model sluitend te maken. Die punten staan ook in [§12 Open punten](#12-open-punten-voor-de-po).

Dit document is technologie-neutraal. Het beschrijft logische entiteiten en velden. Typen en de engine volgen uit de stack-ADR. Waar "Postgres" staat, is dat de verwachte richting (brief: Supabase-voorstel), geen besluit.

Gerelateerd:
- [`docs/decisions/0005-datamodel.md`](decisions/0005-datamodel.md): de kernkeuzes.
- [`docs/rubric-v1.md`](rubric-v1.md): de rubric en het uitvoerschema van de extractie.

---

## 1. Uitgangspunten
- **Een schoen is een versie.** Pegasus 41 en 42 zijn twee schoenen, elk met een eigen pagina, specs en reviews (A2.1).
- **Elke waarde heeft een bron.** Objectieve specs en subjectieve scores worden per bron opgeslagen. De geldende waarde volgt uit een view, niet uit een overschreven kolom.
- **De fabrikant is leidend** voor objectieve specs (brief, databeleid). Ontbreekt een waarde, dan handmatige invoer vanaf de fabrikantpagina met bron-URL, dan een meting door een toegelaten reviewer met label, anders leeg (A3.4, A4.3, P3).
- **Subjectief is een bereik.** Fabrikant, lab en reviewers zijn drie groepen die even zwaar wegen (A4.2). Geen labdata in de MVP (A4.3).
- **Niets wordt verwijderd.** Schoenen gaan naar het archief met status "niet meer verkrijgbaar" (brief). Waarnemingen zijn append-only.
- **Alleen wegschoenen** in de startdata (A5.2, A5.4). Het model kent de ondergrond wel, voor later.

## 2. Overzicht

```mermaid
erDiagram
  brand ||--o{ shoe_model : heeft
  shoe_model ||--o{ shoe_version : "versies (Pegasus 41, 42)"
  shoe_version |o--o{ shoe_version : "predecessor_id / variant_of_id"
  shoe_version ||--o{ shoe_alias : "zoekt op"
  shoe_version ||--o{ product_code : "codes en GTIN's"
  shoe_version ||--o{ product_image : "1 per gender"
  attribute ||--o{ spec_value : definieert
  attribute ||--o{ subjective_score : definieert
  shoe_version ||--o{ spec_value : objectief
  shoe_version ||--o{ subjective_score : subjectief
  foam ||--o{ spec_value : "foam-naam (lijst)"
  source ||--o{ spec_value : levert
  source ||--o{ subjective_score : levert
  source ||--o{ review : publiceert
  source ||--o{ source_reach : bereik
  source ||--o{ source_consent : toestemming
  review ||--o{ subjective_score : onderbouwt
  review ||--o{ quote : citaten
  review ||--o{ shoe_comparison : "vergelijkingen"
  review ||--o{ review_pro_con : "pros & cons"
  shoe_version ||--o{ shoe_text : "samenvatting, pros & cons"
  raw_document ||--o{ spec_value : herkomst
  retailer ||--o{ retailer_page : verkoopt
  shoe_version ||--o{ retailer_page : "per land en gender"
  retailer_page ||--o{ availability_observation : "per run"
  shoe_version ||--o{ brand_page_check : "verkoopstatus"
  shoe_version ||--o{ msrp : "adviesprijs per land"
  country ||--o{ msrp : in
  brand ||--o{ size_chart : maattabel
  shoe_version ||--o{ likeness_result : "top 3"
```

## 3. Entiteiten

### 3.1 Catalogus

**`brand`**
| Veld | Toelichting |
|---|---|
| id, slug, name | Bijv. `nike`, "Nike". De 8 merken uit de brief; start met Puma, Nike, Saucony (A1) |
| website | Hoofddomein |
| country_sites | Land → basis-URL (bijv. NL → `nike.com/nl/`) |
| wave | 1 (start) / 2 / reserve. Puma, Nike, Saucony = 1; On = reserve (A1) |

**`shoe_model`**: de familie over versies heen.
| Veld | Toelichting |
|---|---|
| id, brand_id, slug, name | Bijv. "Vomero". Vomero Plus en Vomero Premium zijn **eigen modellen**, geen varianten (A2.4) |

**`shoe_version`**: de "schoen" van de site. Detailpagina, likeness en vergelijking werken hierop (A2.1).
| Veld | Toelichting |
|---|---|
| id, model_id, slug | Slug bijv. `nike-vomero-18` |
| version_label | "18", "42". Leeg als het merk geen nummer gebruikt |
| display_name | "Nike Vomero 18" |
| release_year | Optioneel |
| genders | Set: `heren`, `dames`. Eén pagina met toggle als beide (A2.6). Een damesmodel met een andere leest of foam wordt een eigen `shoe_version` (A2.6) |
| predecessor_id | De vorige versie (Vomero 17). Voor "wat is nieuw" (A2.2, A2.9). Leeg als de voorganger niet in de database staat |
| variant_of_id, variant_kind | Basisversie en soort: `gtx` of `trail` (A2.4). Wide is **geen** variant maar een breedte-optie (A2.4, A3.2) |
| origin | `catalogus` (wij) of `gebruiker` (later, A10). Gebruikersschoenen zijn niet zoekbaar, geen kandidaat in de likeness en hebben geen publieke pagina |
| sales_status_override | Leeg, `verkrijgbaar` of `niet_meer_verkrijgbaar`, met reden en datum. Handmatige override (A8.3) |
| search_vector | Afgeleid, zie §6 |

**`product_code`**: fabrikantcodes en GTIN's als lijst op de versie, in plaats van een colorway-entiteit (A2.3).
| Veld | Toelichting |
|---|---|
| version_id, code, kind | `style` (bijv. HM6803), `sku` (HM6803-005), `gtin` |
| gender | Nike heeft aparte codes per gender (HM6803 heren, HM6804 dames) |
| source_url, observed_at | Waar de code is gevonden |

Doel: aanbiederpagina's matchen op code of GTIN. Colorways met eigen foto's volgen na de MVP (A2.3).

**`product_image`**: één productfoto van de merkwebsite (A2.3, brief).
| Veld | Toelichting |
|---|---|
| version_id, gender | Hooguit één per gender, omdat de toggle ook de foto wisselt (A2.6). Uitwerking backend, zie open punt P13 |
| url, source_url, fetched_at | We linken of cachen de foto; de keuze volgt uit de stack-ADR |

**`shoe_alias`**: extra zoektermen.
| Veld | Toelichting |
|---|---|
| version_id, alias, kind | `afkorting` ("Peg 42"), `oude_naam` ("Air Zoom Pegasus 42"), `regio`, `typfout` |

**`foam`**: redactionele lijst van foam-namen met hun type (A3.2).
| Veld | Toelichting |
|---|---|
| id, brand_id, name | Marketingnaam: ZoomX, ReactX, NITROFOAM, PWRRUN+ |
| foam_type | `eva`, `tpu`, `peba`, `supercritical_eva`, `blend`, `onbekend` (A3.2) |
| type_source_url, decided_at | Waarop de redactionele mapping steunt |

Een schoen kan meerdere foams hebben (Vomero 18: ZoomX bovenop ReactX). Het type staat per foam, niet per schoen. De site toont per foam de naam en het type.

### 3.2 Kenmerken

**`attribute`**: definitietabel. Een kenmerk toevoegen vraagt geen schemawijziging.
| Veld | Toelichting |
|---|---|
| key | Bijv. `drop_mm`, `cushioning` |
| kind | `objectief` of `subjectief` |
| value_type | `number`, `enum`, `enum_set`, `bool`, `ref_list` (lijst van foams) |
| unit, allowed_values | Bijv. `mm`; of de enum-waarden |
| per_gender | Ja voor gewicht, maatbereik |
| plausible_min / plausible_max | Voor de datakwaliteitscheck |
| required | Verplicht voor publicatie van een schoen |
| rubric_version | Alleen subjectief: `rubric-v1` |

Labels en jargonuitleg in EN/NL zijn van UX (A9.1). Het datamodel kent alleen de `key`.

#### Objectieve kenmerken (A3.2, A3.3, A5.1)
| key | Type, waarden | Gender | Plausibel | Verplicht | Opmerking |
|---|---|---|---|---|---|
| `stack_heel_mm` | getal, mm | – | 15–50 | nee | Nike publiceert geen stack: vulling met een reviewermeting, gelabeld (P3) |
| `stack_forefoot_mm` | getal, mm | – | 8–45 | nee | |
| `drop_mm` | getal, mm | – | 0–15 | ja | Ontbreekt de fabrikantwaarde, dan hiel − voorvoet, gelabeld als schatting (A3.2) |
| `weight_g` | getal, g + referentiemaat, -systeem, -gender | ja | 120–450 | ja | Zie §9 |
| `foam` | lijst van `foam`-id's | – | ≥ 1 | ja | Naam en type apart (A3.2) |
| `upper_material` | enum: `engineered_mesh`, `knit`, `woven`, `overig` | – | – | nee | |
| `surface` | enum: `weg`, `trail`, `hybride` | – | – | ja | MVP alleen `weg` (A5.2, A5.4) |
| `support_type` | enum: `neutraal`, `stabiliteit` | – | – | ja | (A5.3) |
| `plate` | enum: `geen`, `nylon_tpu`, `carbon` | – | – | ja | |
| `rocker` | bool | – | – | nee | |
| `outsole_coverage` | enum: `volledig`, `zones`, `minimaal` | – | – | nee | |
| `width_options` | set: `normaal`, `wide`, `extra_wide` | – | – | nee | Wide = breedte-optie (A2.4) |
| `size_range` | EU-min en -max | ja | – | nee | Voor de toggle (A2.6) |
| `claimed_lifespan_km` | getal, km | – | 200–1500 | nee | Optioneel (A3.2) |
| `usage` | set: `rustig_dagelijks`, `lange_duurloop`, `herstel`, `tempo`, `wedstrijd` | – | ≥ 1 waarde | ja | Een set, geen categorie (A3.3, A5.1). Bron: zie open punt P4 |
| `fit_length` | enum: `klein`, `normaal`, `groot` | – | – | nee | Maatadvies uit reviewer-consensus, geen score (A3.2). Zie §5.4 |

#### Subjectieve kenmerken (A3.1)
Schaal 1–10, gehele getallen, als bereik. Definities en ankers in de rubric.
| key | Naam (NL) | Opmerking |
|---|---|---|
| `cushioning` | Demping | Hoeveel bescherming |
| `responsiveness` | Responsiviteit | Op de site "Responsiviteit (energieteruggave)" (A6.4) |
| `softness` | Zachtheid | Hoe het indrukt; los van demping |
| `stability` | Stabiliteit (gevoel) | Gevoel; steuntype is objectief (A3.1, A5.3) |
| `outsole_durability` | Zoolduurzaamheid | Alleen bewijs uit ervaring of meting (A3.1) |
| `forefoot_width` | Breedte voorvoet | |
| `transition` | Afwikkeling | |

Alleen als pro/con, geen kenmerk: grip, ademend vermogen, tongdikte, hielslip, gewichtsbeleving, prijs-kwaliteit (A3.1).

**`spec_value`**: één objectieve waarde van één bron.
| Veld | Toelichting |
|---|---|
| version_id, attribute_key, gender | Gender alleen bij `per_gender` |
| value_num / value_enum / value_set / foam_ids | Eén ervan gevuld |
| ref_size, ref_size_system, ref_gender | Alleen bij gewicht, bijv. 44 / EU / heren |
| source_id, source_url | Verplicht. Bijv. de Nike-pagina |
| entry_method | `parser`, `handmatig` (vanaf de fabrikantpagina, A3.4), `berekend` (drop), `reviewer_meting` (gemeten door een toegelaten reviewer, met bron-URL en citaat, P3), `gebruiker` (later, A10) |
| is_estimate | Ja bij berekende drop |
| raw_document_id | Herkomst bij `parser` |
| observed_at, superseded_at | Historie: een nieuwe waarde sluit de oude af |

**`subjective_score`**: één bereik van één bron voor één kenmerk. Dit is ook het uitvoerschema van de extractie (ADR-0001, rubric v1).
| Veld | Toelichting |
|---|---|
| version_id, attribute_key | |
| source_id, review_id | Review leeg bij een fabrikantlabel |
| score_min, score_max | 1–10, gehele getallen; `score_max − score_min ≤ 2`, dus hooguit 3 waarden (A3.1; interpretatie, zie P1) |
| evidence_kind | `ervaring`, `meting`, `verwachting`. Voor `outsole_durability` alleen ervaring of meting (A3.1) |
| quote_ids | Eén of meer citaten als bewijs, elk max. één zin (ADR-0004, A9.3) |
| flags | `tegenspraak_in_bron` (testers verschillen), `uitschieter` (zie §5.2) |
| status | `voorgesteld`, `goedgekeurd`, `afgewezen` (ADR-0001). Alleen `goedgekeurd` gaat live |
| rubric_version, extracted_by | `rubric-v1`; `claude-code`, `parser` (fabrikantlabel), `handmatig`, later `llm-job` |
| proposed_at, decided_at | |

Vervallen t.o.v. het concept: `evidence_timestamp` en `transcript_allowed` (ADR-0004).

### 3.3 Bronnen en reviews

**`source`**: wie een waarde levert. Toetsing per site of kanaal, niet per persoon (pilotles 16).
| Veld | Toelichting |
|---|---|
| id, type | `fabrikant`, `lab`, `reviewer`, `aanbieder` |
| name, url, languages | Bijv. Bieganie.pl, `pl` |
| reviewer_kind | `reviewsite`, `magazine`, `video_only`. Magazines tellen als reviewer (A4.5). Video-only wordt gelinkt, niet gescoord (V10) |
| written_reviews_count, written_reviews_checked_at | ≥ 20 (A4.6) |
| last_active_at | Actief in de afgelopen 12 maanden (A4.6) |
| main_activity_ok | Schoenreviews als hoofdactiviteit, of magazine met waarde (A4.5) |
| tdm_opt_out, opt_out_checked_at, opt_out_how | Opt-out per bron blijft (ADR-0004). Bijv. "robots.txt: ClaudeBot Disallow" |
| admitted, admitted_at | Op de startlijst (A4.8). Afgeleid van de criteria, met besluit van de PO |

**`source_reach`**: bereik met bron en datum (A4.1, A4.8, V12).
| Veld | Toelichting |
|---|---|
| source_id, platform | `youtube`, `instagram`, `nieuwsbrief`, `site` |
| count, measured_at, measured_via | Via `vidiq`, `eigen_site`, `handmatig` (A4.8) |

De toelatingsregel gebruikt het **grootste kanaal**: ≥ 1.000 (A4.6).

**`source_consent`**: toestemming per bron (A4.9).
| Veld | Toelichting |
|---|---|
| source_id, status | `gevraagd`, `ja`, `nee` |
| requested_at, answered_at | Bijv. 2026-12-01 (A4.10) |
| scope | Vrije tekst, bijv. "scores en citaten van één zin" |

Niet opgeslagen: de e-mail zelf (A4.9; de repo is openbaar). Bij `ja` vervalt de opt-out voor ons (A4.9).

**`review`**: een gevonden review. Dit is ook de lijst "te beoordelen" (ADR-0001).
| Veld | Toelichting |
|---|---|
| id, source_id, version_id | Version leeg tot gematcht |
| url, kind, lang | `artikel` of `video`. Alleen `artikel` wordt gescoord (ADR-0004) |
| title, published_at | |
| content_hash | Voorkomt dubbel werk (interpretation-job §2) |
| queue_status | `te_beoordelen`, `voorgesteld`, `verwerkt`, `niet_relevant`, `fout` |
| self_tested | De schoen zelf gelopen (A4.6). Nee = geen scores |
| tester_count | Meerdere testers = één stem (A4.2) |
| related_video_url | De video bij het artikel, om te linken (ADR-0004) |

Een review is **scorebaar** als: `kind = artikel`, `self_tested = ja`, de bron is toegelaten, en de bron heeft geen opt-out of heeft toestemming gegeven.

**`quote`**: een citaat van max. één zin (A9.3, ADR-0004).
| Veld | Toelichting |
|---|---|
| review_id, text, lang | Origineel, bijv. `es` |
| translation_en, translation_nl | Leeg als de taal gelijk is. Voorgesteld bij de extractie, samen met de score goedgekeurd (A9.3) |
| evidence_url | Met tekstfragment (`#:~:text=`) waar mogelijk |
| purpose | `bewijs` (bij een score, vergelijking of pro/con) of `uitgelicht` (het korte citaat per reviewer op de detailpagina, brief) |
| status | Zoals bij scores |

**`shoe_comparison`**: een vergelijking die een reviewer zelf maakt, als eigen item (A6.5).
| Veld | Toelichting |
|---|---|
| review_id, version_a_id | De schoen van de review |
| version_b_id, other_shoe_text | B uit onze database; anders de naam als tekst tot B er is |
| relation | `lijkt_op`, `zachter`, `harder`, `meer_demping`, `minder_demping`, `responsiever`, `minder_responsief`, `stabieler`, `minder_stabiel`, `lichter`, `zwaarder`, `soepeler_afwikkeling`, `ruimer`, `smaller` (A over B) |
| attribute_key | Bij een relatie per kenmerk; leeg bij `lijkt_op` |
| quote_id | Citaat en URL (A6.5) |
| material_only | "Zelfde foam" is een materiaalvergelijking, geen gevoel: niet gebruiken voor kalibratie (pilot, §3) |
| status | Goedkeuring door de PO (A6.5) |

**`review_pro_con`** en **`shoe_text`**: teksten in EN en NL (A9.1, A9.2).
| Entiteit | Velden | Toelichting |
|---|---|---|
| `review_pro_con` | review_id, kind (`pro`/`con`), text_en, text_nl, quote_id, status | Per review voorgesteld bij de extractie (A9.1). Ook de "alleen pro/con"-punten (A3.1) en een verwachting over zoolduurzaamheid komen hier |
| `shoe_text` | version_id, kind (`samenvatting`, `pro`, `con`), position, text_en, text_nl, based_on (review-id's), status | Samenvatting van 4 regels (A9.2). Pros & cons van de schoen: zie P6 |

EN en NL staan in één regel, zodat de PO **beide tegelijk** goedkeurt (A9.1). Geen fabrikanttekst (A9.2).

### 3.4 Beschikbaarheid, prijs en status

**`country`**: `code`, `currency`, `active`. NL, BE, DE actief; FR en ES later (A7.1).

**`retailer`** en **`retailer_page`**: aanbieders worden onderzocht (issue #16, A8.2). Het model ondersteunt ze al.
| Entiteit | Velden | Toelichting |
|---|---|---|
| `retailer` | id, name, website, is_brand_store, countries, availability_method (`jsonld`, `microdata`, `handmatig`) | De merkwinkel is aanbieder 1 per land (brief). Geen affiliatelinks (A8.2) |
| `retailer_page` | retailer_id, version_id, country, gender, url, matched_via (`code`, `gtin`, `handmatig`), active | Een pagina per land en gender (Nike: aparte pagina's per gender, A2.6) |

**`availability_observation`**: één regel per pagina per run, append-only.
| Veld | Toelichting |
|---|---|
| retailer_page_id, run_id, checked_at | |
| http_status, schema_availability | Ruwe waarde, bijv. `https://schema.org/InStock` |
| in_stock | Ja als minstens één maat of kleur `InStock`, `LimitedAvailability` of `OnlineOnly` is (A8.1). `PreOrder`, `BackOrder`, `OutOfStock`, `SoldOut`, `Discontinued` = nee. Onleesbaar = onbekend |
| raw_document_id | Herkomst |

**`brand_page_check`**: voor de verkoopstatus (A8.3).
| Veld | Toelichting |
|---|---|
| version_id, country, gender, url, run_id, checked_at | De productpagina van het merk |
| result | `ok`, `weg` (404/410, of doorverwijzing naar een overzicht), `fout` (5xx, time-out, blokkade) |

**`msrp`**: adviesprijs van het merk per land (brief).
| Veld | Toelichting |
|---|---|
| version_id, country, gender (optioneel), amount, currency | De **oorspronkelijke** prijs, niet de actieprijs (Nike `initialPrice`, Saucony "was"-prijs) |
| source_url, observed_at, superseded_at | Historie |

### 3.5 Pijplijn en afgeleiden

| Entiteit | Velden | Toelichting |
|---|---|---|
| `scrape_run` | id, kind (`specs`, `availability`, `reviews`), started_at, finished_at, status, per-bron-log | Eén per dagelijkse run. Nodig voor "3 runs achter elkaar" (A8.3) |
| `raw_document` | id, source_id, url, fetched_at, http_status, content_hash, parser_name, parser_version, extracted_json, storage_ref | Stap 1 van de pijplijn. Volledige HTML alleen bij een nieuwe hash |
| `size_chart` | brand_id, gender, eu, uk, us, foot_length_mm | Maatconversie en gewicht (A7.2, §9) |
| `manufacturer_label_map` | brand_id, attribute_key, label, score_min, score_max, status | Fabrikantlabel naar schaal, bijv. Nike "Demping: Maximaal" → 9. Goedkeuring PO (P5) |
| `likeness_config` | version (`likeness-v0`), gewichten, bereiken R, drempels | Vast en geversioneerd (A6.1) |
| `likeness_result` | version_id, candidate_id, rank, score, coverage, explanation_en, explanation_nl, config_version, computed_at | Opgeslagen na elke datarun, zie §8 |

## 4. Relaties en regels per schoen
- **Voorganger** (`predecessor_id`): alleen voor de tabel "wat is nieuw" (A2.2, A2.9). Valt uit de top 3 (A2.7).
- **Variant** (`variant_of_id`): GTX en Trail zijn eigen schoenen. GTX doet mee in de likeness, met een eigen uitlegzin (A2.5). Trail komt na de MVP (A5.2).
- **Eigen model**: Plus en Premium zijn een apart `shoe_model` (A2.4). Ze doen gewoon mee in de likeness.
- **Heren/dames**: één `shoe_version`. Gewicht, maatbereik, foto, beschikbaarheid en eventueel prijs zijn per gender opgeslagen (A2.6, A8.1).
- **Breedte**: `width_options` op de versie. Een aparte "breed"-pagina van het merk (Nike "Vomero 18 (straat, breed)") is een `retailer_page` van dezelfde versie (A2.4).

## 5. Views (geldende waarden)

### 5.1 `current_spec`: geldende objectieve waarde
Per versie, kenmerk en (waar nodig) gender:
1. Alleen niet-afgesloten waarden (`superseded_at` leeg).
2. Prioriteit: fabrikant (`parser` of `handmatig`) > berekend (`is_estimate`) > `reviewer_meting` (gelabeld "gemeten door {reviewer}", P3) > lab (niet in de MVP, A4.3).
3. Binnen de fabrikant: de nieuwste `observed_at`. Publiceert de fabrikant later zelf, dan wint de parserwaarde (A3.4).
4. `gebruiker` telt alleen voor schoenen met `origin = gebruiker`.

Uitvoer: waarde, bron-URL, `is_estimate`, `observed_at`.

### 5.2 `subjective_consensus`: geldend bereik
Per versie en kenmerk, alleen `goedgekeurd` (A4.2, V3):
1. **Stem per bron.** Elke bron heeft één bereik. Meerdere testers in één artikel = één stem (A4.2).
2. **Groepen.** `fabrikant`, `lab`, `reviewers`. Per groep het midden: het gemiddelde van de middens van de bronnen in die groep.
3. **Punt voor de likeness.** Het gemiddelde van de groepsmiddens. De groepen wegen even zwaar (A4.2).
4. **Weergave.** `source_count` = aantal bronnen.
   - 1 bron: de waarde van die bron, met "gebaseerd op 1 bron" (A4.2). Hoe het bereik van die ene bron getoond wordt: P2.
   - ≥ 2 bronnen: een bereik van de laagste `score_min` tot de hoogste `score_max`. Tegenspraak blijft zo zichtbaar (V3).
5. **Uitschieter** (uitwerking backend, P10). Vanaf 3 reviewers: een reviewer waarvan het midden ≥ 3 punten afwijkt van het gemiddelde midden van de andere reviewers. Bij 2 reviewers met ≥ 3 punten verschil: `tegenspraak`. Beide gaan als markering naar de PO (V3, ADR-0004). De waarde telt wel mee.

Voorbeeld (pilotwaarden, nog **niet** goedgekeurd): demping BITR 9–10 (midden 9,5), WT 8–9 (8,5); fabrikant Nike "Maximaal" → 9. Reviewersgroep 9,0; fabrikantgroep 9,0; punt 9,0. Weergave: 8–10, 3 bronnen.

### 5.3 `availability_current`: beschikbaarheid per versie, land en gender
1. Per `retailer_page`: de laatste waarneming.
2. **Zeker te koop** = `in_stock = ja` en `checked_at` ≤ 48 uur geleden (A8.1).
3. Per versie × land × gender:
   - `op_voorraad`: minstens één aanbieder zeker te koop. Met de lijst van die aanbieders (merkwinkel eerst).
   - `nu_niet_op_voorraad`: verse waarnemingen, maar nergens op voorraad (A8.3).
   - `onbekend`: geen waarneming van ≤ 48 uur.
4. Breedte- en kleurvarianten tellen mee: één maat of kleur op voorraad is genoeg (A8.1).

### 5.4 `fit_length_consensus`: maatadvies
Uit goedgekeurde reviewer-uitspraken `klein` / `normaal` / `groot` (A3.2). Voorstel: de meerderheid; bij gelijke stand "wisselend" (P12). Toon het aantal reviewers.

### 5.5 `sales_status`: verkoopstatus per versie
- `niet_meer_verkrijgbaar` als de merkpagina in **alle actieve landen** (en voor alle genders van de versie) `weg` is, in **3 dagelijkse runs achter elkaar** (A8.3).
- Een `fout` telt niet als `weg` en onderbreekt de reeks (uitwerking backend: liever een dag later archiveren dan te vroeg).
- Anders `verkrijgbaar`, ook als er nergens voorraad is (A8.3). Komt de pagina terug, dan weer `verkrijgbaar`.
- `sales_status_override` wint altijd (A8.3).

Er is geen status "beperkt" of "aangekondigd" (die stonden in het concept). Zie P11.

## 6. Zoeken
Zoeken gebeurt in de database (afspraak PO). Voorstel: Postgres full-text plus trigram; de engine volgt uit de stack-ADR.

| Veld | Gewicht | Voorbeeld |
|---|---|---|
| model + version_label, display_name | A | "vomero 18" |
| brand.name | B | "nike" |
| shoe_alias.alias | B | "peg 42" |
| product_code (style) | C | "hm6803" |
| model + label zonder spatie | C | "vomero18" |

- Configuratie `simple`: merk- en modelnamen zijn niet taalgebonden; geen NL/EN-stemming.
- Trigram-similariteit vangt tikfouten op ("vomoro").
- Gearchiveerde versies blijven vindbaar, maar komen lager in de ranking (brief: archief).
- Niet vindbaar: `origin = gebruiker` (A10) en versies die nog niet gepubliceerd zijn (verplichte velden ontbreken).
- Zoekresultaat (contract): slug, display_name, merk, foto, verkoopstatus.

## 7. Wat is nieuw (A2.9)
Alleen als `predecessor_id` gevuld is en de voorganger in de database staat. Tabel met de geldende waarden (§5.1) van beide versies voor: stack hiel, stack voorvoet, drop, gewicht (heren-EU 42, §9), foam (namen en types), plaat. Verschilzinnen uit vaste patronen in EN en NL (A9.1), bijv. "+6 mm stack (hiel)". Reviewer-scores van de voorganger volgen na de MVP (A2.9).

## 8. Likeness v0

### 8.1 Kandidaten
Voor schoen A zijn kandidaten alle versies B met:
- `origin = catalogus`, `surface = weg` (A5.2, A5.4);
- B ≠ A, en B hoort niet bij hetzelfde `shoe_model` als A: geen voorganger, opvolger of andere versie (A2.7, P8). **Uitzondering**: een GTX-variant van A (of A zelf als variant van B) doet wel mee (A2.5);
- B heeft `sales_status = verkrijgbaar`: geen gearchiveerde schoenen als alternatief (P7); geen filter per land in v0;
- dekking ≥ 70% (A6.1).

Stabiliteit is geen filter (A5.3).

### 8.2 Gewichten en similariteit (A6.1, A6.2)
| Kenmerk | w | Waarde | Similariteit sim |
|---|---|---|---|
| Demping | 15 | consensuspunt (§5.2) | 1 − \|Δ\| / 10 |
| Zachtheid | 10 | consensuspunt | 1 − \|Δ\| / 10 |
| Responsiviteit | 15 | consensuspunt | 1 − \|Δ\| / 10 |
| Drop | 10 | mm | 1 − \|Δ\| / 12 |
| Gewicht | 15 | g, heren-EU 42 (§9) | 1 − \|Δ\| / 120 |
| Stack hiel | 10 | mm | 1 − \|Δ\| / 20 |
| Stabiliteit | 10 | score + steuntype (A5.3) | 0,5 × (1 − \|Δ\| / 10) + 0,5 × (steuntype gelijk ? 1 : 0). Ontbreekt de score, dan alleen het steuntype (P9) |
| Gebruik | 10 | set (A5.1) | overlap: \|A ∩ B\| / \|A ∪ B\| |
| Plaat | 5 | geen = 0, nylon-TPU = 0,5, carbon = 1 | 1 − \|Δ\| |
| **Totaal** | **100** | | |

- sim wordt begrensd op 0 tot 1.
- De bereiken R (10, 12 mm, 120 g, 20 mm) zijn vast, niet afhankelijk van de dataset. Zo blijft een score stabiel als er schoenen bijkomen. Ze staan in `likeness_config`.
- Niet in de berekening, wel in de vergelijkingstabel: afwikkeling, breedte voorvoet, zoolduurzaamheid, foam, upper (A6.2).
- Alleen goedgekeurde scores tellen (ADR-0001).

### 8.3 Rekenregels
1. **Ontbrekend.** Ontbreekt een kenmerk bij A of B, dan valt het weg.
2. **Dekking** = de som van de gewichten van de aanwezige kenmerken. Onder 70: geen alternatief (A6.1).
3. **Score** = Σ w·sim / dekking, afgerond op hele procenten.
4. **Top 3**: de 3 hoogste scores. Bij gelijke score: hogere dekking, dan slug (deterministisch).
5. **Uitlegzin** "{score}% gelijk: {overeenkomsten}, {verschillen}" (A6.1), uit vaste patronen in EN en NL (A9.1):
   - **Overeenkomsten**: max. 2 kenmerken met sim ≥ 0,95, hoogste gewicht eerst. sim = 1 → "zelfde", anders "vergelijkbare".
   - **Verschillen**: max. 2 kenmerken met het grootste verlies w·(1 − sim), alleen als hun aandeel in het totale verlies ≥ 15% is. Met richting (B ten opzichte van A) en intensiteit: \|Δ\|/R ≤ 0,20 → "iets", anders "duidelijk". Bij gebruik: "ook voor {waarde}" of "niet voor {waarde}".
   - **Ontbrekend**: een kenmerk dat wegviel, wordt benoemd: "Stack (hiel) nog onbekend."
   - **GTX**: is B een GTX-variant van A (of andersom), dan begint de zin met "zelfde schoen met waterdichte upper" (A2.5).
6. **Wanneer**: na elke datarun en na elke goedkeuring van scores, voor alle schoenen opnieuw. De uitkomst wordt opgeslagen in `likeness_result`, zodat pagina's vooraf gerenderd kunnen worden.
7. **Kalibratie**: de gewichten worden bijgesteld tot de top 3 aansluit bij de goedgekeurde `shoe_comparison`-items (A6.3, A6.5). Geen subjectieve beoordeling door de PO (A6.3). Elke bijstelling is een nieuwe `likeness_config`-versie via een PR.

### 8.4 Uitgewerkt voorbeeld
Illustratieve waarden. A lijkt op de pilotdata van de Vomero 18; B is verzonnen. Geen echte uitkomst.

| Kenmerk | A | B | sim | w | w·sim | verlies |
|---|---|---|---|---|---|---|
| Demping | 9,0 | 8,0 | 0,900 | 15 | 13,500 | 1,500 |
| Zachtheid | 6,5 | 8,0 | 0,850 | 10 | 8,500 | 1,500 |
| Responsiviteit | 5,5 | 6,0 | 0,950 | 15 | 14,250 | 0,750 |
| Drop | 10 mm | 10 mm | 1,000 | 10 | 10,000 | 0 |
| Gewicht (heren-EU 42) | ≈ 295,75 g (§9) | 280 g | 0,869 | 15 | 13,031 | 1,969 |
| Stack hiel | _ontbreekt_ | 40 mm | – | (10) | – | – |
| Stabiliteit | 6,5, neutraal | 5,0, neutraal | 0,925 | 10 | 9,250 | 0,750 |
| Gebruik | rustig, lang, herstel | rustig, lang | 0,667 | 10 | 6,667 | 3,333 |
| Plaat | geen | geen | 1,000 | 5 | 5,000 | 0 |
| **Totaal** | | | | **90** | **80,198** | **9,802** |

- Dekking 90 ≥ 70: B is een kandidaat.
- Score: 80,198 / 90 = 0,891 → **89%**.
- Overeenkomsten (sim ≥ 0,95, hoogste gewicht): responsiviteit (15, 0,95 → "vergelijkbare"), drop (10, 1,0 → "zelfde").
- Verschillen (aandeel ≥ 15%): gebruik 3,333 / 9,802 = 34% ("niet voor herstel"), gewicht 1,969 / 9,802 = 20% (B 15,75 g lichter; 15,75 / 120 = 0,13 ≤ 0,20 → "iets lichter"). Demping en zachtheid (15,3%) vallen buiten de max. 2.
- Ontbrekend: stack hiel.

Uitleg NL: **"89% gelijk: vergelijkbare responsiviteit en zelfde drop, maar iets lichter en niet voor herstel. Stack (hiel) nog onbekend."**
Uitleg EN: **"89% alike: similar responsiveness and same drop, but slightly lighter and not for recovery runs. Heel stack not yet known."**

## 9. Gewicht per maat (A7.2, brief)
- **Opslag**: alleen de opgegeven fabrikantwaarde, met referentiemaat, -systeem en -gender. Bijv. Vomero 18: 325 g, EU 44, heren; 263 g, EU 39, dames (pilot).
- **Intern**: voetlengte in mm via `size_chart` per merk en gender. EU, US en UK rekenen per merk anders om (A7.2).
- **Interpolatie** (`weight-interp-v1`): `w(s) = w_ref × (1 + c × (L(s) − L_ref))`, met `c = 0,006` per mm (≈ 4% per hele EU-maat). `c` staat in config en wordt gekalibreerd op merken die meerdere maten publiceren. Controle uit de pilot: BITR woog 332 g in US M10,5 tegen Nike 325 g in US M10; dat past.
- **Afronden** op 5 g in de UI, met "≈". De likeness rekent onafgerond.
- **Berekend bij het lezen**, niet opgeslagen. Het contract levert `{ grams, estimated, method, basedOn: { size, system, gender } }`. In de referentiemaat: `estimated = false`.
- **Vergelijken** altijd op heren-EU 42 (A7.2). Een dames-referentie wordt via voetlengte omgerekend, gelabeld als schatting. Een herenwaarde heeft voorrang.
- **UI**: standaard EU-maat, US/UK als optie (A7.2). De toggle heren/dames wisselt de waarde (A3.5).

Voorbeeld (§8.4, illustratieve maattabel): L(EU 44, heren) = 280 mm, L(EU 42, heren) = 265 mm. 325 × (1 + 0,006 × (265 − 280)) = 325 × 0,91 = 295,75 g → UI "≈ 295 g".

## 10. Datakwaliteitschecks (na elke run)
- Verplichte velden aanwezig (`attribute.required`). Een versie zonder verplichte velden wordt niet gepubliceerd.
- Waarden binnen `plausible_min`–`plausible_max` (bijv. drop 0–15 mm).
- Drop ≈ hiel − voorvoet als alle drie bekend zijn (afwijking > 1 mm = waarschuwing).
- Elke `spec_value` en `subjective_score` heeft een bron; elke gepubliceerde score is `goedgekeurd` en heeft een citaat.
- `score_max − score_min ≤ 2`; `outsole_durability` alleen met `ervaring` of `meting`.
- Elke foam heeft een type (eventueel `onbekend`).
- Een parser die een verwacht veld niet meer vindt, faalt hard per bron (structuurwijziging) en logt dat.
- QA toetst deze checks.

## 11. Datacontract (logisch)
De gedeelde schemadefinitie voor de frontend volgt na de stack-ADR. Wijzigingen gaan via de PM. Logisch levert de backend:
- **ShoeSummary** (zoeken, kaarten): slug, display_name, brand, image, sales_status.
- **ShoeDetail**: samenvattingscijfers (demping, responsiviteit, drop, gewicht ≈ in jouw maat, labels ondergrond en gebruik; A3.5), alle specs met bron en schattingslabel, subjectieve bereiken met `source_count`, reviewers met uitgelicht citaat (origineel + taal + vertaling) en links (artikel, video), samenvatting en pros & cons in EN/NL, maatadvies, breedte-opties, beschikbaarheid per land en gender, adviesprijs per land, "wat is nieuw", top 3 met uitleg.
- **ComparisonRow**: dezelfde kenmerken naast elkaar, ook de kenmerken buiten de likeness (A6.2).
- **Eigen schoen** (A10): de frontend bewaart alleen de slug in de browser en haalt de schoen op als ShoeDetail, ook uit het archief.

## 12. Besloten punten (na de sessie, 1 december)
Deze punten dekte de besluitenlog niet. Ze zijn besloten door de PO (P3, P6, P7, P8) of door de PM als detail binnen de sessiebesluiten (overige). Vastgelegd in de besluitenlog als D1–D14.

| # | Punt | Besluit | Door |
|---|---|---|---|
| P1 | "Per bron max. 3 punten breed" (A3.1) | **3 waarden**: `max − min ≤ 2` (bijv. 6–8) | PM |
| P2 | Weergave bij 1 bron (A4.2) | **Het bereik van die bron**, met "gebaseerd op 1 bron" | PM |
| P3 | Objectieve waarden gemeten door reviewers als de fabrikant niets publiceert (bijv. Nike-stack; BITR mat 46/36) | **Toegestaan als vulling, met label** ("gemeten door {reviewer}"). Volgorde: fabrikant → handmatig vanaf de fabrikantpagina → meting door een toegelaten reviewer. De fabrikant overschrijft zodra die publiceert. Geen labdata (A4.3 blijft). `entry_method = reviewer_meting`, met bron, URL en citaat | PO |
| P4 | Wie bepaalt de set `usage` | **Fabrikantcategorie + wat ≥ 2 reviewers zeggen**, voorgesteld bij de extractie, goedgekeurd door de PO | PM |
| P5 | Mapping van fabrikantlabels naar de schaal | **Een tabel per merk**, eenmalig voorgelegd aan de PO bij de eerste extractie | PM |
| P6 | Pros & cons: per reviewer of per schoen | **Eén lijst per schoen** (max. 3 + 3), met de bronnen erbij. Per review voorgesteld als bewijs, samen met de samenvatting goedgekeurd | PO |
| P7 | Gearchiveerde schoenen in de top 3 | **Nee**: alleen `verkrijgbaar` als alternatief; het archief blijft vergelijkbaar via "eigen schoen" (A10). Geen filter per land in v0. Na de MVP: idee van de PO om gearchiveerde schoenen tweedehands te helpen vinden | PO |
| P8 | Andere versies van hetzelfde model in de top 3 | **Alle versies van hetzelfde `shoe_model` uitsluiten** (ouder én nieuwer): de top 3 toont echte alternatieven. Uitzondering: een GTX-variant van de schoen zelf blijft toegestaan (A2.5) | PO |
| P9 | Stabiliteit binnen gewicht 10 | **50/50** score en steuntype (§8.2); bijstellen bij de kalibratie | PM |
| P10 | Uitschieterregel (V3) | **Vanaf 3 reviewers**: ≥ 3 punten van de rest = uitschieter; bij 2 reviewers alleen "tegenspraak" | PM |
| P11 | Status "aangekondigd" | **Niet in de MVP** | PM |
| P12 | Maatadvies bij gelijke stand | **Meerderheid; anders "wisselend"** | PM |
| P13 | Foto per versie of per gender | **Eén per gender** (volgt de toggle), anders één per versie | PM |
| P14 | Vertaling van citaten | **Ja**: vertaling zodra de taal van het citaat afwijkt van de paginataal | PM |
