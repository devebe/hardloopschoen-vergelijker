# ADR-0008: Productfoto's in de MVP

- **Status:** geaccepteerd (akkoord product owner, 1 december 2026)
- **Datum:** 2026-12-01
- **Betrokken:** product owner, PM, backend, frontend, QA

## Context
De brief zegt: productfoto's "zoveel mogelijk van de merkwebsite". Per versie tonen we één foto per gender (D13). Productfoto's zijn auteursrechtelijk beschermd. Winkels krijgen hun foto's via de merken (dealerportalen, productfeeds) of maken ze zelf; affiliatefeeds vereisen affiliatelinks. Die routes staan voor ons niet open of passen niet bij de site (geen affiliatelinks). Daarnaast tellen privacy (AVG) en snelheid (ADR-0006).

## Opties
1. **A. Linken naar de foto van het merk**: we bewaren alleen de URL uit de gestructureerde data van de merkpagina; de browser van de bezoeker laadt de foto van de server van het merk. Geen kopie (embedden van vrij beschikbare inhoud is volgens EU-rechtspraak in het algemeen toegestaan), €0, eenvoudig. Nadelen: de bezoeker deelt zijn IP-adres met het merk, iets trager (extra server), afhankelijk van hun links.
2. **B. Foto's kopiëren en zelf hosten**: snelst, geen privacypunt, stabiel. Nadeel: kopiëren en opnieuw publiceren zonder toestemming geeft een reëel auteursrechtrisico.
3. **C. Toestemming of een perspakket van het merk**: juridisch het schoonst, maar traag en onzeker; perspakketten zijn vaak alleen redactioneel en dekken niet elke versie.

## Beslissing
We kiezen **A als startpunt**:
- De scraper haalt de foto-URL uit de gestructureerde data (JSON-LD `image`) van de merkpagina en bewaart alleen die URL, met bron en datum.
- We vragen bij de server van het merk een passend formaat op (Puma, Nike en Saucony ondersteunen formaatparameters) en tonen de foto met een vaste beeldverhouding (geen verspringing, CLS).
- Laden met `loading="lazy"` (behalve de hoofdfoto) en `referrerpolicy="no-referrer"`.
- De dagelijkse run controleert of de URL nog werkt. Werkt hij niet, dan toont de pagina een neutrale placeholder.
- De **privacyverklaring** vermeldt dat foto's van de website van het merk worden geladen en dat het merk daardoor het IP-adres van de bezoeker ziet.

Overstappen naar B kan per merk zodra er toestemming is (route C).

## Gevolgen
- **Backend**: `product_image` bewaart URL, gender, bron, `checked_at`; controle in de dagelijkse run.
- **Frontend**: beeldverhouding vast, formaat via de URL-parameters van het merk, placeholder bij een fout. De foto's tellen mee voor LCP; de hoofdfoto wordt niet lazy geladen.
- **UX/privacy**: de tekst in `docs/design/screens/privacy.md` noemt het laden van foto's bij het merk.
- **QA**: controleert placeholder, beeldverhouding, `no-referrer` en de prestatie-eisen.
- **Risico's**: een merk kan hotlinking blokkeren of URL's wijzigen (dan placeholder en melding in de run). Het privacypunt is klein maar reëel (vergelijkbaar met externe fonts); daarom de vermelding in de privacyverklaring.
- **Uitgesloten**: foto's kopiëren zonder toestemming; foto's van winkels of affiliatefeeds.
