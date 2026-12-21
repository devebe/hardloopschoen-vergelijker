# Schermspec: Hoe we werken

_UX, 1 december 2026 (bijgewerkt na D28, D30, D32). Status: **voorgesteld**. Issue #30. URL: `/nl/over`, `/en/about` (D25, [IA §3](../information-architecture.md)). Mock: [`mockups/about.html`](../mockups/about.html) (NL en EN en licht/donker, te wisselen in de mockbalk)._

Bronnen voor de inhoud: brief (MVP 8, databeleid), ADR-0001 (AI stelt voor, mens keurt goed), ADR-0004 (alleen geschreven reviews), data-model §5, §8, §9, besluiten A4.6, A4.8, A4.9, A6, A7.2, A8.1, A9.1–A9.3, D3, D19, D22, D25, D28, D30, D32, en [jargon.md](../jargon.md).

**Wat is er veranderd**
- Nieuwe sectie **"Waar we AI gebruiken"** (`#ai`, D28): waar AI meedoet, waar niet, en welk model (Claude, D30). Alle AI-labels op de site linken hierheen.
- "Geld en privacy": de **bezoekersstatistieken** (Cloudflare Web Analytics, zonder cookies) worden benoemd, met een link naar de **privacyverklaring** (D32).
- Contact: **`[contactadres]`**, het projectadres dat de PO aanmaakt (D32).
- Header, footer, iconen en de thema-schakelaar in de mock (D29, D31, D32).

---

## 1. Doel

Eén statische pagina die de vraag **"Kan ik deze cijfers vertrouwen?"** beantwoordt. De bezoeker moet na het lezen weten:
1. waar de specs en de scores vandaan komen, en wat níét meetelt;
2. dat AI de scores voorstelt en een mens ze goedkeurt;
3. wat een bereik, een schatting (≈) en "gemeten door" betekenen;
4. hoe de drie vergelijkbare schoenen gekozen worden;
5. dat beschikbaarheid alleen van de merkwebsite komt, en dat wij aan niets verdienen (geen affiliatelinks);
6. waar je terecht kunt als iets niet klopt.

**Toon**: kort, rustig, eerlijk. Geen beloftes die we niet hebben besloten. Geen marketing. Elke sectie begint met de kern in één of twee zinnen; details staan eronder of in een uitklapper.

## 2. Inhoud en volgorde

| # | Sectie (anker) | Waarom op deze plek |
|---|---|---|
| 0 | H1 + intro + "In het kort" (5 regels) | Wie maar 10 seconden leest, heeft het belangrijkste |
| 1 | Op deze pagina (inhoudsopgave) | Ankers; de pagina is lang op mobiel |
| 2 | Waar de data vandaan komt (`#data`) | Basis van alles |
| 3 | Hoe reviewer-scores tot stand komen (`#reviews`) | De kern van het onderscheid (bereiken, AI + mens) |
| 4 | Waar we AI gebruiken (`#ai`) | Direct na de scores: daar begint de AI-uitleg. Doel van alle AI-labels (D28) en de footerlink "Zo gebruiken we AI" |
| 5 | Schattingen en metingen (`#estimates`) | Verklaart ≈ en "gemeten door" |
| 6 | Hoe we vergelijkbare schoenen kiezen (`#likeness`) | Gelinkt vanaf de vergelijkingspagina |
| 7 | Beschikbaarheid en prijs (`#availability`) | Merkwebsite, adviesprijs, AI-prijszoeker |
| 8 | Geld en privacy (`#money`) | Geen affiliatelinks; statistieken zonder cookies; link naar de privacyverklaring |
| 9 | Iets klopt niet? (`#contact`) | Contact via `[contactadres]` |
| 10 | Laatst bijgewerkt | Datum van de pagina en van de data |

Ankers zijn in beide talen gelijk (Engels, kort), zodat links vanuit andere pagina's niet per taal hoeven te verschillen.

## 3. Layout

