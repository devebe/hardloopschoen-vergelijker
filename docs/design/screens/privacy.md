# Schermspec: privacyverklaring

_UX, 1 december 2026 (bijgewerkt na D34: verantwoordelijke bij naam). Status: **voorgesteld**. Besluit D32, D34, brief MVP-scope punt 8. URL: `/nl/privacy`, `/en/privacy` ([IA §2, §3](../information-architecture.md)). Mock: [`mockups/privacy.html`](../mockups/privacy.html) (NL en EN, te wisselen in de mockbalk; ook licht/donker)._

Bronnen: D32 (statistieken, privacy, contact), D27 (land afleiden), ADR-0006 (hosting, database, geen IP-locatie), A10 (mijn schoen in de browser), design system §8.20 (AI-prijszoeker), Cloudflare-documentatie over Web Analytics (zie §8).

---

## 1. Doel

Eén korte, eerlijke pagina die de vraag **"Wat gebeurt er met mijn gegevens?"** beantwoordt. Na het lezen weet de bezoeker:
1. wat de site in zijn browser bewaart en waarom;
2. dat er geen account en geen cookies zijn;
3. wat de bezoekersstatistieken meten, in gewone taal;
4. waar de site en de data staan;
5. dat links naar merken, reviews en AI-assistenten niets van hem meesturen;
6. waar hij terechtkan met een vraag.

**Toon**: zoals "Hoe we werken": kort, feitelijk, tweede persoon. **Geen juridische garanties** ("AVG-proof", "100% privacy"), geen juridisch jargon waar gewone taal kan. Alleen wat we zeker weten of zelf besloten hebben; wat nog gecontroleerd moet worden, staat in §7.

## 2. Inhoud en volgorde

| # | Sectie (anker) | Waarom op deze plek |
|---|---|---|
| 0 | H1 + intro + "In het kort" (4 regels) | Wie 10 seconden leest, weet genoeg |
| 1 | Wat we in je browser bewaren (`#browser`) | Het enige dat we echt "bewaren", en het blijft bij jou |
| 2 | Geen account, geen cookies (`#cookies`) | Verklaart waarom er geen cookiemelding is |
| 3 | Bezoekersstatistieken (`#statistics`) | De enige meting; eerlijk over wat Cloudflare ziet |
| 4 | Hosting en database (`#hosting`) | Waar het draait, en wat de host technisch verwerkt |
| 5 | Links naar andere websites (`#links`) | Merken, reviews, AI-assistenten |
| 6 | Wie is verantwoordelijk, en vragen (`#contact`) | Verantwoordelijke (D34), contact en toezichthouder |
| 7 | Bijgewerkt op | Datum |

Ankers in beide talen gelijk (Engels).

## 3. Layout
- Zelfde layout als "Hoe we werken" ([about.md §3](about.md)): één kolom, tekst max. 68 tekens. "In het kort" als blok in `background.secondary` (radius 8, padding 16).
- **Geen inhoudsopgave**: de pagina is kort (zes secties, ca. twee schermen op mobiel). Twijfel = weglaten.
- De tabel in §1 is een echte `<table>` (Base Web Table, semantisch) met `<caption>`; op 375 px twee kolommen (Wat | Waarom), geen horizontale scroll.
- Header en footer zoals overal (design system §8.27, §8.29). De footerlink "Privacy" krijgt hier `aria-current="page"`.
- **States**: geen (statisch). Variabelen uit de build: datum "bijgewerkt op", contactadres, naam van de verantwoordelijke.

## 4. Tekst NL

