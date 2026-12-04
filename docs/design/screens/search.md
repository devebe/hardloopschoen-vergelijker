# Schermspec: zoeken

_UX, 1 december 2026. Status: **voorgesteld**. Issue #30. URL's: `/nl/` en `/en/` (start), `/nl/zoeken?q=` en `/en/search?q=` (resultaten) ([IA §3, §5](../information-architecture.md))._

Componenten: [design system §8](../design-system.md#8-componenten), vooral `SearchField` (§8.15), `SearchSuggestions` (§8.21), `ShoeRow` (§8.22) en `InlineNotice` (§8.23). Mock: [`mockups/search.html`](../mockups/search.html) (statisch, illustratieve data, states via een mockschakelaar). Data: databasefunctie `search_shoes` (ADR-0006), `ShoeSummary` (data-model §6, §11).

**Bijgewerkt na D29–D32**
- **Header** met hamburgermenu (D31): op de startpagina alleen woordmerk en menu (geen zoekknop); elders woordmerk, zoekknop en menu. Desktop: menu-items, zoekveld (niet op de start) en taal. Header verbergt bij omlaag scrollen (D32). Design system §8.27.
- **Footer** op elke pagina (D32), design system §8.29.
- **Alle schoenen** is een eigen pagina (D30, IA §5.1). Zonder JavaScript en bij een storing verwijst zoeken daarheen, in plaats van een `<noscript>`-lijst (§4.6, §5).
- **Iconen van Base Web** (D29): `search`, `delete` (wissen), `arrow-right` ("Alle resultaten"), `menu`.
- Geen AI-labels op deze pagina: zoekresultaten bevatten alleen namen, demping (een bereik) en drop. Het bereik is wel een reviewer-score, maar de rij is een verwijzing naar de detailpagina, waar het label staat. Eén label per rij zou de lijst onrustig maken.

**Wat er verandert t.o.v. de IA van issue #25**
- **De resultatenpagina is statisch.** ADR-0006 sluit serverfuncties uit, dus `/nl/zoeken?q=` kan niet server-side gerenderd worden. De pagina is één vooraf gebouwde pagina; JavaScript leest `q` uit de URL en roept `search_shoes` aan. **Zonder JavaScript** toont de pagina een lijst van alle schoenen per merk (§4.6). IA §5 is bijgewerkt.
- **Fallback-index** bij een fout van de database (ADR-0006, "Gevolgen"): een klein JSON-bestand uit de build met namen en aliassen (§5).
- Voorbeeldzoekopdrachten linken **direct naar de detailpagina** in plaats van naar een zoekopdracht: één tik minder, en ze werken ook zonder JavaScript.

---

## 1. Doel

Zoeken is de enige ingang van de site (geen merkpagina's of filters in de MVP). Het beantwoordt drie vragen:
1. **"Waar vind ik schoen X?"** Zo snel mogelijk naar de detailpagina, het liefst vanuit een suggestie tijdens het typen.
2. **"Welke bedoel ik precies?"** Versies en varianten uit elkaar houden: Vomero 18, Vomero 18 GORE-TEX, Vomero Plus, en de Vomero 17 die niet meer verkocht wordt.
3. **"Staat mijn schoen hier wel in?"** Eerlijk zijn over de dekking: welke merken er nu zijn, en wat later komt.

## 2. Startpagina (`/nl/`, `/en/`)

### 2.1 Inhoud in volgorde van belangrijkheid
| # | Element | Inhoud |
|---|---|---|
| 1 | **H1** | NL "Hardloopschoenen, eerlijk vergeleken." · EN "Running shoes, compared honestly." (`headingXL`, 700) |
| 2 | **Eén zin** | NL "Specs van het merk, oordelen van reviewers als bereik, en de drie schoenen die het meest op elkaar lijken." · EN "Brand specs, reviewer scores shown as ranges, and the three most similar shoes." (`body`, content.secondary) |
| 3 | **Zoekveld** | Zichtbaar label "Zoek een schoen" / "Search for a shoe" (`label`). Placeholder "Merk, model of versie" / "Brand, model or version". Primaire knop "Zoek" / "Search" rechts van het veld |
| 4 | **Voorbeelden** | "Bijvoorbeeld" / "For example" + 3 links als chips (44 px): directe links naar detailpagina's, één per startmerk (bijv. Pegasus 42, Velocity Nitro 4, Endorphin Speed 5; definitieve keuze uit de echte data bij de build) |
| 5 | **Dekking** | `caption`: NL "Nu in Comparun: {n} wegschoenen van Nike, Puma en Saucony. Specs en beschikbaarheid worden elke dag bijgewerkt." + links "Bekijk alle schoenen" · "Hoe we werken". EN "Now in Comparun: {n} road shoes from Nike, Puma and Saucony. Specs and availability are updated daily." + "See all shoes" · "How we work" |

Niets anders: geen uitgelichte schoenen, geen ranglijsten, geen illustratie. De vraag op deze pagina is "welke schoen zoek je?".

- De header op de startpagina heeft **geen zoekknop** (het veld staat al in beeld): mobiel alleen het woordmerk en het menu (☰), desktop het woordmerk, de menu-items en de taal (design system §8.27).
- **Geen autofocus op mobiel** (het toetsenbord zou de zin en de voorbeelden bedekken); wel op desktop (≥ 1136 px).
- Het getal `{n}` en de merkenlijst komen uit de build (dezelfde data als de site); geen vast getal in de tekst.

### 2.2 Gedrag
- Typen opent de **suggesties** (§3) direct onder het veld, in de pagina (geen overlay op de startpagina). De voorbeelden en de dekkingszin schuiven omlaag.
- **Enter** of **"Zoek"** zonder gekozen suggestie: naar `/nl/zoeken?q=…`.
- Leeg veld + Enter: niets doen (geen lege resultatenpagina); de focus blijft in het veld.

## 3. Suggesties tijdens typen (`SearchSuggestions`, alleen met JavaScript)

### 3.1 Wanneer en wat
- Vanaf **2 tekens** (na trimmen), **debounce 150 ms**, aanroep van `search_shoes(q, lang, country, limit = 6)`.
- Maximaal **6 suggesties**, in de volgorde van de database (data-model §6: naam, merk, aliassen, codes, tikfouten; gearchiveerde schoenen lager).
- **Laatste optie altijd**: "Alle resultaten voor 'vomero'" (EN "All results for 'vomero'"), ook bij minder dan 6 treffers. Zo bereik je de resultatenpagina ook met het toetsenbord.

### 3.2 Anatomie van een suggestie
```
┌──────┐ Vomero 18                         ← body 16/24, 500
│ foto │ Nike                              ← caption, content.secondary
└──────┘
┌──────┐ Vomero 17
│ foto │ Nike · Niet meer verkrijgbaar     ← archief: in dezelfde regel
└──────┘
```
- Thumb 40 × 40 op het fotovlak (radius 8), rij min. 56 px hoog, hele rij tikbaar.
- **Geen kerncijfers of beschikbaarheid** in suggesties: het doel is herkennen en kiezen, niet vergelijken. Dat houdt de lijst rustig en de aanroep klein.
- **Geen markering van de getypte letters** (geen vet, geen kleur): bij 6 regels helpt het niet, en bij tikfouten klopt het niet.
- Varianten staan met hun volledige naam ("Vomero 18 GORE-TEX"), zodat ze niet met de basisversie verward worden.

### 3.3 Tikfouten
- Geeft de database alleen **vage treffers** (`match_kind = fuzzy` voor alle resultaten, §9), dan staat boven de opties een groepslabel (geen optie): "Geen exacte treffer. Bedoelde je:" (EN "No exact match. Did you mean:"). De opties zelf zijn dezelfde rijen.

### 3.4 Geen treffer, laden, fout
| Situatie | Gedrag |
|---|---|
| **Geen treffer** | De lijst toont één niet-kiesbare regel: "Geen schoen gevonden voor 'xyz'." plus de optie "Zoeken" (gaat naar de resultatenpagina met de volledige lege staat en tips) |
| **Laden** | Vorige suggesties blijven staan tot de nieuwe er zijn (geen flikkeren). Is er nog niets en duurt het > 300 ms: één regel "Zoeken…" met `aria-busy="true"` op de lijst. Geen skelet in de suggesties |
| **Database onbereikbaar** (fout of > 3 s) | Stil terugvallen op de fallback-index (§5): suggesties uit de namenlijst. Onderaan de lijst een regel in `caption`: "Beperkt zoeken: alleen op naam." |
| **Ook de index faalt** | Eén regel: "Zoeken lukt nu niet. Probeer het zo opnieuw." Enter gaat nog wel naar de resultatenpagina (die het opnieuw probeert) |

### 3.5 Toetsenbord, tik en ARIA (combobox-patroon, WAI-ARIA APG "Combobox with listbox popup")
- `<input type="search" role="combobox" aria-autocomplete="list" aria-expanded aria-controls="sugg" aria-activedescendant>`; `enterkeyhint="search"`, `autocomplete="off"`, `autocapitalize="none"`, `spellcheck="false"`.
- De lijst: `<ul role="listbox" id="sugg" aria-label="Suggesties">` met `role="option"` per rij. Opties bevatten **geen** links of knoppen; kiezen gebeurt via JS (navigeren naar de detail-URL). Het groepslabel bij tikfouten is een `role="group"` met `aria-label`.
- **↓/↑** verplaatst de actieve optie (de focus blijft in het veld); **Enter** op een optie opent die; **Enter** zonder actieve optie gaat naar de resultatenpagina; **Esc** sluit de lijst, een tweede Esc wist het veld; **Tab** verlaat het veld en sluit de lijst.
- Actieve optie: achtergrond `accent.subtle`, plus een balk van 2 px links in `accent.default` (kleur is niet de enige drager: de vorm verandert ook).
- **Live-regio** (`aria-live="polite"`, verborgen): "6 suggesties. Gebruik de pijltjestoetsen om te kiezen." Alleen melden als het aantal verandert, niet bij elke toetsaanslag. Bij geen treffer: "Geen schoen gevonden."
- **Wisknop** ✕ rechts in het veld (44 × 44, naam "Wis zoekopdracht"), alleen zichtbaar met inhoud; zet de focus terug in het veld.

### 3.6 Zoeken vanuit andere pagina's (header)
- **Mobiel**: de zoekknop (Base Web-icoon `search`, 44 px, naam "Zoeken", naast de menuknop) opent een **volledig scherm** (`Layer` als Modal in volle grootte) met het veld bovenaan (autofocus, het toetsenbord gaat open), een sluitknop ✕ en de suggesties eronder. Esc of ✕ sluit en zet de focus terug op de zoekknop.
- **Desktop**: het veld staat inline in de header (360 px breed); de suggesties openen als popover eronder (schaduw `elevation.overlay`; in donker een rand).
- **Zonder JavaScript** is de zoekknop een link naar `/nl/zoeken`.

## 4. Resultatenpagina (`/nl/zoeken?q=`, `/en/search?q=`)

### 4.1 Inhoud in volgorde van belangrijkheid
| # | Element | Inhoud |
|---|---|---|
| 1 | **Zoekveld** | Gevuld met `q`, met suggesties. Geen autofocus op mobiel |
| 2 | **H1** | "Resultaten voor 'vomero'" / "Results for 'vomero'". Opgemaakt als `headingL` (dit is een gebruikspagina; de 700-H1 is voor de naam van een schoen) |
| 3 | **Telregel** | `bodyS`, content.secondary: "5 schoenen · beschikbaarheid bij het merk in NL" / "5 shoes · availability at the brand in NL". Het land volgt de landkeuze (IA §7) |
| 4 | **Melding** (alleen indien nodig) | Tikfout (§4.3) of beperkt zoeken (§5) |
| 5 | **Lijst verkrijgbaar** | `ShoeRow`'s (§4.2), volgorde van de database |
| 6 | **Lijst archief** | H2 "Niet meer verkrijgbaar" + `caption` "Nog te bekijken en te vergelijken, maar niet meer te koop bij het merk." + `ShoeRow`'s met archieflabel |
| 7 | **Meer** | Bij > 20 resultaten: knop "Toon meer" (secundair), laadt de volgende 20. Geen paginering in de URL |

Archief **lager en gemarkeerd** (data-model §6): in een eigen groep onder de verkrijgbare schoenen, ook als de database een gearchiveerde schoen hoger zou rangschikken. Reden: wie "pegasus" zoekt, wil eerst de schoen die nu te koop is; de Pegasus 41 blijft vindbaar en is duidelijk anders gemarkeerd. Zijn er alleen gearchiveerde treffers, dan staat de archiefgroep direct onder de telregel (met dezelfde kop).

### 4.2 Resultaatrij (`ShoeRow`)
```
┌───────┐ Nike                                   ← bodyS, content.secondary
│ foto  │ Vomero 18                              ← body 16/24, 500
│ 56×56 │ Demping 8–10 /10 · Drop 10 mm          ← bodyS, tabular-nums
└───────┘ ● Op voorraad bij Nike in NL           ← bodyS, punt in positive
```
- **Hele rij is één link** naar de detailpagina (min. 72 px hoog, lijnen `border.subtle` ertussen). Toegankelijke naam: de zichtbare tekst in volgorde ("Nike Vomero 18, Demping 8 tot 10 van 10, Drop 10 mm, Op voorraad bij Nike in Nederland").
- **Kerncijfers**: altijd **demping** (subjectief, het eerste kerncijfer van de detailpagina) en **drop** (objectief, altijd aanwezig: verplicht veld). Ontbreekt demping: "Demping nog onbekend". Geen bronlabels in de rij: die staan op de detailpagina; een bereik heet hier al een bereik.
- **Beschikbaarheid** voor het gekozen land, alleen van de merkwebsite (D19). Samengevat over heren en dames: "op voorraad" als minstens één van beide op voorraad is (zelfde logica als "minstens één maat of kleur", A8.1). Heeft de bezoeker eerder heren of dames gekozen (localStorage), dan geldt alleen die.
  | Status | NL | EN | Punt |
  |---|---|---|---|
  | op voorraad | Op voorraad bij Nike in NL | In stock at Nike in NL | positive |
  | nu niet op voorraad | Nu niet op voorraad bij Nike in NL | Currently out of stock at Nike in NL | warning |
  | niet op merkwebsite | Niet op de website van Nike voor NL | Not on Nike's website for NL | geen |
  | onbekend | Beschikbaarheid onbekend | Availability unknown | warning |
  | archief | Niet meer verkrijgbaar | No longer available | geen (tekst content.secondary) |
- Geen prijs in de rij (beschikbaarheid boven prijs, brief; en de rij blijft kort).
- Foto: thumb 56 × 56 op het fotovlak, `loading="lazy"` vanaf de 5e rij, vaste afmetingen (geen CLS). Geen foto: leeg fotovlak.

### 4.3 Tikfout ("bedoelde je…")
```
Geen exacte treffer voor 'vomoro'.
Bedoelde je vomero?                ← link, zoekt opnieuw met 'vomero'
```
- Een `InlineNotice` (§8.23) boven de lijst, gevolgd door de vage treffers (die er meestal al zijn).
- Levert de database geen verbeterde zoekterm (`did_you_mean` leeg) maar wel vage treffers: "Geen exacte treffer voor 'vomoro'. Dit lijkt er het meest op:".
- De link "vomero" vervangt `q` in de URL (`history.pushState`), zodat terug werkt.

### 4.4 Geen resultaat
```
Geen schoen gevonden voor 'clifton'
Comparun heeft nu wegschoenen van Nike, Puma en Saucony.
Adidas, Asics, HOKA, New Balance en On volgen later.

Probeer:
· een model zonder versienummer, bijv. "Pegasus"
· de productcode van het merk, bijv. "HM6803"

Bijvoorbeeld  [Pegasus 42] [Velocity Nitro 4] [Endorphin Speed 5]
```
- H1 "Geen schoen gevonden voor 'xyz'" (`headingL`).
- **Merk dat later komt**: bevat de zoekterm een merknaam uit de brief die nog niet in de data zit (lijst uit de build: merken met `wave` ≠ 1), dan als eerste zin: "HOKA staat nog niet in Comparun. We beginnen met Nike, Puma en Saucony; HOKA volgt later." Wij raden niet welk model iemand bedoelt.
- **Trail**: bevat de zoekterm "trail" (of een bekend trailmodel uit de aliassen), dan: "Trailschoenen volgen na de eerste versie. Nu staan alleen wegschoenen in Comparun." (A5.4).
- Geen "meld een ontbrekende schoen"-formulier in de MVP (geen server; zie open punt 3).

### 4.5 Laden
- De pagina zelf is statisch en direct zichtbaar (veld, H1 met de zoekterm uit de URL).
- Duurt de aanroep > 300 ms: **3 skeletrijen** (DS §8.18: grijze blokken met de maat van een `ShoeRow`, geen animatie), telregel "Zoeken…", `aria-busy="true"` op de lijst. Onder 300 ms geen skelet (geen flits).
- Na 3 s zonder antwoord: annuleren en terugvallen op de fallback-index (§5).

### 4.6 Zonder JavaScript
- Het formulier is een gewoon `GET`-formulier naar `/nl/zoeken`; de statische pagina kan `q` dan niet lezen.
- De pagina bevat een `<noscript>`-blok (`InlineNotice`): "Zoeken werkt met JavaScript. Je kunt ook alle schoenen bekijken, per merk." met de link naar **Alle schoenen** (`/nl/schoenen`, D30), plus de voorbeelden. De lijst zelf staat niet meer op deze pagina: dat houdt de zoekpagina licht, en "Alle schoenen" werkt zonder JS.

### 4.7 Lege zoekterm
`/nl/zoeken` zonder `q`: het veld (met focus op desktop), geen H1-tekst met zoekterm maar "Zoek een schoen", en de voorbeelden. Geen lege lijst.

## 5. Fout: database onbereikbaar (fallback-index)

ADR-0006: Supabase Free pauzeert na een week zonder activiteit, en een aanroep kan falen. De site moet dan blijven zoeken.

| Laag | Wat | Wanneer |
|---|---|---|
| 1 | `search_shoes` in de database | Altijd eerst |
| 2 | **Fallback-index**: `/{lang}/search-index.json` uit de build: per schoen slug, naam, merk, aliassen, productcodes (style), verkoopstatus en thumb-URL | Bij een HTTP-fout, netwerkfout of na 3 s. Wordt pas dan opgehaald (ca. 5 KB gecomprimeerd bij 150 schoenen) |
| 3 | Foutstaat | Als ook de index niet laadt |

**Met de fallback-index** (`InlineNotice` boven de lijst):
> Zoeken werkt nu beperkt. Je ziet resultaten uit een eenvoudige lijst met namen; tikfouten vangen we nu niet op.
> EN: Search is limited right now. These results come from a simple list of names; typos aren't caught at the moment.

- Matching in de browser: genormaliseerd (kleine letters, accenten weg, spaties en streepjes genegeerd), elk woord van de zoekterm moet voorkomen in naam, merk, alias of code. Volgorde: naam begint met de zoekterm, dan de rest alfabetisch; archief in de eigen groep.
- **Rijen zonder kerncijfers en beschikbaarheid** (die zitten niet in de index): alleen merk, naam en, bij archief, "Niet meer verkrijgbaar". De detailpagina is vooraf gerenderd en werkt gewoon.

**Foutstaat** (ook de index faalt):
```
Zoeken lukt nu niet
Probeer het over een minuut opnieuw.      [ Opnieuw ]
Bijvoorbeeld  [Pegasus 42] [Velocity Nitro 4] [Endorphin Speed 5]
```
- EN: "Search isn't working right now" / "Try again in a minute." / "Try again".
- **Offline** (`navigator.onLine === false`): "Je lijkt offline te zijn. Zoeken werkt weer zodra je verbinding hebt." / "You seem to be offline. Search will work again once you're connected."
- Geen rood vlak en geen pictogram: de kop is de melding. Geen technische details (geen statuscode).
- Onder de voorbeelden de link "Bekijk alle schoenen" / "See all shoes" (D30): die pagina is vooraf gerenderd en werkt ook als de database niet bereikbaar is.
- Na "Opnieuw" gaat de focus naar de H1 van het resultaat (of van de foutstaat als het weer mislukt).

## 6. States (overzicht)

| State | Startpagina | Suggesties | Resultatenpagina |
|---|---|---|---|
| Leeg | Veld, zin, voorbeelden, dekking | Gesloten | "Zoek een schoen" + voorbeelden (§4.7) |
| Laden | – | Vorige blijven; na 300 ms "Zoeken…" | Na 300 ms 3 skeletrijen |
| Resultaten | – | Max. 6 + "Alle resultaten" | Verkrijgbaar, dan archiefgroep |
| Alleen archief | – | Rijen met "Niet meer verkrijgbaar" | Archiefgroep direct onder de telregel |
| Tikfout | – | Groepslabel "Bedoelde je:" | Melding met "Bedoelde je …?" + vage treffers |
| Geen resultaat | – | "Geen schoen gevonden" + "Zoeken" | Lege staat met dekking, tips, voorbeelden (§4.4) |
| Merk volgt later / trail | – | Als geen resultaat | Eerste zin benoemt merk of trail |
| Database onbereikbaar | – | Fallback-index, regel "Beperkt zoeken" | Fallback-index + melding (§5) |
| Alles faalt / offline | – | "Zoeken lukt nu niet" | Foutstaat met "Opnieuw" |
| Zonder JS | Formulier werkt (GET) | Geen suggesties | `<noscript>`-melding met link naar Alle schoenen |

## 7. Wireframes

### 7.1 Mobiel (375 px): start, en start tijdens typen
```
┌─────────────────────────────────────────┐   ┌─────────────────────────────────────────┐
│ Comparun                           [☰]  │   │ Comparun                           [☰]  │
├─────────────────────────────────────────┤   ├─────────────────────────────────────────┤
│                                         │   │ Hardloopschoenen, eerlijk vergeleken.   │
│ Hardloopschoenen, eerlijk               │   │ Specs van het merk, oordelen van …      │
│ vergeleken.                             │ H1│ Zoek een schoen                         │
│ Specs van het merk, oordelen van        │   │ ┌────────────────────────────┐┌──────┐  │
│ reviewers als bereik, en de drie        │   │ │🔍 vomero                 ✕ ││ Zoek │  │
│ schoenen die het meest op elkaar lijken.│   │ └────────────────────────────┘└──────┘  │
│                                         │   │ ┌─────────────────────────────────────┐ │
│ Zoek een schoen                         │   │ │▢ Vomero 18                          │ │
│ ┌────────────────────────────┐┌──────┐  │   │ │  Nike                               │ │ actief:
│ │🔍 Merk, model of versie    ││ Zoek │  │   │ │▢ Vomero 18 GORE-TEX                 │ │ accent.subtle
│ └────────────────────────────┘└──────┘  │48 │ │  Nike                               │ │ + balk 2 px
│                                         │   │ │▢ Vomero Plus                        │ │
│ Bijvoorbeeld                            │   │ │  Nike                               │ │
│ [Pegasus 42] [Velocity Nitro 4]         │44 │ │▢ Vomero 17                          │ │
│ [Endorphin Speed 5]                     │   │ │  Nike · Niet meer verkrijgbaar      │ │
│                                         │   │ │  Alle resultaten voor 'vomero'  →   │ │
│ Nu in Comparun: 42 wegschoenen van      │cap│ └─────────────────────────────────────┘ │
│ Nike, Puma en Saucony. … Hoe we werken  │   │ Bijvoorbeeld …                          │
└─────────────────────────────────────────┘   └─────────────────────────────────────────┘
```

### 7.2 Mobiel: resultaten
```
┌─────────────────────────────────────────┐
│ Comparun                     [🔍]  [☰]  │
├─────────────────────────────────────────┤
│ ┌───────────────────────────────────┐   │
│ │🔍 pegasus                       ✕ │   │ veld 48
│ └───────────────────────────────────┘   │
│ Resultaten voor 'pegasus'               │ H1 als headingL
│ 4 schoenen · beschikbaarheid bij het    │ bodyS
│ merk in NL                              │
│ ─────────────────────────────────────── │
│ ┌─────┐ Nike                            │
│ │foto │ Pegasus 42                      │
│ └─────┘ Demping 6–8 /10 · Drop 10 mm    │
│         ● Op voorraad bij Nike in NL    │ rij ≥ 72, hele rij link
│ ─────────────────────────────────────── │
│ ┌─────┐ Nike                            │
│ │foto │ Pegasus Plus                    │
│ └─────┘ Demping 6–7 /10 · Drop 10 mm    │
│         ● Nu niet op voorraad bij Nike… │
│ ─────────────────────────────────────── │
│ ┌─────┐ Nike                            │
│ │foto │ Pegasus 42 GORE-TEX             │
│ └─────┘ Demping nog onbekend · Drop 10  │
│         ● Op voorraad bij Nike in NL    │
│                                         │
│ Niet meer verkrijgbaar                  │ H2
│ Nog te bekijken en te vergelijken, maar │ caption
│ niet meer te koop bij het merk.         │
│ ┌─────┐ Nike                            │
│ │foto │ Pegasus 41                      │
│ └─────┘ Demping 6–8 /10 · Drop 10 mm    │
│         Niet meer verkrijgbaar          │ content.secondary
└─────────────────────────────────────────┘
```

### 7.3 Desktop (≥ 1136 px)
```
┌──────────────────────────────────────────────────────────────────────────────┐
│ Comparun            [🔍 Zoek een schoen…                ]              EN    │
├──────────────────────────────────────────────────────────────────────────────┤
│              Start: kolom van 6/12 (max. 560 px), gecentreerd,               │
│              begint op ca. 20% van de hoogte. Zelfde volgorde als mobiel.    │
│              Suggesties als popover onder het veld (max. 6 + "Alle …").      │
├──────────────────────────────────────────────────────────────────────────────┤
│  Resultaten: kolom van 8/12 (max. 752 px), links uitgelijnd met de header.  │
│  Rij: foto 72 × 72, daarnaast merk/naam; kerncijfers en status op één regel │
│  als er plaats is: "Demping 8–10 /10 · Drop 10 mm      ● Op voorraad …"     │
└──────────────────────────────────────────────────────────────────────────────┘
```
- Op de resultatenpagina staat het veld in de header (desktop) en niet nog eens in de pagina.
- Tablet (600–1135): als mobiel, kolom max. 752 px.

## 8. Teksten (EN + NL)

| Sleutel | NL | EN |
|---|---|---|
| `start.h1` | Hardloopschoenen, eerlijk vergeleken. | Running shoes, compared honestly. |
| `start.lead` | Specs van het merk, oordelen van reviewers als bereik, en de drie schoenen die het meest op elkaar lijken. | Brand specs, reviewer scores shown as ranges, and the three most similar shoes. |
| `search.label` | Zoek een schoen | Search for a shoe |
| `search.placeholder` | Merk, model of versie | Brand, model or version |
| `search.submit` | Zoek | Search |
| `search.clear` | Wis zoekopdracht | Clear search |
| `search.examples` | Bijvoorbeeld | For example |
| `start.coverage` | Nu in Comparun: {n} wegschoenen van {merken}. Specs en beschikbaarheid worden elke dag bijgewerkt. | Now in Comparun: {n} road shoes from {brands}. Specs and availability are updated daily. |
| `sugg.all` | Alle resultaten voor '{q}' | All results for '{q}' |
| `sugg.fuzzy` | Geen exacte treffer. Bedoelde je: | No exact match. Did you mean: |
| `sugg.none` | Geen schoen gevonden voor '{q}'. | No shoe found for '{q}'. |
| `sugg.loading` | Zoeken… | Searching… |
| `sugg.limited` | Beperkt zoeken: alleen op naam. | Limited search: names only. |
| `sugg.count` (live) | {n} suggesties. Gebruik de pijltjestoetsen om te kiezen. | {n} suggestions. Use the arrow keys to choose. |
| `results.h1` | Resultaten voor '{q}' | Results for '{q}' |
| `results.count` | {n} schoenen · beschikbaarheid bij het merk in {land} | {n} shoes · availability at the brand in {country} |
| `results.archive.h2` | Niet meer verkrijgbaar | No longer available |
| `results.archive.note` | Nog te bekijken en te vergelijken, maar niet meer te koop bij het merk. | Still here to view and compare, but no longer sold by the brand. |
| `results.more` | Toon meer | Show more |
| `row.cushioning` | Demping {min}–{max} /10 | Cushioning {min}–{max} /10 |
| `row.cushioning.none` | Demping nog onbekend | Cushioning not yet known |
| `row.drop` | Drop {n} mm | Drop {n} mm |
| `typo.suggest` | Geen exacte treffer voor '{q}'. Bedoelde je {suggestie}? | No exact match for '{q}'. Did you mean {suggestion}? |
| `typo.closest` | Geen exacte treffer voor '{q}'. Dit lijkt er het meest op: | No exact match for '{q}'. These are the closest: |
| `empty.h1` | Geen schoen gevonden voor '{q}' | No shoe found for '{q}' |
| `empty.coverage` | Comparun heeft nu wegschoenen van {merken}. {later} volgen later. | Comparun currently has road shoes from {brands}. {later} will follow. |
| `empty.brandLater` | {merk} staat nog niet in Comparun. We beginnen met {merken}; {merk} volgt later. | {brand} isn't in Comparun yet. We're starting with {brands}; {brand} will follow. |
| `empty.trail` | Trailschoenen volgen na de eerste versie. Nu staan alleen wegschoenen in Comparun. | Trail shoes will follow after the first version. For now, Comparun only has road shoes. |
| `empty.tips` | Probeer een model zonder versienummer (bijv. "Pegasus") of de productcode van het merk (bijv. "HM6803"). | Try a model without the version number (e.g. "Pegasus") or the brand's product code (e.g. "HM6803"). |
| `limited.notice` | Zoeken werkt nu beperkt. Je ziet resultaten uit een eenvoudige lijst met namen; tikfouten vangen we nu niet op. | Search is limited right now. These results come from a simple list of names; typos aren't caught at the moment. |
| `error.h1` | Zoeken lukt nu niet | Search isn't working right now |
| `error.body` | Probeer het over een minuut opnieuw. | Try again in a minute. |
| `error.retry` | Opnieuw | Try again |
| `error.offline` | Je lijkt offline te zijn. Zoeken werkt weer zodra je verbinding hebt. | You seem to be offline. Search will work again once you're connected. |
| `nojs.note` | Zoeken werkt met JavaScript. Je kunt ook alle schoenen bekijken, per merk. | Search needs JavaScript. You can also see all shoes, by brand. |
| `allShoes.link` | Bekijk alle schoenen | See all shoes |

Getallen en namen met `Intl` in de paginataal (DS §4). Merkenlijsten als opsomming met "en"/"and" (`Intl.ListFormat`).

## 9. Wat frontend van backend nodig heeft (aanvulling op het contract, data-model §6 en §11)
De zoekbalk roept één databasefunctie aan (ADR-0006). Voorstel voor de uitvoer van `search_shoes(q, lang, country, gender?, limit, offset)`, als uitbreiding van `ShoeSummary` (wijziging datacontract, via de PM):
- `slug`, `display_name`, `brand`, `image` (thumb-URL), `sales_status`;
- `cushioning`: `{ min, max, source_count }` of leeg;
- `drop_mm` en `drop_is_estimate`;
- `availability` voor het gevraagde land: `op_voorraad` / `nu_niet_op_voorraad` / `niet_op_merkwebsite` / `onbekend`, samengevat over gender (of voor de meegegeven gender);
- `match_kind` per resultaat: `exact`, `prefix`, `alias`, `code` of `fuzzy` (voor het label "Bedoelde je");
- `did_you_mean`: een verbeterde zoekterm of leeg (bijv. het dichtstbijzijnde modelnaam-token via trigram);
- `total` (aantal treffers, voor de telregel en "Toon meer").
- Ranking: gearchiveerd lager (data-model §6). De UI groepeert daarnaast zelf (§4.1).
- Een parameter `archive_rank = lower | equal` voor de sheet "mijn schoen" op de vergelijkingspagina, waar oude schoenen juist gezocht worden ([compare.md §5](compare.md)).
- **Build-artefacten**: `/{lang}/search-index.json` (§5) en de lijst van alle schoenen per merk voor de pagina "Alle schoenen" (D30).
- Prestatie: ≤ 500 ms (ADR-0006); de UI annuleert na 3 s.

## 10. Open punten
1. ~~Pagina "Alle schoenen"~~: **besloten (D30)**, als eenvoudige lijst ([IA §5.1](../information-architecture.md)).
2. **Datacontract**: de uitbreiding van `ShoeSummary` in §9 (kerncijfers, beschikbaarheid per land, `match_kind`, `did_you_mean`) gaat via de PM naar backend.
3. **"Meld een ontbrekende schoen"**: niet in de MVP (geen server, geen formulierdienst binnen €0 en AVG). Kan later via de contactregel op "Hoe we werken".
4. **Voorbeeldschoenen** op de startpagina: UX stelt per startmerk één bekende, verkrijgbare schoen voor; de definitieve keuze volgt uit de echte data. Geen PO-beslissing nodig, tenzij de PO een voorkeur heeft.
