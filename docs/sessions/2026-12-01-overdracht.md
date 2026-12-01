# Overdracht PM-sessie 1 december 2026

_Geschreven door de PM aan het eind van een lange sessie (context bijna vol). Een nieuwe PM-sessie leest dit eerst, daarna `docs/STATUS.md` en de besluitenlog `docs/sessions/2026-12-01-besluiten.md` (V1–V12, A1–A10, D1–D34)._

## Stand
- **Geaccepteerd**: ADR-0004 (alleen geschreven reviews), 0005 (datamodel), 0006 (stack: Astro, Cloudflare Pages, Supabase Frankfurt, scraper op GitHub Actions), 0007 (Schibsted Grotesk, kobaltblauw 70% `#255DCF`/`#84A7E9`), 0008 (productfoto's: linken naar de merkwebsite).
- **Product**: naam **Comparun**; alleen wegschoenen; NL/BE/DE; beschikbaarheid via de merkwebsite + knop "Vind de beste prijs met je AI-assistent" (D19); pagina "Hoe we werken" + privacyverklaring (brief punt 8); Cloudflare Web Analytics zonder cookies; hamburgermenu met taal/land (D31).
- Nog **geen productcode**.

## Open PR's (de PO merget via de GitHub-app op zijn telefoon)
- **#29** Status-update: klaar om te mergen.
- **#31** (branch `docs/design-screens`): schermen zoeken, vergelijking, Hoe we werken, privacy; review van de PO verwerkt; ADR-0008; besluitenlog D27–D34; deze overdracht. **Wacht** op de UX-taak hieronder.
- **#13** Pilot Vomero 18: wacht op goedkeuring van de scores door de PO.

## Lopende achtergrondtaken bij het einde van de sessie
1. **UX**: AI-regel onder de tabbalk met het officiële **EU-basisicoon** voor AI (code van 10 juni 2026, vrij te gebruiken; frontend haalt de echte SVG uit de ZIP van de Commissie), naam van de PO in de privacyverklaring. **Afgerond en gecommit.** Nog te doen door UX: **D35** (logo's van de AI-bedrijven op de knoppen, volgens hun merkrichtlijnen) en één zin over het EU-icoon op "Hoe we werken" (zonder te claimen dat we de code volgen).
2. **Backend** (issue #32, **PR #33**): perspakketten. Uitkomst: geen merk levert per versie een foto per gender; Puma (openbare Media Hub, alleen redactioneel) en Nike (newsroom, persoonlijk/niet-commercieel) alleen met toestemming; Saucony niet bruikbaar. **Volgende stap**: toestemmingsmail opstellen, eerst aan Puma (Product PR Running), die de PO zelf verstuurt; contactpunten staan in `docs/sources/2026-12-perspakketten.md`.

## Wacht op de PO
- Feedback op de mock-ups (links: `https://raw.githack.com/devebe/hardloopschoen-vergelijker/<commit-sha>/docs/design/mockups/{detail,search,compare,about,privacy}.html`; gebruik een commit-sha, niet de branchnaam, i.v.m. caching).
- Een **apart projectadres** voor contact aanmaken (vervangt `[contactadres]`).
- **Accounts** voor ADR-0006 (Cloudflare Pages, Supabase `eu-central-1`) zodra hij achter zijn Mac zit; de PM begeleidt stap voor stap. Daarna DevOps: CI, previews, Lighthouse CI.
- Pilotscores (#13), issue #6 (e-mailadres in commits), issue #10 (workflows Project-bord), antwoorden op de toestemmingsmails aan reviewers (verstuurd 1 december), eventueel een domein (comparun.com/.nl leken vrij; kost geld).

## Volgende stappen (na de accounts)
1. DevOps: CI, previews, Lighthouse CI, `docs/ops.md`.
2. PM: Spec Kit-spec voor de startdata, opgeknipt in issues.
3. Backend: proces voor reviewers die niet (meer) willen meedoen (D30); datacontract-aanvullingen uit de UX-specs (detail §9, search §9, compare §10).

## Werkafspraken met de PO
- Elk besluit direct in de besluitenlog met een nummer, gepusht vóór de volgende vraag (na een verloren besluit op 30 november).
- De PO werkt vaak via Remote Control op zijn telefoon: `!`-commando's werken daar niet; mergen via de GitHub-app.
- Mock-ups delen via raw.githack-links met een commit-sha.
- Bij het delegeren: agents mergen nooit; UX heeft geen git, de PM commit. Force-push wordt door het permissiesysteem geblokkeerd: gebruik een nieuwe branch.
- `python3` op de Mac is de macOS-stub (opent een installatiedialoog); gebruik `perl`/`curl`.
- Opruimen: oude worktrees onder `.claude/worktrees/` (opdracht aan de PO geven als hij achter zijn Mac zit).