> **Privacy**
>
> Comparun is een hobbyproject. We willen zo weinig mogelijk over je weten. Hier lees je wat er gebeurt als je de site gebruikt.
>
> **In het kort**
> - Geen account, geen cookies, geen advertenties.
> - Je keuzes, zoals land, maat en je eigen schoen, blijven in je eigen browser.
> - We tellen bezoeken met Cloudflare Web Analytics, zonder cookies en zonder je te volgen.
> - We verkopen niets en delen niets over jou.
>
> ---
>
> **Wat we in je browser bewaren**
>
> Sommige keuzes onthoudt je browser, zodat je ze niet elke keer opnieuw hoeft te maken. Ze staan in de lokale opslag van je browser (localStorage). Ze gaan niet naar ons.
>
> | Wat | Waarom |
> |---|---|
> | Je land (Nederland, België of Duitsland) | Beschikbaarheid en adviesprijs in jouw land |
> | Heren of dames | De juiste foto, het gewicht en de prijs |
> | Je maat (EU, US of UK) | Het gewicht in jouw maat en de vraag aan je AI-assistent |
> | Je eigen schoen | Je schoen naast de andere in de vergelijking |
> | Je taalkeuze, en of je de taalmelding hebt gesloten | Zodat we niet elke keer hetzelfde vragen |
>
> Je land leiden we af uit de tijdzone en de taal van je toestel. Dat gebeurt in je browser; we kijken niet naar je IP-adres. Het land wordt pas bewaard als je het zelf kiest.
>
> Wil je dit wissen? Verwijder de sitegegevens van Comparun in de instellingen van je browser.
>
> ---
>
> **Geen account, geen cookies**
>
> Je hoeft je niet aan te melden: er is geen account. Comparun zet geen cookies. Daarom zie je ook geen cookiemelding.
>
> ---
>
> **Bezoekersstatistieken**
>
> We willen weten of de site gebruikt wordt en of hij snel genoeg is. Daarvoor tellen we bezoeken met Cloudflare Web Analytics. Dat werkt zonder cookies en zonder je over andere websites te volgen.
>
> We zien alleen totalen:
> - hoeveel pagina's er bekeken worden, en welke;
> - via welke website bezoekers binnenkomen;
> - uit welk land, met wat voor apparaat, welke browser en welk besturingssysteem;
> - hoe snel de pagina's laden.
>
> We zien geen namen of IP-adressen, en we kunnen geen bezoeker herkennen. Het meetscript komt van Cloudflare.
>
> ---
>
> **Hosting en database**
>
> De site staat bij Cloudflare. Zoals bij elke website verwerkt de host technische gegevens, zoals je IP-adres, om de pagina's te leveren en de site te beveiligen. Wij bewaren die gegevens niet.
>
> De gegevens over schoenen staan in een database van Supabase in Frankfurt (Duitsland). Als je zoekt, gaat je zoekterm naar die database om resultaten te vinden. Wij slaan zoektermen niet op en koppelen ze niet aan jou. Over bezoekers staat er niets in de database.
>
> Het lettertype staat op onze eigen site. We gebruiken geen Google Fonts of andere diensten die meekijken.
>
> **Productfoto's** komen rechtstreeks van de website van het merk (bijv. Nike, Puma, Saucony). Je browser laadt ze daar, dus het merk ziet je IP-adres, zoals bij elke website die je bezoekt. We sturen daarbij niet mee van welke pagina je komt.
>
> ---
>
> **Links naar andere websites**
>
> We linken naar de websites van merken, naar reviews en video's, en naar AI-assistenten zoals ChatGPT, Claude en Perplexity. Volg je zo'n link, dan verlaat je Comparun en gelden de regels van die website.
>
> Wij sturen niets mee: geen gegevens over jou en geen affiliate- of trackingcodes. Bij de AI-assistenten bevat de vraag alleen de schoen, heren of dames, je maat en je land. De assistent ziet niet van welke pagina je komt.
>
> ---
>
> **Wie is verantwoordelijk, en vragen**
>
> Comparun wordt gemaakt door Deepak Birdja-van der Zwaard. Hij is verantwoordelijk voor deze site en voor wat er met gegevens gebeurt.
>
> Heb je een vraag over privacy? Mail naar {contact}. We bewaren geen gegevens over jou, dus er is meestal niets om in te zien of te wissen; je browsergegevens wis je zelf. Ben je het niet met ons eens, dan kun je een klacht indienen bij de privacytoezichthouder in je land (in Nederland de Autoriteit Persoonsgegevens).
>
> _Bijgewerkt op 1 december 2026._

