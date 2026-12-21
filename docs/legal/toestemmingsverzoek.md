# Standaard-toestemmingsverzoek aan reviewers

_PM, 21 december 2026. Status: **concept, ter goedkeuring door de PO**. Hoort bij de ADR voor het databeleid voor reviews._

De PO verstuurt elk verzoek zelf, vanaf het projectadres zodra dat er is (D32). In de repo leggen we alleen vast **wat** er is gevraagd en wat het antwoord was (toestemming ja/nee, datum, reikwijdte), niet de e-mails zelf (A4.9).

## Wat we vragen en wat de bron terugkrijgt
| Onderdeel | Gevraagd | Nodig voor |
|---|---|---|
| **1. Scores afleiden en linken** (verplicht onderdeel) | Hun openbare review lezen, ook met AI, en daaruit in eigen woorden een scorebereik per kenmerk afleiden. Dat bereik tonen met hun naam, het medium, de datum en een link | Elke bron op de site |
| **2. Eén zin citeren** (optioneel) | Per review hooguit één letterlijke zin, direct naast onze score als onderbouwing, met naam en link | Citaten (optie C) |
| **3. Die zin vertalen** (optioneel) | Een eigen vertaling naar EN of NL, gelabeld als "vertaling: Comparun", altijd met het origineel ernaast | Citaten in een andere taal |

**Wat de bron terugkrijgt:**
- **Naamsvermelding** bij elke score: reviewer, medium, datum.
- **Een prominente link** naar het artikel (en de video, als die er is), bij elke schoen die ze reviewden.
- **Verkeer.** We vervangen de review niet: we publiceren geen samenvatting per review, alleen oordelen over alle reviewers heen.
- **Geen logo's**, geen schijn van partnerschap of keurmerk.
- **Altijd terug te trekken**: één mail is genoeg; we verwijderen dan binnen 7 dagen.
- Geen geld, geen affiliatelinks, geen advertenties (hobbyproject).

## Tekst (Engels)

> **Subject:** Permission request: linking and summarising your running shoe reviews on Comparun
>
> Hi [naam],
>
> I'm [naam PO], and I'm building Comparun ([comparun.devebe.nl](https://comparun.devebe.nl)), a non-commercial hobby project that helps runners in Europe compare running shoes. We show the manufacturer's specs alongside the opinions of a small number of reviewers who actually ran in the shoe. [Medium] is one of the sources we'd most like to include.
>
> Before we use any of your work, I'd like to ask your permission explicitly. Please let me know which of the following you're OK with:
>
> 1. **Deriving scores and linking (the core).** We read your published review (with the help of AI, always checked by a person) and express your verdict in our own words, as a score range per attribute, for example "cushioning 7–9". We show it with your name, [medium], the date of the review and a prominent link to your article (and video, if there is one). We do not republish your text, and we don't publish a summary of your individual review: only our combined verdict across all reviewers.
> 2. **Optional: quoting one sentence.** At most one sentence per review, shown directly next to our score as the reason for it, with your name and a link.
> 3. **Optional: translating that sentence.** Our own translation into English or Dutch, clearly labelled as our translation, always shown next to your original.
>
> What you get in return: attribution with every score, a prominent link and traffic to your review, and no use of your logo or any suggestion of endorsement. We don't use affiliate links or ads. You can withdraw permission at any time with a single email, and we'll remove your content within 7 days.
>
> A short reply like "yes to 1 and 2, not 3" is enough. Happy to answer any questions.
>
> Thanks,
> [naam PO]
> Comparun — [projectadres]

## Aanvulling voor de drie lopende verzoeken
Op 1 december vroegen we toestemming aan Doctors of Running, Road Trail Run en The Run Testers (A4.10). De tekst staat niet in de repo. Volgens A9.3 beloofden we daarin maximaal één zin per citaat. Of we **expliciet** vroegen om scores af te leiden, om citaten te vertalen en om de afstand tot een samenvatting per review, is niet na te gaan.

**Voorstel:**
- **Nog geen antwoord**: een korte follow-up met de drie punten hierboven, zodat het antwoord precies zegt wat mag.
- **Wel een "ja" zonder reikwijdte**: met dezelfde follow-up vragen welke van de drie punten gelden. Tot het antwoord er is, alleen punt 1.

> **Subject:** Re: Permission request — a quick clarification
>
> Hi [naam],
>
> A short follow-up to my email of 1 December. To be precise about what we'd do with your reviews, could you let me know which of these you're OK with?
>
> 1. Deriving a score range per attribute in our own words, with your name, [medium], the date and a prominent link (no republishing of your text, no per-review summary).
> 2. Optional: quoting at most one sentence per review, next to our score.
> 3. Optional: our own translation of that sentence into English or Dutch, labelled as such, next to the original.
>
> You can withdraw at any time and we'll remove your content within 7 days. Thanks again!
>
> [naam PO]

## Vastleggen per bron (in `data/`, na het antwoord)
`permission_status` (`gevraagd`, `ja`, `nee`, `geen_antwoord`), `permission_scope` (set van `scores_link`, `quote`, `translate`), `permission_requested_at`, `permission_answered_at`. Geen e-mailtekst en geen persoonlijke e-mailadressen.
