# Logo's op de knoppen van de AI-prijszoeker (D35)

**Besluit D36 (PO, 18 december 2026): geen logo's.** Alleen de namen (ChatGPT, Claude, Perplexity), tot alle drie de bedrijven logogebruik toestaan. Er wordt geen toestemming gevraagd. Dit document blijft staan als onderzoek; §4 beschrijft de vervallen uitvoering van D35.

Eigenaar: UX. Geraadpleegd op **4 december 2026**. Gebruikt in: design system §8.20 (`AiPriceSearch`), [`screens/detail.md` §3.2.1](screens/detail.md#321-ai-prijszoeker-aipricesearch-design-system-820), [`mockups/detail.html`](mockups/detail.html).

**Besluit PO (D35)**: de knoppen in de AI-prijszoeker krijgen logo's van de AI-bedrijven, **alleen als de merkrichtlijnen van het bedrijf dat toestaan**. Staat een richtlijn het niet toe of is ze onduidelijk, dan alleen de naam als tekst. Logo's als lokaal gehoste SVG, niet van hun servers (privacy).

Dit is een inschatting op basis van de gepubliceerde teksten, geen juridisch advies.

## Samenvatting

| Bedrijf (knop) | Logo toegestaan? | Belangrijkste voorwaarde | Bron |
|---|---|---|---|
| OpenAI (ChatGPT) | **Ja, onder voorwaarden** | Logo precies zoals geleverd, alleen waar het direct over een dienst van OpenAI gaat, geen suggestie van samenwerking of steun, niet prominenter dan ons eigen merk, eigendom van OpenAI vermelden | https://openai.com/brand/ |
| Anthropic (Claude) | **Nee** (zonder schriftelijke toestemming) | Alleen gebruik dat Anthropic specifiek toestaat, in materiaal dat Anthropic vooraf goedkeurt | https://www.anthropic.com/legal/trademark-guidelines |
| Perplexity | **Nee / onduidelijk** | Geen regels voor derden gepubliceerd; de gebruiksvoorwaarden verbieden het gebruik van hun logo zonder schriftelijke toestemming | https://www.perplexity.ai/hub/brand, https://www.perplexity.ai/hub/legal/terms-of-service |

**Gevolg voor de MVP**: alleen de rij **ChatGPT** krijgt een logo (het OpenAI-symbool, de "Blossom"). **Claude** en **Perplexity** staan er als naam in tekst. Zie "Open vraag" onderaan: dit maakt de lijst minder neutraal.

Citaten hieronder zijn letterlijke fragmenten zoals ze op de pagina stonden op 4 december 2026. Een paar zinnen zijn ingekort (aangegeven met …). Controleer de pagina's opnieuw vlak voor livegang; merkrichtlijnen veranderen zonder aankondiging.

---

## 1. OpenAI (knop "ChatGPT")

**Bron**: OpenAI, "Design Guidelines" / brand guidelines, https://openai.com/brand/ (geraadpleegd 4 december 2026). Ook genoemd: "Terms of Use", https://openai.com/policies/row-terms-of-use/.

**Voor wie de richtlijnen zijn**
> "are intended to help our partners, resellers, customers, developers" … (inleiding)

**Toestemming en gebruiksvoorwaarden ("Usage terms")**
> "The term "Marks" includes anything we use to identify our goods or services," … "including our names, logos, icons, and design elements."
> "Only use our Marks if they adhere to these brand guidelines."
> "By using our logos, you agree to our Marks usage terms."
> "The permission we grant is non-exclusive (we can give it to others) and non-transferrable (you cannot give it to others)."
> "Do not feature our Marks more prominently than your own company's name or marks."
> "We can review the use of our Marks and require changes if needed."
> "We may terminate permission to use our Marks at any time, and usage must stop promptly."

**Zo gebruik je onze logo's ("How to use our Logos")**
- Do: "Use the logo only when it directly relates to OpenAI services."
- Do: "Follow OpenAI's style guides and usage terms."
- Do: "Use the logo exactly as provided and acknowledge that it belongs to OpenAI."
- Don't: "Use the logo without permission or outside OpenAI's terms."
- Don't: "Misrepresent your relationship with OpenAI, imply endorsement, or confuse users about sponsorship."
- Don't: "Use the logo more prominently than your own or in unrelated contexts."
- Don't: "Place the logo on tangible merchandise, promotional items, or modify it in any way."
- Don't: "Incorporate the logo into your own branding, trademark, or design a similar logo."

**Blossom (het symbool)**
- "DON'T add any colors to the Blossom" · "DON'T add any unauthorized elements" · "DON'T use the Blossom over a busy image" · "DO use the established spacing rules" · "DO use the Blossom with lots of open space"
- Bij het woordmerk: "Our primary wordmark requires prescribed clear space and should NOT be used with the Blossom."

**Samenwerkingen ("Brand partnerships")**: "All co-branded materials must undergo an approval process by both brands". Dat gaat over een lockup van twee logo's naast elkaar. Wij maken geen lockup en zetten ons logo niet naast dat van OpenAI; dit is dus niet van toepassing.

**Terms of Use**: je mag de naam en het logo van OpenAI alleen gebruiken volgens de Brand Guidelines (zie https://openai.com/policies/row-terms-of-use/).

**Conclusie: ja, onder voorwaarden.** De richtlijnen richten zich uitdrukkelijk op derden ("customers, developers") en geven toestemming zolang het gebruik binnen de richtlijnen blijft ("Only use our Marks if they adhere to these brand guidelines"; "The permission we grant …"). Een knop die naar ChatGPT linkt, "directly relates to OpenAI services". De "Don't" "without permission" lezen wij als: zonder de toestemming die deze richtlijnen geven. Restonzekerheid: de richtlijnen noemen geen voorbeeld van een link naar ChatGPT, en het blok "Non-partnerships" was niet leesbaar (alleen "Read more"). Wie zekerheid wil: vraag het na bij `partnercomms@openai.com` (het adres dat de pagina noemt voor vragen over logogebruik).

**Voorwaarden voor frontend**
1. **Welk teken**: het **OpenAI-symbool (Blossom)**, monochroom. **Niet** het app-icoon van ChatGPT (groen of zwart vlak): dat staat niet in de richtlijnen. **Niet** het woordmerk "OpenAI": naast de naam "ChatGPT" verwart dat, en het woordmerk heeft eigen vrije-ruimteregels.
2. **Bestand**: via de link **"Download logos"** op https://openai.com/brand/. Neem uit dat pakket de Blossom in **zwart** (licht thema) en **wit** (donker thema), als SVG. Op de pagina staan ook bestanden als `Blossom_Light.svg`; gebruik alleen wat in het downloadpakket zit. **Niet** het ZIP met "Partnership Templates" (https://cdn.openai.com/brand/OpenAI-Partnership-Templates-2025.zip): dat is voor lockups.
3. **Ongewijzigd**: paden en viewBox zoals geleverd. Geen andere kleur, geen effecten, geen kader of cirkel eromheen, niet bijsnijden. Wissel tussen licht en donker door **de geleverde zwarte en witte variant** te gebruiken, niet door zelf een `fill` te kiezen. Levert OpenAI maar één kleur, meld het dan aan UX; dan geen eigen kleurvariant maken.
4. **Lokaal**: beide SVG's als symbool in de SVG-sprite (design system §8.32), bijv. `logo-openai-black` en `logo-openai-white`. Nooit laden van `openai.com` of `cdn.openai.com`. Zet de bron en de datum van downloaden in een `README` naast de bestanden (bijv. `web/src/icons/brands/README.md`).
5. **Maat en ruimte**: 24 × 24 px (`size.iconL`), minstens 12 px vrije ruimte tot de naam en 16 px boven en onder (de rij is 56 px). Geen ander element tegen het logo aan. De richtlijnen noemen geen minimale maat ("appropriate size"); controleer bij het downloaden of het pakket een minimum of een vrije-ruimteregel in pixels noemt, en meld afwijkingen aan UX.
6. **Prominentie**: het logo staat alleen in de laag van de AI-prijszoeker, klein, naast de naam. Het woordmerk "Comparun" in de header (18/24, 600) blijft groter. Geen logo op de primaire knop op de pagina, in de header, footer, meta-afbeeldingen (`og:image`) of op "Hoe we werken".
7. **Geen suggestie van steun**: de uitlegregel in de laag noemt de eigendom en zegt dat er geen samenwerking is (zie §3).
8. **Intrekken**: OpenAI kan de toestemming intrekken ("usage must stop promptly"). Het logo moet met één wijziging weg te halen zijn (één plek in de sprite + één veld per assistent).

---

## 2. Anthropic (knop "Claude")

**Bron 1**: Anthropic, "Anthropic Trademark Guidelines", https://www.anthropic.com/legal/trademark-guidelines ("Effective Aug 1, 2024"; geraadpleegd 4 december 2026).
> "These guidelines apply to your use of any trademarks owned by Anthropic, PBC or its affiliates ("our trademarks")."
> "You may only use our trademarks as specifically permitted by us and only in materials we approve beforehand."
> "You may not use our trademarks in a manner that implies Anthropic's sponsorship or endorsement, or a relationship or affiliation with Anthropic, except as we expressly authorize."
> "We will supply an image (or images) of the trademark(s) for your use" …
> "No alterations of our trademarks (changes to color, font, proportion, or otherwise) are permitted."
> "We may terminate permission to use our trademarks at any time."
> Voor verzoeken: "please email marketing@anthropic.com."

**Bron 2**: Anthropic, "Consumer Terms of Service", §13 "Use of our brand", https://www.anthropic.com/legal/consumer-terms (ingang 8 oktober 2025; geraadpleegd 4 december 2026). Zonder voorafgaande schriftelijke toestemming mag je naam, logo's en andere merken van Anthropic niet gebruiken "in connection with products or services other than the Services", of op een manier die een band, steun of sponsoring suggereert. "To seek permission, please email us at marketing@anthropic.com."

**Conclusie: nee.** Logogebruik kan alleen met toestemming vooraf en met beeldmateriaal dat Anthropic zelf levert. Er is geen algemene toestemming voor derden. **De naam "Claude" als tekst blijft**: dat is een feitelijke verwijzing naar het product waar de link heen gaat.

**Voor frontend**: geen logo, geen bestand. Rij = naam in tekst (zie §3 voor de uitlijning). Komt er later schriftelijke toestemming met een geleverd bestand, dan volgt dezelfde opbouw als bij OpenAI (24 px, ongewijzigd, lokaal).

---

## 3. Perplexity (knop "Perplexity")

**Bron 1**: Perplexity, brandpagina, https://www.perplexity.ai/hub/brand (geraadpleegd 4 december 2026). Het oude adres `live.standards.site/perplexity` verwijst hierheen ("Perplexity Brand Guidelines have moved to perplexity.ai/hub/brand").
- De pagina biedt logobestanden aan (SVG, in "Off Black" en "Off White": "Off Black for light grounds, Off White for dark"), maar bevat **geen regels voor gebruik door derden**: niets over toegestaan gebruik, vrije ruimte, minimale maat of steun/samenwerking. De pagina is duidelijk voor het eigen team geschreven ("Need a new sub-brand logo? Please ask Brand Design in #design-creative-requests.").

**Bron 2**: Perplexity, "Terms of Service", https://www.perplexity.ai/hub/legal/terms-of-service (versie met ingang 1 januari 2027) en de huidige versie https://www.perplexity.ai/hub/legal/terms-of-service-prior-2026-01-23 ("Last updated January 23, 2026"); beide geraadpleegd 4 december 2026. §5.2 in beide versies:
> "You may not do any of the following in connection with your use of the Services," … "unless applicable laws or regulations prohibit these restrictions or you have our written permission to do so:"
> (c) "use, reproduce or remove any copyright, trademark, service mark, trade name, slogan, logo" … "or other proprietary notation displayed on or through the Services;"

§6.2: "The Company's name, trademarks, logo and all related names, logos, product and service names" … "are trademarks of the Company or its affiliates or licensors."

**Conclusie: nee / onduidelijk.** Er zijn bestanden, maar geen gepubliceerde toestemming voor derden; de gebruiksvoorwaarden vragen schriftelijke toestemming voor het gebruik van hun logo. Volgens D35 dus **alleen de naam als tekst**.

**Voor frontend**: geen logo, geen bestand. Download **niet** de bestanden van de brandpagina "voor later".

---

## 4. Wat dit betekent voor het ontwerp (vervallen door D36)

- **Volgorde**: blijft alfabetisch: ChatGPT, Claude, Perplexity. Het logo verandert de volgorde niet.
- **Uitlijning**: elke rij heeft vooraan een vak van 24 px (plus 12 px ruimte). Bij ChatGPT staat daar het logo; bij Claude en Perplexity blijft het leeg. Zo beginnen de drie namen op dezelfde lijn en springt geen rij in.
- **Uitlegregel in de laag** (verplicht zolang er een logo staat; OpenAI vraagt de eigendom te vermelden en geen steun te suggereren). Achter de bestaande uitleg:
  - NL: "Het OpenAI-logo is een merk van OpenAI. Geen van deze bedrijven sponsort of steunt Comparun."
  - EN: "The OpenAI logo is a trademark of OpenAI. None of these companies sponsors or endorses Comparun."
  - Waarom niet "we werken niet met hen samen": we gebruiken Claude van Anthropic voor de scores (D30). "Sponsort of steunt" is waar en precies.
- Details: design system §8.20 en `screens/detail.md` §3.2.1.

## 5. ~~Open vraag voor de PO~~ Besloten (D36)

**Besloten in D36 (18 december 2026)**: optie 3, geen logo's tot alle drie mogen; optie 2 (toestemming vragen) wordt niet gedaan. Specs en mock zijn hierop aangepast: geen logovak, geen eigendomszin.

**Neutraliteit.** Met één logo tussen twee namen springt ChatGPT eruit, terwijl de lijst neutraal moet zijn (alfabetisch, geen voorkeur). Opties:
1. **Zoals nu (D35 letterlijk)**: logo bij ChatGPT, naam bij Claude en Perplexity.
2. **Toestemming vragen** bij Anthropic (`marketing@anthropic.com`) en Perplexity (via het adres in hun voorwaarden of de brandpagina). Kost niets; tot er antwoord is geldt optie 1 of 3.
3. **Geen logo's tot alle drie mogen** (alle rijen gelijk). Advies UX: **optie 3**, eventueel met optie 2 erbij. Een lijst waarin één merk een beeld krijgt, ziet eruit als een aanbeveling; dat botst met "wij verdienen er niets aan" en met de rust van de pagina.

~~De specs en de mock volgen nu optie 1.~~ Vervallen door D36.

## 6. Wanneer opnieuw kijken
- Vlak voor livegang (alle drie de bronnen).
- Als OpenAI de richtlijnen wijzigt ("We may update the guide, and changes must be made in accordance with our updates within a reasonable time").
- Als Anthropic of Perplexity toestemming geeft of richtlijnen voor derden publiceert.
- Als er een assistent bij komt: eerst deze controle, dan pas een logo.
