# Informatiearchitectuur

_UX, 1 december 2026 (bijgewerkt na D19, D21 en D22). Status: **voorgesteld**. Issue #25._

Gerelateerd: [design system](design-system.md), [detailpagina](screens/detail.md), [jargon](jargon.md). Bronnen: brief (MVP-scope), besluitenlog (A2.6, A7, A8, A10, D19, D22), data-model §6 en §11.

---

## 1. Vragen van de loper → pagina's

| Vraag | Pagina |
|---|---|
| "Ik ken een schoen, waar vind ik alles?" | Zoeken → Detail |
| "Is dit mijn soort schoen, wat vinden reviewers, kan ik hem kopen?" | Detail |
| "Wat lijkt erop, en hoe verhouden ze zich?" | Detail (top 3) → Vergelijking |
| "Hoe verhoudt hij zich tot mijn huidige (oude) schoen?" | Vergelijking + Mijn schoen |

Geen merkpagina's, categorieën, filters of ranglijsten in de MVP (niet in de brief; zoeken is de ingang).

## 2. Paginastructuur

```
/                       → doorverwijzing naar /nl/ of /en/
/{lang}/                Start: zoeken
/{lang}/{zoeken}?q=     Zoekresultaten (werkt ook zonder JS)
/{lang}/{schoenen}/{slug}     Detail
/{lang}/{vergelijk}/{slug}    Vergelijking: deze schoen + top 3 (+ mijn schoen)
/{lang}/{over}          Hoe we werken (D25)
404 per taal
```

"Mijn schoen" is **geen eigen pagina** maar een keuze die in de browser wordt onthouden en als kolom in de vergelijking verschijnt (A10, §6).

## 3. URL-structuur

| Pagina | Engels | Nederlands |
|---|---|---|
| Start | `/en/` | `/nl/` |
| Zoeken | `/en/search?q=pegasus` | `/nl/zoeken?q=pegasus` |
| Detail | `/en/shoes/nike-vomero-18` | `/nl/schoenen/nike-vomero-18` |
| Vergelijking | `/en/compare/nike-vomero-18` | `/nl/vergelijk/nike-vomero-18` |
| Hoe we werken | `/en/about` | `/nl/over` |

Regels:
- **Slug is in beide talen gelijk** en komt uit het datamodel (`shoe_version.slug`, bijv. `nike-vomero-18`). Het pad-segment is vertaald, zodat de URL in de taal van de pagina leest.
- **Taal wisselen** behoudt de pagina: `/nl/schoenen/x` ↔ `/en/shoes/x`, inclusief query.
- Elke pagina heeft `<link rel="alternate" hreflang="nl|en|x-default">` en een canonical URL.
- **Land staat niet in de URL.** Het land bepaalt alleen de beschikbaarheid bij de merkwebsite, de adviesprijs en het land in de AI-vraag (D19); alle drie landen (NL, BE, DE) staan in de HTML van de detailpagina. Zo blijft één vooraf gerenderde pagina per taal genoeg.
- **Maat en heren/dames staan niet in de URL**; het zijn voorkeuren in de browser. Uitzondering voor delen: `?gender=dames` mag (optioneel) de toggle vooraf zetten.
- Vergelijking met een eigen schoen is deelbaar via `?mine={slug}`; anders komt de eigen schoen uit localStorage.
- Gearchiveerde schoenen houden hun URL. Een verwijderde of onbekende slug geeft een 404 met een zoekveld.
- `/` verwijst door op basis van `Accept-Language` (nl → `/nl/`, anders `/en/`). Hoe (edge-functie of hostingregel) volgt uit de stack-ADR (ADR-0006).

## 4. Navigatie

**Header** (56 px, sticky op mobiel):
```
┌───────────────────────────────────────────┐
│ Comparun          [🔍]  [NL ▾]   │
└───────────────────────────────────────────┘
```
- Woordmerk links (tekst, link naar start). De werknaam is een open punt.
- Zoekknop opent het zoekveld bovenin (overlay op mobiel, inline op desktop). Op de startpagina staat het zoekveld al in beeld, dus geen zoekknop.
- Taalkeuze rechts: EN/NL (44 px). Land staat bij de beschikbaarheidsregel ("Kopen in", en in de footer), omdat het alleen daar iets verandert.
- Geen hamburgermenu: er is niets om in te verstoppen.

**Footer**: taal, land, "Hoe we werken" (D25), bronnen en datum van de laatste data-update, licentie/credits (Schibsted Grotesk, OFL).

**Binnen de detailpagina**: sticky sectienavigatie op mobiel (Overzicht · Reviews · Alternatieven · Nieuw · Specs), zie de schermspec. Er is geen winkelsectie meer (D19): beschikbaarheid staat in het Overzicht.

**Uitgaande links**: naar de merkwebsite (productpagina), naar reviews en video's, en naar AI-assistenten via de AI-prijszoeker. Allemaal zonder affiliate- of trackingparameters, in hetzelfde tabblad, gemarkeerd met ↗.

## 5. Zoekflow

