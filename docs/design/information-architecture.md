# Informatiearchitectuur

_UX, 1 december 2026 (bijgewerkt na D19, D21, D22; issue #30; PO-review en D27–D32). Status: **voorgesteld**. Issues #25, #30._

Gerelateerd: [design system](design-system.md), schermspecs [detail](screens/detail.md), [zoeken](screens/search.md), [vergelijking](screens/compare.md), [Hoe we werken](screens/about.md), [privacy](screens/privacy.md), [jargon](jargon.md). Bronnen: brief (MVP-scope), besluitenlog (A2.6, A7, A8, A10, D19, D22, D24, D25, D27–D32), ADR-0006, data-model §6, §8 en §11.

**Bijgewerkt na de PO-review (D27–D32)**
- **Navigatie**: header met hamburgermenu (D31), footer en taalbanner (D32), §4.
- **Pagina "Alle schoenen"** besloten (D30), §2 en §5.1.
- **Privacyverklaring** als eigen pagina (D32, brief punt 8), §2.
- **Land wordt afgeleid** en in de pagina bevestigd; geen landtabs en geen landbanner meer (D27), §7.

---

## 1. Vragen van de loper → pagina's

| Vraag | Pagina |
|---|---|
| "Ik ken een schoen, waar vind ik alles?" | Zoeken → Detail (of Alle schoenen → Detail) |
| "Is dit mijn soort schoen, kan ik hem kopen, wat vinden reviewers?" | Detail |
| "Wat lijkt erop, en hoe verhouden ze zich?" | Detail (top 3) → Vergelijking |
| "Hoe verhoudt hij zich tot mijn huidige (oude) schoen?" | Vergelijking + Mijn schoen |
| "Kan ik deze cijfers vertrouwen? Wat doet AI hier?" | Hoe we werken |
| "Wat gebeurt er met mijn gegevens?" | Privacy |

Geen merkpagina's, categorieën, filters of ranglijsten in de MVP. "Alle schoenen" is een eenvoudige lijst per merk, geen filter (D30).

## 2. Paginastructuur

```
/                         → doorverwijzing naar /nl/ of /en/
/{lang}/                  Start: zoeken
/{lang}/{zoeken}?q=       Zoekresultaten (statisch; JS leest q en zoekt in de database;
                          zonder JS: verwijzing naar Alle schoenen)
/{lang}/{schoenen}        Alle schoenen, per merk (D30)
/{lang}/{schoenen}/{slug} Detail
/{lang}/{vergelijk}/{slug} Vergelijking: deze schoen + top 3 (+ mijn schoen)
/{lang}/{over}            Hoe we werken (D25), met de sectie over AI (#ai)
/{lang}/privacy           Privacyverklaring (D32)
404 per taal
```

"Mijn schoen" is **geen eigen pagina** maar een keuze die in de browser wordt onthouden en als kolom in de vergelijking verschijnt (A10, §6). Later kan het een menu-item worden (D31).

## 3. URL-structuur

| Pagina | Engels | Nederlands |
|---|---|---|
| Start | `/en/` | `/nl/` |
| Zoeken | `/en/search?q=pegasus` | `/nl/zoeken?q=pegasus` |
| Alle schoenen | `/en/shoes` | `/nl/schoenen` |
| Detail | `/en/shoes/nike-vomero-18` | `/nl/schoenen/nike-vomero-18` |
| Vergelijking | `/en/compare/nike-vomero-18` | `/nl/vergelijk/nike-vomero-18` |
| Vergelijking met gedeelde schoen | `/en/compare/nike-vomero-18?mine=nike-pegasus-40` | `/nl/vergelijk/nike-vomero-18?mine=nike-pegasus-40` |
| Hoe we werken | `/en/about` | `/nl/over` |
| Privacy | `/en/privacy` | `/nl/privacy` |

Ankers op "Hoe we werken" zijn in beide talen gelijk: `#data`, `#reviews`, `#ai`, `#estimates`, `#likeness`, `#availability`, `#money`, `#contact` (about.md §2). AI-labels linken naar `#ai`; de vergelijkingspagina linkt naar `#likeness`. Ankers op de privacypagina: `#browser`, `#cookies`, `#statistics`, `#hosting`, `#links`, `#contact` (privacy.md §2).

Regels:
- **Slug is in beide talen gelijk** en komt uit het datamodel (`shoe_version.slug`). Het pad-segment is vertaald.
- **Taal wisselen** behoudt de pagina: `/nl/schoenen/x` ↔ `/en/shoes/x`, inclusief query en anker.
- Elke pagina heeft `<link rel="alternate" hreflang="nl|en|x-default">` en een canonical URL.
- **Land staat niet in de URL.** Het bepaalt alleen de beschikbaarheid bij de merkwebsite, de adviesprijs en het land in de AI-vraag (D19); alle drie landen staan in de HTML.
- **Maat en heren/dames staan niet in de URL**; het zijn voorkeuren in de browser. Uitzondering voor delen: `?gender=dames` mag de switch vooraf zetten.
- Gearchiveerde schoenen houden hun URL. Een onbekende slug geeft een 404 met een zoekveld en een link naar "Alle schoenen".
- `/` verwijst door op basis van de browsertaal (nl → `/nl/`, anders `/en/`), met links als terugval (ADR-0006).

## 4. Navigatie

### 4.1 Header (`AppHeader`, design system §8.27)
Base Web App Nav Bar, op elke pagina.
```
Mobiel en tablet (< 1136 px)                  Desktop (≥ 1136 px)
┌──────────────────────────────────┐          ┌──────────────────────────────────────────────────────────┐
│ Comparun               [🔍] [☰]  │          │ Comparun  Alle schoenen  Hoe we werken  [🔍 Zoek…] [NL|EN]│
└──────────────────────────────────┘          └──────────────────────────────────────────────────────────┘
```
- **Woordmerk** "Comparun" links (link naar start).
- **Mobiel**: zoekknop en menuknop (☰) rechts. Op de startpagina **geen zoekknop** (het veld staat al in beeld). Zoeken blijft buiten het menu (D31).
- **Desktop**: menu-items naast het woordmerk (Alle schoenen, Hoe we werken; later Mijn schoen), zoekveld inline (niet op de startpagina), taal rechts (NL | EN). Geen menuknop.
- **Verbergt bij omlaag scrollen** en komt terug bij omhoog scrollen, op mobiel en tablet (D32). Op de detailpagina beweegt de sticky tabbalk mee (design system §8.27, detail §5.1).

### 4.2 Menu (`MenuDrawer`, design system §8.28)
Drawer vanaf rechts, alleen < 1136 px:
1. **Alle schoenen**
2. **Hoe we werken**
3. _(later: Mijn schoen)_
4. onderaan: **Taal** (Nederlands | English) en **Land** (NL | BE | DE)

Privacy staat niet in het menu maar in de footer: het is geen taak, en het menu blijft kort.

### 4.3 Footer (`Footer`, design system §8.29)
Op elke pagina:
- Links: Alle schoenen · Hoe we werken · Zo gebruiken we AI (`/{over}#ai`) · Privacy
- "Comparun is een hobbyproject. Geen advertenties, geen affiliatelinks."
- Contact: `[contactadres]` (projectadres; de PO maakt het aan, D32)
- Bronnen en de datum van de laatste data-update
- Taal (NL | EN) en land (NL | BE | DE)
- Credits: Schibsted Grotesk (OFL), Base Web-iconen (MIT)

### 4.4 Binnen de detailpagina
Tabbalk **onder de titel en de foto** (PO-review): Overzicht · Lijkt op · Reviews · Nieuw · Specs, in de volgorde van de pagina. Sticky onder de header (design system §8.16).

### 4.5 Uitgaande links
Naar de merkwebsite (productpagina), naar reviews en video's, en naar AI-assistenten via de AI-prijszoeker. Allemaal zonder affiliate- of trackingparameters, in hetzelfde tabblad, gemarkeerd met ↗. Links naar AI-assistenten met `rel="noopener noreferrer"`.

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
│ Of bekijk alle schoenen  │        │ │  Alle resultaten  → │ │
└─────────────────────────┘        │ └─────────────────────┘ │
                                   └─────────────────────────┘
```
Volledige spec: [screens/search.md](screens/search.md).

1. **Start**: één zoekveld, een zin over wat de site doet, 3 voorbeelden die direct naar de detailpagina linken, een regel over de dekking met de link "Bekijk alle schoenen".
2. **Typen** (met JS): vanaf 2 tekens, debounce 150 ms, max. 6 suggesties plus "Alle resultaten". ARIA-combobox.
3. **Enter of "Zoek"**: naar `/{lang}/{zoeken}?q=…` (één statische pagina; JS leest `q`). **Zonder JS**: de pagina zegt dat zoeken JavaScript nodig heeft en linkt naar **Alle schoenen**.
4. **Resultatenlijst**: rij per schoen; gearchiveerde schoenen in een eigen groep eronder.
5. **Precies één treffer**: gewoon de resultatenpagina.
6. **Tikfout**: "Bedoelde je …?".
7. **Geen resultaat**: dekking, merken die later komen, tips, voorbeelden, link naar Alle schoenen.
8. **Database niet bereikbaar**: fallback-index uit de build; faalt ook die, dan de foutstaat met "Opnieuw" en de link naar Alle schoenen.

### 5.1 Alle schoenen (`/nl/schoenen`, `/en/shoes`) (D30)
Een eenvoudige, statische lijst; het vangnet zonder JavaScript en bij een storing van de zoekfunctie.
- H1 "Alle schoenen" / "All shoes"; telregel "{n} wegschoenen van {merken}" (`bodyS`, content.secondary).
- Per merk een H2, daaronder een lijst van links (Base Web List Item, 44 px, alleen tekst: geen foto's, geen cijfers, om de pagina licht te houden). Alfabetisch op naam; varianten direct onder de basisversie.
- Gearchiveerde schoenen staan in dezelfde merkgroep met "(niet meer verkrijgbaar)" erachter, in content.secondary.
- Geen filters, geen sortering, geen paginering (ca. 150 schoenen ≈ 10 KB HTML).
- States: geen (vooraf gerenderd). Leeg kan niet voorkomen.
- Gelinkt vanuit: het menu, de footer, de startpagina (dekkingsregel), de zoekpagina zonder JS en bij een fout, de 404.

## 6. Mijn schoen (A10, optioneel MVP-onderdeel)

```
Vergelijking  ──► "Voeg mijn schoen toe" ──► laag met zoekveld
                                              (ook archief, "Niet meer verkrijgbaar")
                                         ──► kies ──► kolom "Mijn schoen" in de tabel
                                                      (onthouden in de browser)
```
Volledige spec: [screens/compare.md §5](screens/compare.md).
- Ingang: "Voeg mijn schoen toe" op de detailpagina (gaat naar de vergelijking met de laag open, `#mijn-schoen`) en op de vergelijkingspagina.
- Zoekt in de hele catalogus inclusief archief, zonder het archief lager te zetten.
- Onthouden in localStorage (alleen de slug); verschijnt op elke vergelijkingspagina.
- Gedeelde link `?mine={slug}`: kolom "Gedeelde schoen".
- Zonder JS: geen knop en geen kolom.

## 7. Taal en land

**Taal**: volgt de URL. Eerste bezoek aan `/` → browsertaal. Wisselen via header (desktop), menu (mobiel) of footer; de keuze wordt onthouden.

**Land** (D27): bepaalt de beschikbaarheid bij het merk, de adviesprijs en het land in de AI-vraag. NL, BE of DE (A7.1).
- Volgorde: (1) eerder gekozen land (localStorage); (2) **afgeleid in de browser** uit de tijdzone (`Europe/Amsterdam` → NL, `Europe/Brussels` → BE, `Europe/Berlin` → DE) en de browsertaal (ADR-0006; geen IP); (3) standaard **NL**, ook op `/en/` (D22).
- **De detailpagina bevestigt het land**: "Beschikbaarheid in Nederland, op basis van je locatie. wijzig" (detail §3.2). Geen landtabs.
- **Wijzigen**: "wijzig" op de detailpagina, het menu (mobiel) of de footer. Alle plekken schrijven dezelfde voorkeur.
- Afgeleid land buiten NL/BE/DE: NL, met de zin "We tonen alleen Nederland, België en Duitsland."
- Er is geen Duitse UI; Duitsland krijgt Engels of Nederlands met de beschikbaarheid en adviesprijs voor Duitsland.

**Taalbanner bij het eerste bezoek** (brief MVP 5, design system §8.11): alleen voor **taal**, omdat het land al vanzelf goed staat (D27).
| Situatie | Bannertekst (in de doeltaal) | Knoppen |
|---|---|---|
| Op `/en/`, browsertaal Nederlands | "We zien dat je Nederlands spreekt. Comparun in het Nederlands bekijken?" | [Nederlands] [Stay in English] |
| Op `/nl/`, browsertaal geen Nederlands | "This page is in Dutch. View Comparun in English?" | [English] [Blijf in het Nederlands] |
| Browsertaal gelijk aan de paginataal | Geen banner | – |
- De tekst staat in de **doeltaal** (die leest de bezoeker het best), de "blijf"-knop in de huidige paginataal. `lang` op beide.
- Na een keuze of sluiten: niet opnieuw tonen (localStorage).
- Tijdens het bezoek blijft de banner bovenaan staan tot hij weg is; hij scrolt mee met de pagina (niet sticky).

## 8. Besloten
- **Naam**: Comparun (D24).
- **"Hoe we werken"** in de MVP (D25), met de AI-uitleg (`#ai`, D28) en het AI-model bij naam (Claude, D30).
- **Alle schoenen** als eenvoudige lijst (D30).
- **Land automatisch**, bevestigd in de pagina, met "wijzig" (D27).
- **Hamburgermenu** met taal en land; zoeken buiten het menu (D31).
- **Header verbergt bij scrollen**; **privacyverklaring** in de footer; **Cloudflare Web Analytics** zonder cookies; **contact** via een projectadres (D32).
- Standaardland voor `/en/` is NL (D22).

## 9. Open punten
- **Contactadres**: de PO maakt het projectadres aan; tot dan `[contactadres]` (D32).
- **"Mijn schoen" in het menu**: pas als de functie gebouwd is (A10).
