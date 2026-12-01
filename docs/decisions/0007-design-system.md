# ADR-0007: Design system: font en accentkleur

- **Status:** voorgesteld
- **Datum:** 2026-12-01
- **Betrokken:** UX designer, PM, frontend, QA, product owner

## Context
De site gebruikt **Base Web** (Uber) als referentie: grid, spacing, componentpatronen en toegankelijkheid (TEAM.md, afspraak Design). Base Web is geen dependency; frontend bouwt lichte CSS met onze tokens. Eigen invulling krijgen alleen **het font** en **de accentkleur**. Daarover gaat deze ADR. De rest van het systeem staat in [`docs/design/design-system.md`](../design/design-system.md) en [`tokens.json`](../design/tokens.json).

Eisen:
- **Font**: open licentie; **zelf te hosten** (geen Google Fonts of andere externe CDN, vanwege AVG en een extra verbinding); klein laadgewicht (JS-budget ~100 KB per pagina, LCP < 2,5 s); **tabular figures** (cijfers even breed, zodat kolommen en bereiken recht staan); tekens voor **NL, DE, ES en PL** (citaten van Correr una Maratón en Bieganie.pl).
- **Accentkleur**: contrast ≥ 4,5:1 als tekst in **licht én donker** thema (WCAG 2.2 AA); mag niet verward worden met statuskleuren (op voorraad = groen, waarschuwing = amber, fout = rood); rustig, data-gericht.

Hoe lees je dit? Per keuze staan 2–3 opties met voor- en nadelen. Onder "Beslissing" staat het advies van UX. De product owner kiest; daarna wordt de status "geaccepteerd".

## Opties

### Font
1. **Inter** (SIL Open Font License 1.1)
   - Voor: gemaakt voor schermen en kleine maten; duidelijke cijfers (6, 8, 9 goed te onderscheiden); `tnum` en open cijfervarianten; Latin Extended (Pools, Spaans, Duits); variabel font, dus één bestand voor alle gewichten; zeer breed getest in interfaces.
   - Nadeel: veel gebruikt, dus weinig eigen karakter. Volledig bestand is groot; subsetten is nodig (latin ≈ 50–60 KB, latin-ext apart en alleen geladen bij nodig, te meten door frontend).
2. **IBM Plex Sans** (SIL OFL 1.1)
   - Voor: meer karakter, technisch en betrouwbaar gevoel; `tnum`; Latin Extended; goed leesbaar.
   - Nadeel: breder, dus minder tekst en cijfers per regel op 375 px; per gewicht een eigen bestand (of een nieuwere variabele versie); iets zwaarder in totaal.
3. **Systeemfont** (San Francisco, Roboto, Segoe UI via `system-ui`)
   - Voor: 0 KB, geen laadtijd, alle tekens; de meeste systeemfonts hebben `tnum`.
   - Nadeel: elk toestel ziet er anders uit; geen eigen identiteit; cijferbreedte en -vorm verschillen per platform, dus tabellen lijnen per toestel anders uit.

Overwogen maar niet als optie: **Geist** (OFL, `tnum`), omdat de volledige tekenset en de OpenType-features alleen in de handmatige download zitten en de dekking voor Pools niet bevestigd is.

### Accentkleur
| Optie | Licht | Donker | Contrast licht / donker | Voor | Nadeel |
|---|---|---|---|---|---|
| **A. Kobaltblauw** | `#1E5BD6` | `#6EA1FF` | 6,0:1 / 7,3:1 | Blauw = "klikbaar" (sterkste conventie voor links); botst met geen enkele statuskleur; rustig | Weinig onderscheidend; ligt dicht bij Base Web |
| **B. Baanoranje** (kleur van de atletiekbaan) | `#C2410C` | `#FF8A4C` | 5,2:1 / 8,0:1 | Eigen karakter, sportief | Lijkt op een waarschuwing of fout; een bereik in oranje leest als "let op" |
| **C. Indigo** | `#5B3FD6` | `#A596FF` | 6,7:1 / 7,5:1 | Eigen, botst niet met statuskleuren | Paars betekent op het web "bezochte link"; minder duidelijk als klikbaar |

Contrast gemeten tegen de achtergrond `#FFFFFF` (licht) en `#121212` (donker).

## Beslissing
Advies UX: **Inter** en **kobaltblauw (optie A)**.

- **Inter**, omdat cijfers het belangrijkste zijn van de site: Inter heeft de best leesbare tabulaire cijfers op kleine schermen, dekt alle talen van onze citaten, en past met subsetten in het budget. We hosten het zelf, in twee subsets (latin altijd, latin-ext alleen op pagina's die het nodig hebben).
- **Kobaltblauw**, omdat het accent een functie heeft: "hier kun je iets mee" (link, focus, selectie) en "dit is de waarde" (de bereikbalk). Blauw doet dat zonder uitleg en kan niet verward worden met "op voorraad" (groen) of een waarschuwing. Eigen karakter halen we uit typografie en rust, niet uit kleur (visie PO).

## Gevolgen
- **Frontend**: Inter (variabel, WOFF2) zelf hosten, subsetten met behoud van `tnum`, `kern`, `case`; latin-subset preloaden; `font-display: swap` met een metrisch aangepaste fallback. Tokens uit `tokens.json` als CSS custom properties, licht en donker via `prefers-color-scheme`. Geen externe font- of CSS-CDN.
- **QA**: contrast in beide thema's meten (axe/Lighthouse); fontgrootte en LCP meten in de prestatiecheck; controleren dat Poolse tekens in citaten correct renderen.
- **Licentie**: het OFL-licentiebestand van Inter gaat mee in de repo bij de fontbestanden.
- **Uitgesloten**: fonts van Google Fonts of een andere externe CDN; een tweede accentkleur; kleur als enige drager van betekenis.
- Kiest de PO een andere optie, dan past UX alleen `font.family` en `color.*.accent` in `tokens.json` aan; de rest van het systeem blijft gelijk.