**Mobiel (375 px)**: één kolom, tekst max. 68 tekens breed (`layout.measure`). H1 `headingXL`, H2 `headingL`, alinea's `body`, details `bodyS`. De inhoudsopgave is een lijst van ankerlinks (rijen van 44 px, lijn `border.subtle` ertussen). Secties 40 px uit elkaar. Geen afbeeldingen.

**Desktop (≥ 1136 px)**: inhoudsopgave links, sticky onder de header (3 van 12 kolommen); tekst rechts (7 kolommen, max. 68 tekens). "In het kort" staat boven beide kolommen.

```
Mobiel                                    Desktop
┌─────────────────────────────────┐       ┌─────────────────────────────────────────────┐
│ Comparun               [🔍] [☰] │       │ Comparun  Alle sch.  Hoe we werken [🔍…] NL|EN│
├─────────────────────────────────┤       ├─────────────────────────────────────────────┤
│ Hoe we werken                   │ H1    │ Hoe we werken                               │
│ Comparun brengt de informatie … │       │ Comparun brengt de informatie …             │
│                                 │       │ In het kort                                 │
│ In het kort                     │ H2    │ · Specs komen van het merk. …               │
│ · Specs komen van het merk.     │       ├────────────┬────────────────────────────────┤
│ · Scores alleen uit geschreven  │       │ Op deze    │ Waar de data vandaan komt      │
│   reviews …                     │       │ pagina     │ …                              │
│ · AI stelt voor, een mens …     │       │ Data       │                                │
│ · Een schatting heet …          │       │ Scores     │ Hoe reviewer-scores …          │
│ · Wij verdienen niets …         │       │ Schattingen│ …                              │
│                                 │       │ Gelijkenis │                                │
│ Op deze pagina                  │       │ Kopen      │                                │
│ Waar de data vandaan komt     › │ 44    │ Geld       │                                │
│ Hoe reviewer-scores …         › │       │ Contact    │                                │
│ …                               │       │ (sticky)   │                                │
│                                 │       │            │                                │
│ Waar de data vandaan komt       │ H2    │            │                                │
│ …                               │       │            │                                │
└─────────────────────────────────┘       └────────────┴────────────────────────────────┘
```

Componenten: `Toc` (DS §8.26), `Disclosure` (§8.17) voor "De weging precies", een gewone tabel voor de gewichten, `Explain` niet nodig (dit ís de uitleg).

**States**: geen (statisch). Variabele delen (merken, talen, aantallen, datum van de laatste data-update) komen uit de build; geen JavaScript nodig. De contactregel is een placeholder tot de PO een kanaal kiest (open punt 1).

## 4. Tekst NL