## 5. Tekst EN

> **Privacy**
>
> Comparun is a hobby project. We want to know as little about you as possible. Here you can read what happens when you use the site.
>
> **In short**
> - No account, no cookies, no ads.
> - Your choices, such as country, size and your own shoe, stay in your own browser.
> - We count visits with Cloudflare Web Analytics, without cookies and without tracking you.
> - We don't sell or share anything about you.
>
> ---
>
> **What we keep in your browser**
>
> Your browser remembers some choices, so you don't have to make them every time. They're kept in your browser's local storage (localStorage). They aren't sent to us.
>
> | What | Why |
> |---|---|
> | Your country (the Netherlands, Belgium or Germany) | Availability and recommended price in your country |
> | Men's or women's | The right photo, weight and price |
> | Your size (EU, US or UK) | The weight in your size and the question for your AI assistant |
> | Your own shoe | Your shoe next to the others in the comparison |
> | Your language choice, and whether you closed the language message | So we don't ask the same thing every time |
>
> We work out your country from your device's time zone and language. This happens in your browser; we don't look at your IP address. Your country is only stored once you choose it yourself.
>
> Want to delete this? Remove Comparun's site data in your browser settings.
>
> ---
>
> **No account, no cookies**
>
> You don't need to sign in: there's no account. Comparun doesn't set cookies. That's why you don't see a cookie notice.
>
> ---
>
> **Visitor statistics**
>
> We want to know whether the site is being used and whether it's fast enough. For that, we count visits with Cloudflare Web Analytics. It works without cookies and without tracking you across other websites.
>
> We only see totals:
> - how many pages are viewed, and which ones;
> - which website visitors come from;
> - which country, what kind of device, which browser and which operating system;
> - how fast the pages load.
>
> We don't see names or IP addresses, and we can't recognise any visitor. The measuring script comes from Cloudflare.
>
> ---
>
> **Hosting and database**
>
> The site is hosted by Cloudflare. As with any website, the host processes technical data, such as your IP address, to deliver the pages and keep the site secure. We don't keep that data.
>
> The shoe data is in a Supabase database in Frankfurt (Germany). When you search, your search term goes to that database to find results. We don't store search terms or link them to you. The database holds nothing about visitors.
>
> The font is hosted on our own site. We don't use Google Fonts or other services that watch along.
>
> **Product photos** come straight from the brand's website (e.g. Nike, Puma, Saucony). Your browser loads them from there, so the brand sees your IP address, as with any website you visit. We don't tell them which page you came from.
>
> ---
>
> **Links to other websites**
>
> We link to brands' websites, to reviews and videos, and to AI assistants such as ChatGPT, Claude and Perplexity. If you follow such a link, you leave Comparun and that website's rules apply.
>
> We don't send anything along: no data about you and no affiliate or tracking codes. For the AI assistants, the question only contains the shoe, men's or women's, your size and your country. The assistant can't see which page you came from.
>
> ---
>
> **Who's responsible, and questions**
>
> Comparun is made by Deepak Birdja-van der Zwaard. He is responsible for this site and for what happens to data.
>
> Have a question about privacy? Email {contact}. We don't keep data about you, so there's usually nothing to look up or delete; you clear your browser data yourself. If you disagree with us, you can file a complaint with the data protection authority in your country (in the Netherlands, the Autoriteit Persoonsgegevens).
>
> _Updated on 1 December 2026._