```
Start (/nl/)                       Zoeken tijdens typen (met JS)
┌─────────────────────────┐        ┌─────────────────────────┐
│ Vind en vergelijk        │        │ [vomero            ✕]   │
│ hardloopschoenen         │        │ ┌─────────────────────┐ │
│ [Zoek een schoen…   ]    │  ───►  │ │▢ Nike Vomero 18     │ │
│ Probeer: Pegasus 42 ·    │        │ │▢ Nike Vomero Plus   │ │
│ Velocity Nitro 4 ·       │        │ │▢ Nike Vomero 17     │ │
│ Endorphin Speed 5        │        │ │  Niet meer verkrijgb.│ │
└─────────────────────────┘        │ └─────────────────────┘ │
                                   │ Alle resultaten (5) →   │
                                   └─────────────────────────┘
```
1. **Start**: één zoekveld, een zin over wat de site doet, en 3 voorbeeldzoekopdrachten als links (startdata Puma, Nike, Saucony). Geen autofocus op mobiel (het toetsenbord zou de pagina bedekken); wel op desktop.
2. **Typen** (met JS): vanaf 2 tekens, debounce 150 ms, max. 6 suggesties uit de database (data-model §6: aliassen, codes, tikfouten). Pijltjes + Enter, of tikken. Een suggestie gaat direct naar de detailpagina.
3. **Enter of "Zoek"** zonder suggestie te kiezen: naar `/{lang}/{zoeken}?q=…`, vooraf/server-side gerenderd. Werkt ook zonder JS.
4. **Resultatenlijst**: rij per schoen (thumb 56 px, naam, merk, gebruik-labels). Gearchiveerde schoenen staan lager (data-model §6) met "Niet meer verkrijgbaar".
5. **Precies één treffer** bij Enter: gewoon de resultatenpagina tonen (geen automatische sprong; voorspelbaar, en de terugknop blijft logisch).
6. **Geen resultaat**: "Geen schoen gevonden voor 'xyz'." + "We hebben nu schoenen van Nike, Puma en Saucony (alleen wegschoenen)." + de voorbeeldzoekopdrachten. Merken uit de brief die nog niet in de data zitten, worden eerlijk genoemd als "volgen later".
7. **Fout** (database niet bereikbaar): "Zoeken lukt nu niet. Probeer het over een minuut opnieuw." met een knop "Opnieuw". Detailpagina's blijven werken (vooraf gerenderd).

Trail- en road-to-trailschoenen zijn niet vindbaar (A5.4). Zoekt iemand "trail", dan de lege staat met "Trailschoenen volgen na de eerste versie."

## 6. Mijn schoen (A10, optioneel MVP-onderdeel)

```
Vergelijking  ──► "Voeg mijn schoen toe" ──► sheet met zoekveld
                                              (ook archief, "Niet meer verkrijgbaar")
                                         ──► kies ──► kolom "Mijn schoen" in de tabel
                                                      (onthouden in de browser)
```
- Ingang: de knop "Voeg mijn schoen toe" onder de top 3 op de detailpagina (gaat naar de vergelijking met de sheet open) en op de vergelijkingspagina zelf.
- Het zoekveld in de sheet zoekt in **de hele catalogus inclusief het archief** (A10; data-model §11).
- De keuze wordt onthouden (localStorage, alleen de slug) en verschijnt daarna op **elke** vergelijkingspagina als laatste kolom. "Wijzig" en "Verwijder" in de kolomkop.
- Zonder JS: de knop verwijst naar de zoekpagina met de uitleg dat deze functie JavaScript nodig heeft. (Acceptabel: optioneel onderdeel.)
- Privacy: niets verlaat de browser behalve het ophalen van de schoendata.

## 7. Taal- en landkeuze

**Taal**: volgt de URL. Eerste bezoek aan `/` → `Accept-Language`. De keuze in de header wordt onthouden.

**Land** (bepaalt de beschikbaarheid bij het merk, de adviesprijs en het land in de AI-vraag): NL, BE of DE (A7.1).
- Volgorde om het land te bepalen: (1) eerder gekozen land (localStorage); (2) gedetecteerd land, als de hosting dat geeft (bijv. een geo-header van de edge; volgt uit ADR-0006); (3) afgeleid uit de taal: `/nl/` → NL, `/en/` → **NL** (besloten, D22).
- Het gekozen land staat altijd zichtbaar in de beschikbaarheidsregel ("Kopen in NL | BE | DE"), dus een verkeerde gok is direct te zien en te herstellen.

**Suggestiebanner** (brief, MVP-punt 5), bovenaan, eenmalig, sluitbaar:
| Situatie | Tekst NL | Tekst EN |
|---|---|---|
| Op `/en/`, gedetecteerd NL of BE | – (banner is Engels) | "We see you're in the Netherlands. Switch to Dutch? [Nederlands] [Stay in English]" |
| Op `/nl/`, gedetecteerd DE | "We zien dat je in Duitsland bent. Beschikbaarheid en prijzen voor Duitsland tonen? [Ja, DE] [Nee]" | – |
| Op `/en/`, gedetecteerd DE, land staat op NL | – | "We see you're in Germany. Show availability and prices for Germany? [Yes, DE] [No]" |
| Gedetecteerd land buiten NL/BE/DE | Geen banner | Geen banner |
- In de bannertekst voor taal noemen we het land in de taal van de pagina en de knop in de doeltaal ("Nederlands").
- Na een keuze of sluiten: niet opnieuw tonen (localStorage).
- Geen land gedetecteerd: geen banner.
- Er is geen Duitse UI; Duitsland krijgt Engels of Nederlands met de beschikbaarheid en adviesprijs voor Duitsland.

## 8. Besloten
- **Naam**: Comparun (D24).
- **"Hoe we werken"-pagina** (`/en/about`, `/nl/over`): in de MVP (D25). Inhoud: herkomst van de data, hoe reviewer-scores tot stand komen (AI + goedkeuring door een mens), toestemming en opt-outs, geen affiliatelinks, de AI-prijszoeker.
- **Landdetectie**: volgens ADR-0006 zonder serverfuncties en zonder IP: uit de tijdzone en de browsertaal. Geen land gedetecteerd: geen banner, land volgt de taal.
- Standaardland voor `/en/` is NL (D22).