> **Hoe we werken**
>
> Comparun brengt de informatie over hardloopschoenen bij elkaar, zodat je ze eerlijk naast elkaar kunt leggen. Hier lees je waar onze cijfers vandaan komen en wat we er zelf mee doen. Comparun is een hobbyproject: zonder advertenties, zonder betaalde plaatsingen en zonder affiliatelinks.
>
> **In het kort**
> - Specs zoals stack, drop en gewicht komen van het merk.
> - Scores komen alleen uit geschreven reviews van reviewers die de schoen zelf liepen.
> - Een AI-model (Claude) stelt de scores, samenvattingen en vertalingen voor; een mens keurt alles goed.
> - Een schatting heet bij ons een schatting (≈).
> - We verdienen niets aan de schoen die je kiest.
>
> **Op deze pagina**
> Waar de data vandaan komt · Hoe reviewer-scores tot stand komen · Waar we AI gebruiken · Schattingen en metingen · Hoe we vergelijkbare schoenen kiezen · Beschikbaarheid en prijs · Geld en privacy · Iets klopt niet?
>
> ---
>
> **Waar de data vandaan komt**
>
> **Specs van het merk.** Objectieve waarden, zoals stack, drop, gewicht, foam en plaat, halen we van de website van het merk. Het merk is daarvoor leidend. Publiceert een merk een waarde niet, dan nemen we de meting over van een reviewer die de schoen zelf heeft gemeten. Daar staat dan "gemeten door" en de naam van die reviewer bij. Zodra het merk de waarde publiceert, vervangen we de meting.
>
> **Alleen geschreven reviews.** Scores komen uit geschreven reviews. Video's linken we bij de schoen, maar ze tellen niet mee in de scores. Een reviewsite of hardloopmagazine doet mee als het:
> - minstens 1.000 volgers of abonnees heeft op het grootste kanaal;
> - vooral hardloopschoenen reviewt, of als magazine een eigen test schrijft;
> - minstens 20 geschreven schoenreviews heeft gepubliceerd;
> - in de afgelopen 12 maanden actief was;
> - de schoen zelf heeft gelopen.
>
> Onze bronnen schrijven onder meer in het Engels, Nederlands, Spaans en Pools. Bij elke schoen zie je welke reviewers meetellen, met een link naar hun review.
>
> **Toestemming en opt-outs.** Sluit een website AI of tekst- en datamining uit, bijvoorbeeld in robots.txt of in de voorwaarden, dan gebruiken we die website niet. Sommige van die websites vragen we om toestemming; zeggen ze ja, dan doen ze mee. We nemen nooit hele teksten over: alleen een score per kenmerk en een citaat van hooguit één zin, met een link naar de review.
>
> **Elke dag bijgewerkt.** We bezoeken de websites van de merken één keer per dag, voor de specs en de beschikbaarheid. Nieuwe reviews komen erbij zodra ze zijn verwerkt en goedgekeurd.
>
> ---
>
> **Hoe reviewer-scores tot stand komen**
>
> Reviewers geven geen cijfers voor onze kenmerken; ze beschrijven hoe een schoen loopt. Om schoenen te kunnen vergelijken, zetten we die beschrijving om in een score van 1 tot 10 per kenmerk, zoals demping of responsiviteit.
>
> 1. Een AI-model (Claude) leest de geschreven review en stelt per kenmerk een score voor. Het gebruikt daarvoor een vaste beschrijving per kenmerk: wat is een 2, een 5 en een 8.
> 2. Bij elke score hoort een citaat uit de review als bewijs. Zonder citaat geen score.
> 3. Een mens controleert elke score en elk citaat, en keurt ze goed of af. Pas daarna staan ze op de site.
>
> **Bereiken.** Reviewers ervaren een schoen niet allemaal hetzelfde. Daarom tonen we een bereik, bijvoorbeeld 6–8 /10: van de laagste tot de hoogste score van de bronnen. Ook het merk telt als bron (bijvoorbeeld "maximale demping"); het merk en de reviewers wegen even zwaar. Is er maar één bron, dan staat dat erbij. Zijn bronnen het duidelijk oneens, dan staat er "Reviewers verschillen" en zie je wie welke score gaf.
>
> **Citaten.** Bij elke reviewer staat een kort citaat, in de taal van de review. Is dat een andere taal dan deze pagina, dan staat er een vertaling onder, met het woord "Vertaling" ervoor. De vertaling is door het AI-model voorgesteld en samen met de score door een mens nagekeken.
>
> **Samenvatting en pluspunten.** De korte samenvatting en de plus- en minpunten bij elke schoen schrijven we zelf, op basis van de goedgekeurde reviews en de specs. Ook die stelt het AI-model voor en keurt een mens goed. We nemen geen tekst van het merk over.
>
> ---
>
> **Waar we AI gebruiken**
>
> We gebruiken AI op een paar vaste plekken, en altijd controleert een mens het resultaat voordat het online komt. Op de site staat er dan een label bij, zoals "Samengevat met AI, gecontroleerd door een mens". Het icoon met "AI" bij zo'n label is het AI-icoon dat de Europese Commissie aanbeveelt.
>
> **Met AI, gecontroleerd door een mens:**
> - de scores uit reviews (zie hierboven);
> - de korte samenvatting bij elke schoen;
> - de plus- en minpunten;
> - de vertalingen van citaten.
>
> **Zonder AI:**
> - de specs: van het merk, of gemeten door een reviewer;
> - de beschikbaarheid en de adviesprijs: van de website van het merk;
> - de vergelijkbare schoenen en de zin die uitlegt waarom: een vaste rekenregel;
> - "Wat is nieuw": vaste zinnen, berekend uit de specs.
>
> **Welk model.** We gebruiken Claude, een AI-model van Anthropic, met een vaste beschrijving per kenmerk. Het model krijgt alleen de reviews en de specs, niets over jou.
>
> De knop "Vind de beste prijs met je AI-assistent" is iets anders: die opent een AI-assistent die jij kiest. Daar zitten wij niet tussen (zie "Beschikbaarheid en prijs").
>
> ---
>
> **Schattingen en metingen**
>
> **≈ betekent: door ons berekend.** Merken geven het gewicht voor één maat. Voor andere maten rekenen we het om op basis van de voetlengte, ongeveer 4% per EU-maat. Dat is een schatting, en zo staat het er ook bij.
>
> **Berekende drop.** Geeft een merk de stack maar niet de drop, dan rekenen we: hiel min voorvoet. Ook dat heet een schatting.
>
> **Gemeten door.** Een waarde met "gemeten door" komt niet van het merk, maar van een reviewer die het zelf heeft gemeten (zie hierboven).
>
> **Vergelijken op één maat.** Om schoenen eerlijk te vergelijken, gebruiken we voor het gewicht altijd heren EU 42.
>
> ---
>
> **Hoe we vergelijkbare schoenen kiezen**
>
> Bij elke schoen tonen we de drie schoenen die er het meest op lijken, met een percentage ("89% gelijk") en een zin die uitlegt waarom.
>
> We vergelijken 9 kenmerken: demping, responsiviteit, zachtheid, stabiliteit, drop, gewicht, stack onder de hiel, gebruik (bijvoorbeeld lange duurloop of tempo) en plaat. Per kenmerk kijken we hoe dicht twee schoenen bij elkaar liggen. Demping, responsiviteit en gewicht tellen het zwaarst.
>
> Niet als alternatief tonen we:
> - andere versies van dezelfde schoen: de Pegasus 41 is geen alternatief voor de Pegasus 42 (wat er veranderd is, zie je bij "Wat is nieuw");
> - schoenen die niet meer verkocht worden;
> - schoenen waarvan we te weinig weten (minder dan 70% van de kenmerken).
>
> De waterdichte versie van dezelfde schoen (GORE-TEX) telt wel mee; dat staat er dan bij.
>
> "Gebaseerd op 7 van 9 kenmerken" betekent: van een van de twee schoenen waren twee kenmerken nog niet bekend, en die tellen niet mee.
>
> Het is een vaste rekenregel, geen AI. We stemmen de weging af op de vergelijkingen die reviewers zelf maken ("lijkt sterk op …").
>
> ▸ **De weging precies** (uitklapper)
> | Kenmerk | Gewicht |
> |---|---|
> | Demping | 15 |
> | Responsiviteit | 15 |
> | Gewicht (heren EU 42) | 15 |
> | Zachtheid | 10 |
> | Drop | 10 |
> | Stack (hiel) | 10 |
> | Stabiliteit (score en steuntype) | 10 |
> | Gebruik | 10 |
> | Plaat | 5 |
> | **Totaal** | **100** |
>
> Per kenmerk geeft het verschil tussen twee schoenen een gelijkenis van 0 tot 1 (bijvoorbeeld: 12 mm verschil in drop is 0). De score is het gewogen gemiddelde over de kenmerken die bij beide schoenen bekend zijn. Versie: likeness-v0.
>
> ---
>
> **Beschikbaarheid en prijs**
>
> We controleren elke dag op de website van het merk of een schoen in jouw land op voorraad is (Nederland, België of Duitsland), voor heren en dames. "Op voorraad" betekent: minstens één maat of kleur was in de afgelopen 48 uur te koop op de website van het merk. Andere winkels controleren we niet.
>
> De prijs die we tonen, is de adviesprijs van het merk in jouw land. Winkels kunnen goedkoper zijn.
>
> **Vind de beste prijs met je AI-assistent.** Deze knop opent een AI-assistent naar keuze, zoals ChatGPT, Claude of Perplexity, met een kant-en-klare vraag: welke schoen, heren of dames, je maat en je land. De vraag bevat geen persoonsgegevens. Wij sturen niets door, zien het antwoord niet en verdienen er niets aan. Een AI-assistent kan zich vergissen: controleer prijs en voorraad altijd bij de winkel zelf.
>
> ---
>
> **Geld en privacy**
>
> - Geen affiliatelinks, geen advertenties, geen betaalde plaatsingen. Links naar merken, reviews en AI-assistenten zijn gewone links, zonder affiliatecode of trackingparameters. Een merk kan niet betalen voor een betere plek.
> - Je maat, je land, heren of dames en je eigen schoen onthouden we alleen in je eigen browser. Er is geen account, en deze keuzes gaan niet naar ons.
> - We tellen bezoeken met Cloudflare Web Analytics, zonder cookies en zonder je te volgen. Meer in onze privacyverklaring.
>
> ---
>
> **Iets klopt niet?**
>
> Zie je een fout, mis je een schoen, of ben je reviewer en wil je niet (meer) meedoen? Mail naar [contactadres]. Fouten passen we zo snel mogelijk aan. Wil een reviewer niet meedoen, dan gebruiken we de reviews van die reviewer niet meer.
>
> _Deze pagina is bijgewerkt op 1 december 2026. De data is voor het laatst bijgewerkt op {datum}._