## 6. Regels voor de tekst
- **Feitelijk juist houden.** Komt er een nieuwe voorkeur in localStorage, een nieuwe dienst, een login (na de MVP) of een andere statistiekdienst, dan wordt deze pagina in dezelfde PR bijgewerkt, met een nieuwe datum. Frontend houdt een lijst van localStorage-sleutels bij in de code (één plek), zodat UX en QA de tabel kunnen controleren.
- **Geen beloftes over derden** die we niet kunnen nakijken (bijv. bewaartermijnen van Cloudflare of Supabase). We zeggen wat wíj doen en niet doen.
- `{contact}` is een `mailto:`-link naar het projectadres; tot het er is: `[contactadres]`.
- **Verantwoordelijke** (D34, voorlopig): "Deepak Birdja-van der Zwaard", naast het projectadres. Dit is de enige naam van een persoon op de pagina. Frontend zet de naam als build-variabele `{verantwoordelijke}` (één plek), zodat hij zonder tekstwijziging te vervangen is als de PO later anders beslist.

## 7. Open punten
1. **Cloudflare-meetscript zonder cookie: controleren.** Cloudflare zegt dat Web Analytics geen cookies of localStorage gebruikt en geen vingerafdruk maakt. Een oudere, onafhankelijke review (2020) meldde wel een cookie van het meetscript. **QA/DevOps controleert vóór de livegang** in een schone browser (DevTools → Application → Cookies en Storage) dat er niets wordt gezet. Zet het script wel iets, dan klopt de tekst niet en gaat het via de PM terug naar de PO.
2. ~~Wie is verantwoordelijk?~~ Besloten in D34 (voorlopig): de PO bij naam, naast het projectadres. Verwerkt in §4, §5 en de mock.
3. **Zoektermen bij Supabase**: "Wij slaan zoektermen niet op" klopt voor onze eigen tabellen. Supabase houdt API-logboeken bij; backend controleert wat daarin staat en hoe lang, en of dat in de tekst moet. Geen PO-beslissing, tenzij het anders blijkt.
4. **Meetscript en JS-budget**: `beacon.min.js` komt van `static.cloudflareinsights.com` (een extern domein, ADR-0006 sluit externe CDN's uit voor het font, niet voor dit script). Bij Cloudflare Pages kan Web Analytics het script ook automatisch invoegen. DevOps kiest de manier; QA meet de grootte binnen het JS-budget. Ter info.
5. **Juridische toets**: deze tekst is eerlijk en kort, maar geen juridisch advies. Als de PO zekerheid wil, is een korte toets door iemand met kennis van de AVG en ePrivacy nodig (bijv. over localStorage als "strikt noodzakelijk"). Ter info.

## 8. Bronnen (gecontroleerd op 1 december 2026)
- Cloudflare Web Analytics, dimensies (land, verwijzer, apparaat, browser, besturingssysteem, pad): https://developers.cloudflare.com/web-analytics/data-metrics/dimensions/
- Cloudflare Web Analytics, bezoeken en paginaweergaven: https://developers.cloudflare.com/web-analytics/data-metrics/high-level-metrics/
- Cloudflare Web Analytics, meetscript en verzameling (`static.cloudflareinsights.com/beacon.min.js`, laadtijden): https://developers.cloudflare.com/web-analytics/data-metrics/data-origin-and-collection/
- Cloudflare over geen cookies, localStorage of vingerafdruk: https://blog.cloudflare.com/privacy-first-web-analytics
- Onafhankelijke review (meldde in 2020 een cookie van het meetscript): https://www.ctrl.blog/entry/review-cloudflare-analytics/

## 9. Toegankelijkheid
- Eén H1, H2 per sectie. De tabel met `<caption>` ("Wat je browser onthoudt") en `<th scope="col">`.
- Het e-mailadres is een link met zichtbare tekst (het adres zelf).
- `lang` volgt de pagina; "localStorage", "Cloudflare" en "Supabase" hebben geen eigen `lang` nodig.
