# Spike: de scraper vanaf GitHub Actions (december 2026)

_Uitgevoerd door DevOps op 1 december 2026, voor issue #24 (ADR-0006). Bijlage bij [ADR-0006](../decisions/0006-stack-en-hosting.md)._

## Vraag
Een dagelijkse scraper op GitHub Actions draait vanaf datacenter-IP's. Die worden vaker geblokkeerd dan een thuis-IP. Krijgen we vanaf Actions dezelfde pagina's als in de steekproeven vanaf het thuis-IP (`docs/data-model-concept.md` §1 en `docs/sources/2026-12-aanbieders.md`)?

## Opzet
- **Workflow**: `.github/workflows/spike-actions-ip.yml`, alleen op de branch `spike/actions-ip`, getriggerd door `push`. Niet op `main`, geen `schedule`, geen secrets.
- **Run**: [#46684332929](https://github.com/devebe/hardloopschoen-vergelijker/actions/runs/46684332929), 1 december 2026, 15:52–15:55 UTC, `ubuntu-latest`. Eén run; een herhaling was niet nodig (geen twijfelgevallen).
- **Bronnen**: de 3 startmerken (Puma, Nike, Saucony; NL-domein, A1) en de 10 gekozen aanbieders (D16). Per bron `robots.txt` en **één** productpagina. Totaal 26 verzoeken.
- **Productpagina's**: de voorbeeldpagina's uit het aanbiedersonderzoek en de Nike-pagina uit de pilot. Voor Puma en Saucony stond geen URL in de documenten; die zijn vooraf vanaf het thuis-IP gekozen (homepage, en bij Puma één overzichtspagina): Puma Deviate Nitro 4 heren, Saucony Endorphin Speed 6 heren.
- **Regels**: alleen `curl`, één vaste generieke user agent zonder persoonsgegevens (`Mozilla/5.0 (compatible; shoe-availability-research/0.1)`, dezelfde als in het aanbiedersonderzoek), geen cookies, geen headless browser, geen proxy. Minstens 5 s pauze tussen verzoeken; `Crawl-delay` uit `robots.txt` (groep `*`) gelezen en aangehouden (Runners' lab: 20 s).
- **Vastgelegd per URL**: HTTP-status, grootte, blokkade (foutstatus 401/403/429/503 of een challenge-pagina van Cloudflare, DataDome, Akamai e.d.), JSON-LD (`Product`/`ProductGroup`, `offers.availability`) en microdata (`itemprop="availability"`). Er is geen HTML bewaard; alleen deze kenmerken (artifact `spike-actions-ip-results`, 30 dagen).

## Uitkomst
**26 van de 26 verzoeken gaven HTTP 200. Geen enkele blokkade of captcha.** De gestructureerde data is dezelfde als vanaf het thuis-IP.

| Bron | Land | robots.txt | Product | Blokkade | Gestructureerde data (Actions) | Thuis-IP (documenten) | Verschil |
|---|---|---|---|---|---|---|---|
| Puma | NL | 200 | 200 | nee | JSON-LD `Product` + `ProductGroup`, availability per colorway (14× InStock, 2× OutOfStock) | Zelfde opbouw (15 varianten) | Nee |
| Nike | NL | 200 | 200 | nee | JSON-LD `ProductGroup`, **geen** `availability` | Zelfde: geen `availability` | Nee. Nike stuurt door naar de URL zonder stijlcode |
| Saucony | NL | 200 | 200 | nee | Geen JSON-LD `Product`; **microdata** `availability` (2×) | Zelfde: alleen microdata | Nee. Titel is Engelstalig op het NL-domein |
| Zalando NL | NL | 200 | 200 | nee | `ProductGroup`, per maat (12× InStock, 2× OutOfStock) | 13× / 1× | Nee (voorraad veranderd) |
| Runnersworld | NL | 200 | 200 | nee | `Product`, 1× InStock | Zelfde | Nee |
| Intersport NL | NL | 200 | 200 | nee | `Product`, per maat (9× InStock, 6× OutOfStock) | Zelfde opbouw | Nee |
| Sport 2000 NL | NL | 200 | 200 | nee | `Product`, 1× InStock | Zelfde | Nee |
| Zalando BE | BE | 200 | 200 | nee | `ProductGroup`, per maat (8× / 9×) | 8× / 9× | Nee |
| Runners' lab | BE | 200 (`Crawl-delay: 20`) | 200 | nee | `Product`, 1× InStock | Zelfde | Nee. 20 s aangehouden |
| Zalando DE | DE | 200 | 200 | nee | `ProductGroup`, per maat (12× / 3×) | 12× / 3× | Nee. Doorgestuurd naar **`en.zalando.de`** (Engels), vermoedelijk door onze `Accept-Language: nl` |
| SportScheck | DE | 200 | 200 | nee | `Product`, 1× InStock | Zelfde | Nee |
| Intersport DE | DE | 200 | 200 | nee | `Product`, 1× InStock | Zelfde | Nee |
| engelhorn | DE | 200 | 200 | nee | `AggregateOffer`, per maat (1× / 7×) | 1× / 7× | Nee |

## Wat dit betekent
- **GitHub Actions is bruikbaar als runtime voor de scraper** van de MVP-bronnen. Er is nu geen terugvaloptie nodig.
- **Voor de parser** (backend): stuur per land de juiste `Accept-Language` mee (Zalando DE schakelde naar Engels); volg doorverwijzingen (Nike); normaliseer `availability` (`https://`, `http://` en zonder prefix, zoals al in het aanbiedersonderzoek staat).
- **Grenzen van deze spike**:
  - Eén run, één moment, 26 verzoeken. De dagelijkse scraper doet er enkele honderden. Rate limits bij dat volume zijn niet getest.
  - Runners van GitHub krijgen per run een ander IP. Een site kan die ranges later alsnog blokkeren.
  - De geblokkeerde merken uit de steekproef (HOKA, Asics, Adidas, New Balance, On) zijn niet getest; ze zitten niet in de startset.
- **Daarom** krijgt de scraper per bron een duidelijke foutstatus en faalt de run bij een blokkade (zie ADR-0006, keuze 4). De terugvaloptie staat in de ADR.

## Naleving
- Niets omzeild: geen cookies, geen andere user agents, geen headless browser, geen proxy.
- `robots.txt` per host opgehaald; de gekozen URL's vallen niet onder een `Disallow` (eerder gecontroleerd in de onderzoeksdocumenten). `Crawl-delay` aangehouden.
- Geen HTML in de repo of in het artifact.
- De spike-branch blijft bestaan als naslag. Er komt geen workflow op `main`.
