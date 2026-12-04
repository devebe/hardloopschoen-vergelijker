# Product brief — Hardloopschoen vergelijker

_Laatst bijgewerkt: 1 december 2026_

## Visie
Eén plek waar alle informatie over hardloopschoenen samenkomt, zodat je schoenen echt eerlijk naast elkaar kunt leggen, met een mobile-first UI die complexiteit begrijpelijk maakt.

## Doelgroep
Beginners én fanatieke lopers. Elke pagina toont eerst een samenvatting met de belangrijkste cijfers; wie wil, kan daaronder dieper in de details duiken ("stats for nerds", maar dan toegankelijk).

## Onderscheidend vermogen
- Betere, mobile-first UI dan RunRepeat en vergelijkbare sites
- Jargon wordt uitgelegd (bijv. wat "arch support" of "responsiveness" betekent)
- Meningen van reviewers worden als bereik getoond (bijv. responsiviteit 6–8/10), met de reviewers zichtbaar als bron

## Doel & status
Hobbyproject, nog zonder verdienmodel. Primair doel: een case om agentic building en GitHub-infrastructuur te testen en skills te ontwikkelen. Opschalen als het rendabel blijkt.

## MVP-scope
1. Zoeken naar een schoen via een zoekbalk
2. Detailpagina per schoen
3. Vergelijking met de 3 meest gelijkende schoenen (tabel, 3–4 schoenen naast elkaar)
4. Talen: Engels en Nederlands; markt: Europa
5. Beschikbaarheid per land via de merkwebsite, aangepast aan de locatie van de gebruiker ("We zien dat je in NL bent, wil je overschakelen naar NL?"), plus een knop met een kant-en-klare prompt voor de eigen AI-assistent van de gebruiker om winkels en de beste prijs te vinden
6. Merken: Nike, New Balance, Asics, Adidas, On, HOKA, Puma, Saucony
7. Alleen wegschoenen; trail- en road-to-trail-schoenen komen na de MVP
8. Een statische pagina "Hoe we werken": waar de data vandaan komt, hoe reviewer-scores tot stand komen (met AI en goedkeuring door een mens) en dat we geen affiliatelinks gebruiken; plus een korte privacyverklaring (gelinkt in de footer)

Optioneel in MVP: een eigen (oudere) schoen van de gebruiker kunnen toevoegen aan de vergelijking.

## Na de MVP
- Login via magic link (e-mail), met opgeslagen voorkeuren (schoenmaat, filters, eigen schoenen)
- Promptbox om in gewone taal te zoeken
- 3D-weergave (eerst haalbaarheid onderzoeken)
- Schoenen die niet meer verkocht worden (het archief) tweedehands helpen vinden
- Beschikbaarheid bij andere winkels dan de merkwebsite (onderzoek: `docs/sources/2026-12-aanbieders.md`)

## Detailpagina — inhoud
- Samenvatting met de belangrijkste cijfers, met daaronder diepere details
- Eigen samenvatting van 4 regels (EN/NL), geen tekst van de fabrikant
- Pros & cons
- Vaste kenmerken: zoolduurzaamheid, type foam, responsiviteit, demping, steun, materiaal van de upper (uit te werken in een aparte sessie over specs)
- Beschikbaarheid (prioriteit): is de schoen verkrijgbaar, per land, gecontroleerd via de merkwebsite. Daaronder een knop "Vind de beste prijs met je AI-assistent" met een kant-en-klare prompt (schoen, versie, heren/dames, maat, land). Andere winkels scrapen we niet in de MVP
- Prijs (secundair): de adviesprijs van het merk, opgeslagen per land
- Reviews van reviewers naast elkaar getoond, met een kort citaat per reviewer (met vertaling als het in een andere taal is) en links naar hun review (artikel, en video als die er is)
- Alternatieven met een likeness score en uitleg
- "Wat is nieuw": een vergelijking met de vorige versie (alleen objectieve specs, zoals stack, drop, gewicht, foam en plaat), los van de alternatieven. Alleen getoond als de vorige versie in de database staat

## Databeleid
- **Objectieve specs** (stack height, drop e.d.): de fabrikant is de bron van waarheid
- **Subjectieve kenmerken**: fabrikant, labdata en reviewers wegen even zwaar; reviewers leveren een bereik per kenmerk
- **Gewicht**: omrekenen per maat (interpolatie vanaf de referentiemaat), gelabeld als schatting
- **Productfoto's**: zoveel mogelijk van de merkwebsite
- **Reviewers**: minimaal 1.000 abonnees (op het grootste kanaal), met het reviewen van (hardloop)schoenen als hoofdactiviteit, minstens 20 geschreven schoenreviews, actief in de afgelopen 12 maanden, en de schoen zelf gelopen. Hardloopmagazines mogen ook als ze waarde toevoegen: een eigen geschreven test waarin de schoen echt is gelopen, oordelen over onze kenmerken, en bij voorkeur een eigen perspectief (bijv. Nederlands- of Duitstalig)
- **Archief**: schoenen die niet meer verkocht worden blijven in de database (status "niet meer verkrijgbaar"), zodat ze vergeleken kunnen worden
- **Beschikbaarheid boven prijs**: valideren dat een schoen verkrijgbaar is weegt zwaarder dan precieze prijzen; geen focus op affiliate-attributie. Voor de MVP: beschikbaarheid per versie per land (bijv. Pegasus 42 in NL; niet per maat), alleen via de merkwebsite. Bij voorkeur uitlezen via gestructureerde data (schema.org `availability`)

## Bouwen
- Multi-agent team via Claude CLI: PM, UX designer, frontend, backend, DevOps, QA
- De gebruiker stuurt de PM-agent aan
- Het team kiest de stack, binnen de prestatie-eisen (ADR-0006)
- Een dagelijkse scraper draait in de backend, zonder LLM-tokens per run
- Reviewer-meningen worden in de MVP halfautomatisch omgezet naar scores, via Claude Code en met goedkeuring van de product owner (ADR-0001). Daarna volgt een aparte dagelijkse interpretatie-job met een LLM, onder harde begrenzing van het tokenverbruik (`docs/interpretation-job.md`)
- De UX designer kiest het design system (bijv. Base Web of Carbon), het font en de informatiearchitectuur

## Open punten
- **Volgende stap 1**: aparte sessie om het datamodel en de specs vast te leggen
- **Volgende stap 2**: de dagelijkse LLM-interpretatie-job uitwerken (YouTube en andere websites), met harde garanties tegen een lek in tokenverbruik (`docs/interpretation-job.md`)
- Prestatie-eisen en hosting: vastgelegd in ADR-0006 (Astro, Cloudflare Pages, Supabase in Frankfurt, scraper op GitHub Actions)