## 5. Tekst EN

> **How we work**
>
> Comparun brings together the information about running shoes, so you can compare them fairly. Here you can read where our numbers come from and what we do with them ourselves. Comparun is a hobby project: no ads, no paid placements and no affiliate links.
>
> **In short**
> - Specs such as stack, drop and weight come from the brand.
> - Scores come only from written reviews by reviewers who ran in the shoe themselves.
> - An AI model (Claude) suggests the scores, summaries and translations; a person approves everything.
> - When something is an estimate, we call it an estimate (≈).
> - We don't earn anything from the shoe you choose.
>
> **On this page**
> Where the data comes from · How reviewer scores are made · Where we use AI · Estimates and measurements · How we choose similar shoes · Availability and price · Money and privacy · Something wrong?
>
> ---
>
> **Where the data comes from**
>
> **Specs from the brand.** Objective values, such as stack, drop, weight, foam and plate, come from the brand's website. The brand is the reference. If a brand doesn't publish a value, we use the measurement of a reviewer who measured the shoe themselves. It then says "measured by" with the reviewer's name. As soon as the brand publishes the value, we replace the measurement.
>
> **Written reviews only.** Scores come from written reviews. We link videos with the shoe, but they don't count towards the scores. A review site or running magazine is included if it:
> - has at least 1,000 followers or subscribers on its largest channel;
> - mainly reviews running shoes, or, as a magazine, writes its own tests;
> - has published at least 20 written shoe reviews;
> - has been active in the last 12 months;
> - has run in the shoe itself.
>
> Our sources write in English, Dutch, Spanish and Polish, among others. Each shoe shows which reviewers count, with a link to their review.
>
> **Permission and opt-outs.** If a website excludes AI or text and data mining, for example in robots.txt or in its terms, we don't use that website. We ask some of those websites for permission; if they say yes, they're included. We never copy whole texts: only a score per feature and a quote of at most one sentence, with a link to the review.
>
> **Updated daily.** We visit the brands' websites once a day, for specs and availability. New reviews are added once they have been processed and approved.
>
> ---
>
> **How reviewer scores are made**
>
> Reviewers don't give numbers for our features; they describe how a shoe runs. To compare shoes, we turn that description into a score from 1 to 10 per feature, such as cushioning or responsiveness.
>
> 1. An AI model (Claude) reads the written review and suggests a score per feature. It uses a fixed description per feature: what a 2, a 5 and an 8 mean.
> 2. Every score comes with a quote from the review as evidence. No quote, no score.
> 3. A person checks every score and every quote, and approves or rejects them. Only then do they appear on the site.
>
> **Ranges.** Reviewers don't all experience a shoe the same way. That's why we show a range, for example 6–8 /10: from the lowest to the highest score of the sources. The brand also counts as a source (for example "maximum cushioning"); the brand and the reviewers weigh equally. If there is only one source, we say so. If sources clearly disagree, it says "Reviewers disagree" and you can see who gave which score.
>
> **Quotes.** Each reviewer has a short quote, in the language of the review. If that's a different language from this page, a translation follows, starting with the word "Translation". The translation was suggested by the AI model and checked by a person together with the score.
>
> **Summary and pros and cons.** We write the short summary and the pros and cons of each shoe ourselves, based on the approved reviews and the specs. These are also suggested by the AI model and approved by a person. We don't copy the brand's text.
>
> ---
>
> **Where we use AI**
>
> We use AI in a few fixed places, and a person always checks the result before it goes online. On the site, it then has a label, such as "Summarised with AI, checked by a person". The "AI" icon next to such a label is the AI icon recommended by the European Commission.
>
> **With AI, checked by a person:**
> - the scores from reviews (see above);
> - the short summary of each shoe;
> - the pros and cons;
> - the translations of quotes.
>
> **Without AI:**
> - the specs: from the brand, or measured by a reviewer;
> - availability and the recommended price: from the brand's website;
> - the similar shoes and the sentence explaining why: a fixed formula;
> - "What's new": fixed sentences, calculated from the specs.
>
> **Which model.** We use Claude, an AI model made by Anthropic, with a fixed description per feature. The model only gets the reviews and the specs, nothing about you.
>
> The "Find the best price with your AI assistant" button is something else: it opens an AI assistant that you choose. We're not involved in that (see "Availability and price").
>
> ---
>
> **Estimates and measurements**
>
> **≈ means: calculated by us.** Brands give the weight for one size. For other sizes we convert it based on foot length, about 4% per EU size. That's an estimate, and it's labelled as one.
>
> **Calculated drop.** If a brand gives the stack but not the drop, we calculate it: heel minus forefoot. That is also labelled as an estimate.
>
> **Measured by.** A value marked "measured by" doesn't come from the brand, but from a reviewer who measured it themselves (see above).
>
> **Comparing at one size.** To compare shoes fairly, we always use men's EU 42 for weight.
>
> ---
>
> **How we choose similar shoes**
>
> For each shoe we show the three shoes that are most similar, with a percentage ("89% alike") and a sentence explaining why.
>
> We compare 9 features: cushioning, responsiveness, softness, stability, drop, weight, heel stack, best for (for example long runs or tempo) and plate. For each feature we look at how close two shoes are. Cushioning, responsiveness and weight count the most.
>
> We don't show as an alternative:
> - other versions of the same shoe: the Pegasus 41 is not an alternative to the Pegasus 42 (see "What's new" for what changed);
> - shoes that are no longer sold;
> - shoes we know too little about (less than 70% of the features).
>
> The waterproof version of the same shoe (GORE-TEX) does count; we say so when it appears.
>
> "Based on 7 of 9 features" means: two features weren't known yet for one of the two shoes, so they don't count.
>
> It's a fixed formula, not AI. We tune the weights to match the comparisons reviewers make themselves ("very similar to …").
>
> ▸ **The exact weights** (disclosure)
> | Feature | Weight |
> |---|---|
> | Cushioning | 15 |
> | Responsiveness | 15 |
> | Weight (men's EU 42) | 15 |
> | Softness | 10 |
> | Drop | 10 |
> | Heel stack | 10 |
> | Stability (score and support type) | 10 |
> | Best for | 10 |
> | Plate | 5 |
> | **Total** | **100** |
>
> For each feature, the difference between two shoes gives a similarity from 0 to 1 (for example: a 12 mm difference in drop is 0). The score is the weighted average over the features known for both shoes. Version: likeness-v0.
>
> ---
>
> **Availability and price**
>
> Every day we check on the brand's website whether a shoe is in stock in your country (the Netherlands, Belgium or Germany), for men and women. "In stock" means: at least one size or colour was for sale on the brand's website in the last 48 hours. We don't check other shops.
>
> The price we show is the brand's recommended retail price in your country. Shops may be cheaper.
>
> **Find the best price with your AI assistant.** This button opens an AI assistant of your choice, such as ChatGPT, Claude or Perplexity, with a ready-made question: which shoe, men's or women's, your size and your country. The question contains no personal data. We don't send anything, don't see the answer and don't earn anything from it. An AI assistant can make mistakes: always check price and stock at the shop itself.
>
> ---
>
> **Money and privacy**
>
> - No affiliate links, no ads, no paid placements. Links to brands, reviews and AI assistants are plain links, without affiliate codes or tracking parameters. A brand can't pay for a better position.
> - Your size, your country, men's or women's and your own shoe are only remembered in your own browser. There's no account, and these choices aren't sent to us.
> - We count visits with Cloudflare Web Analytics, without cookies and without tracking you. More in our privacy statement.
>
> ---
>
> **Something wrong?**
>
> Spotted a mistake, missing a shoe, or are you a reviewer who doesn't want to be included (any more)? Email [contactadres]. We fix mistakes as soon as we can. If a reviewer doesn't want to be included, we stop using that reviewer's reviews.
>
> _This page was updated on 1 December 2026. The data was last updated on {date}._

## 6. Regels voor de tekst
- **Feitelijk juist houden.** Verandert een besluit (bijv. de reviewercriteria, de likeness-gewichten, het aantal landen), dan wordt deze pagina in dezelfde PR bijgewerkt. Frontend haalt de gewichtentabel en de landen bij voorkeur uit de config (`likeness_config`, `country`), zodat ze niet uit de pas lopen.
- De lijst van talen ("Engels, Nederlands, Spaans en Pools") volgt de toegelaten bronnen (A4.8); als variabele uit de build.
- Het voorbeeld "Pegasus 41 / 42" is een voorbeeld, geen bewering over de data.
- Over cookies en statistieken alleen de ene regel in "Geld en privacy"; de details staan in de [privacyverklaring](privacy.md). Zo is er één plek die we bijhouden.
- De lijst "Met AI / Zonder AI" moet kloppen met de AI-labels op de site (design system §8.31). Komt er een nieuw AI-onderdeel, dan in dezelfde PR: label, deze lijst en de paginaregel op de detailpagina.
- `[contactadres]` wordt een `mailto:`-link zodra de PO het projectadres heeft aangemaakt (D32).

## 7. Toegankelijkheid
- Eén H1, H2 per sectie, H3 niet nodig (vetgedrukte alinea-aanhef is geen kop; het blijven korte alinea's met een `<strong>`-aanhef).
- Inhoudsopgave als `<nav aria-label="Op deze pagina">` met een `<ul>`; ankers met `scroll-padding-top` (DS §7).
- De gewichtentabel is een echte `<table>` met `<caption>`.
- `lang` volgt de pagina; namen als "GORE-TEX" en "robots.txt" hoeven geen eigen `lang`.

## 8. Open punten
1. **Contactadres**: `[contactadres]` tot de PO het projectadres heeft aangemaakt (D32).
2. **Verwijderen op verzoek van een reviewer**: het proces is een backend-taak (D30). De tekst ("dan gebruiken we de reviews van die reviewer niet meer") blijft staan.

Afgehandeld: contactkanaal (D32: projectadres), cookies en statistieken (D32: Cloudflare Web Analytics, zonder cookies), het AI-model bij naam (D30: Claude).
