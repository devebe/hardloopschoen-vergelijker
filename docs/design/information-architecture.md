# Informatiearchitectuur

_UX, 1 december 2026 (bijgewerkt na D19, D21 en D22; issue #30: zoeken, vergelijking, "Hoe we werken"). Status: **voorgesteld**. Issues #25, #30._

Gerelateerd: [design system](design-system.md), schermspecs [detail](screens/detail.md), [zoeken](screens/search.md), [vergelijking](screens/compare.md), [Hoe we werken](screens/about.md), [jargon](jargon.md). Bronnen: brief (MVP-scope), besluitenlog (A2.6, A7, A8, A10, D19, D22, D24, D25), ADR-0006, data-model §6, §8 en §11.

**Bijgewerkt in issue #30**
- Zoekresultaten zijn een **statische pagina** met JavaScript (ADR-0006: geen serverfuncties); zonder JS een lijst van alle schoenen (§5).
- Voorstel: pagina **"Alle schoenen"** (`/nl/schoenen`, `/en/shoes`), ter beslissing door de PO (§2, §8).
- "Mijn schoen": sheet met zoeken incl. archief, gedeelde link, geen knop zonder JS (§6).
- Naam Comparun en de pagina "Hoe we werken" verwerkt (D24, D25).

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
/{lang}/{zoeken}?q=     Zoekresultaten (statisch; JS leest q en zoekt in de database;
                        zonder JS: lijst van alle schoenen)
/{lang}/{schoenen}      Alle schoenen per merk (VOORSTEL, beslissing PO; search.md §10)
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
| Alle schoenen (voorstel) | `/en/shoes` | `/nl/schoenen` |
| Vergelijking met gedeelde schoen | `/en/compare/nike-vomero-18?mine=nike-pegasus-40` | `/nl/vergelijk/nike-vomero-18?mine=nike-pegasus-40` |

Ankers op "Hoe we werken" zijn in beide talen gelijk: `#data`, `#reviews`, `#estimates`, `#likeness`, `#availability`, `#money`, `#contact` (about.md §2). De vergelijkingspagina linkt naar `#likeness`.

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
- Woordmerk "Comparun" links (tekst, link naar start; D24).
- Zoekknop opent op mobiel een zoekscherm over de volle breedte (`<dialog>`, veld met autofocus en suggesties); op desktop staat het veld inline in de header. Zonder JS is de knop een link naar de zoekpagina. Op de startpagina staat het zoekveld al in beeld, dus geen zoekknop ([search.md §3.6](screens/search.md)).
- Taalkeuze rechts: EN/NL (44 px). Land staat bij de beschikbaarheidsregel ("Kopen in", en in de footer), omdat het alleen daar iets verandert.
- Geen hamburgermenu: er is niets om in te verstoppen.

**Footer**: taal, land, "Hoe we werken" (D25), bronnen en datum van de laatste data-update, licentie/credits (Schibsted Grotesk, OFL).

**Binnen de detailpagina**: sticky sectienavigatie op mobiel (Overzicht · Reviews · Alternatieven · Nieuw · Specs), zie de schermspec. Er is geen winkelsectie meer (D19): beschikbaarheid staat in het Overzicht.

**Uitgaande links**: naar de merkwebsite (productpagina), naar reviews en video's, en naar AI-assistenten via de AI-prijszoeker. Allemaal zonder affiliate- of trackingparameters, in hetzelfde tabblad, gemarkeerd met ↗.

## 5. Zoekflow

```
Start (/nl/)                       Zoeken tijdens typen (met JS)
┌─────────────────────────┐        ┌─────────────────────────┐
│ Hardloopschoenen,        │        │ [vomero        ✕][Zoek] │
│ eerlijk vergeleken.      │        │ ┌─────────────────────┐ │
│ [Merk, model…   ][Zoek]  │  ───►  │ │▢ Vomero 18          │ │
│ Bijvoorbeeld [Pegasus 42]│        │ │▢ Vomero Plus        │ │
│ [Velocity Nitro 4]       │        │ │▢ Vomero 17          │ │
│ [Endorphin Speed 5]      │        │ │  Niet meer verkrijgb.│ │
└─────────────────────────┘        │ │  Alle resultaten  → │ │
                                   │ └─────────────────────┘ │
                                   └─────────────────────────┘
```
Volledige spec: [screens/search.md](screens/search.md).

1. **Start**: één zoekveld, een zin over wat de site doet, 3 voorbeelden (één per startmerk) die **direct naar de detailpagina** linken, en een regel over de dekking ("Nu in Comparun: {n} wegschoenen van Nike, Puma en Saucony"). Geen autofocus op mobiel (het toetsenbord zou de pagina bedekken); wel op desktop.
2. **Typen** (met JS): vanaf 2 tekens, debounce 150 ms, max. 6 suggesties uit de databasefunctie `search_shoes` (data-model §6: aliassen, codes, tikfouten) plus de optie "Alle resultaten". ARIA-combobox; pijltjes + Enter, of tikken. Een suggestie gaat direct naar de detailpagina.
3. **Enter of "Zoek"** zonder suggestie te kiezen: naar `/{lang}/{zoeken}?q=…`. Dat is **één statische pagina** (ADR-0006: geen serverfuncties); JavaScript leest `q` en zoekt. **Zonder JS** toont de pagina een `<noscript>`-lijst van alle schoenen per merk.
4. **Resultatenlijst**: rij per schoen (thumb 56 px, merk, naam, demping en drop, beschikbaarheid bij het merk in het gekozen land). Gearchiveerde schoenen staan **in een eigen groep eronder** ("Niet meer verkrijgbaar").
5. **Precies één treffer** bij Enter: gewoon de resultatenpagina tonen (geen automatische sprong; voorspelbaar, en de terugknop blijft logisch).
6. **Tikfout**: "Geen exacte treffer voor 'vomoro'. Bedoelde je vomero?" boven de vage treffers.
7. **Geen resultaat**: "Geen schoen gevonden voor 'xyz'" + welke merken er nu zijn en welke later volgen + tips + de voorbeelden. Herkent de zoekterm een merk dat later komt (bijv. HOKA), dan zegt de eerste zin dat.
8. **Database niet bereikbaar** (fout of > 3 s): terugvallen op een **fallback-index** uit de build (`/{lang}/search-index.json`: namen, aliassen, codes, status), met de melding "Zoeken werkt nu beperkt". Faalt ook die: "Zoeken lukt nu niet. Probeer het over een minuut opnieuw." met "Opnieuw". Detailpagina's blijven werken (vooraf gerenderd).

Trail- en road-to-trailschoenen zijn niet vindbaar (A5.4). Zoekt iemand "trail", dan de lege staat met "Trailschoenen volgen na de eerste versie."

## 6. Mijn schoen (A10, optioneel MVP-onderdeel)

```
Vergelijking  ──► "Voeg mijn schoen toe" ──► sheet met zoekveld
                                              (ook archief, "Niet meer verkrijgbaar")
                                         ──► kies ──► kolom "Mijn schoen" in de tabel
                                                      (onthouden in de browser)
```
Volledige spec: [screens/compare.md §5](screens/compare.md).

- Ingang: de knop "Voeg mijn schoen toe" onder de top 3 op de detailpagina (gaat naar de vergelijking met de sheet open, bijv. via `#mijn-schoen`) en op de vergelijkingspagina zelf.
- Het zoekveld in de sheet zoekt in **de hele catalogus inclusief het archief** (A10; data-model §11), en zet het archief daar **niet** lager: hier zoekt iemand juist zijn oude schoen. Schoenen die al in de tabel staan, zijn zichtbaar maar niet kiesbaar.
- De keuze wordt onthouden (localStorage, alleen de slug) en verschijnt daarna op **elke** vergelijkingspagina als laatste kolom. In de kolomkop één knop "Wijzig"; verwijderen gaat via de sheet.
- **Gedeelde link** `?mine={slug}`: de kolom heet dan "Gedeelde schoen", met de knop "Bewaar als mijn schoen"; de eigen keuze wordt niet overschreven.
- **Zonder JS**: geen knop en geen kolom (optioneel onderdeel; liever geen knop die niets doet). Wijzigt de eerdere versie, waarin de knop naar de zoekpagina verwees.
- Privacy: niets verlaat de browser behalve het ophalen van de schoendata (een JSON-bestand per schoen uit de build, ADR-0006).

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

## 9. Open punten (issue #30)
- **Pagina "Alle schoenen"** (`/nl/schoenen`, `/en/shoes`): voorstel UX, beslissing PO ([search.md §10](screens/search.md)).
- **Contactkanaal** voor "Hoe we werken" ([about.md §8](screens/about.md)).
