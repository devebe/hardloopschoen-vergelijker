# CLAUDE.md — Hardloopschoen vergelijker

Een website die alle informatie over hardloopschoenen bij elkaar brengt, zodat lopers schoenen eerlijk kunnen vergelijken. Mobile-first, Engels en Nederlands, gericht op de Europese markt.

## Lees eerst
Lees `docs/PRODUCT_BRIEF.md` voordat je aan een taak begint. Dit is de bron van waarheid voor scope en productbeslissingen. Twijfel je of iets binnen scope valt, of wijkt je werk af van de brief? Leg het dan voor aan de PM-agent in plaats van zelf te beslissen.

## Team
Dit project wordt gebouwd door een multi-agent team via Claude Code: PM, UX designer, frontend developer, backend developer, DevOps en QA. De product owner stuurt de PM-agent aan.

- Agentdefinities: `.claude/agents/`
- Rollen, eigenaarschap en werkstroom: `docs/TEAM.md`
- Beslissingen (ADR's): `docs/decisions/`
- Voortgang richting MVP: `docs/STATUS.md`
- Starten als PM: `claude --agent pm`

## Uitgangspunten
- MVP eerst: zoeken, detailpagina per schoen, vergelijking met de 3 meest gelijkende schoenen.
- Specs van de fabrikant zijn leidend voor objectieve waarden (stack height, drop).
- De dagelijkse scraper draait zonder LLM-tokens per run. Interpretatie met een LLM is een aparte job met harde begrenzing van het tokenverbruik (`docs/interpretation-job.md`).
- De frontend blijft licht en vooraf/server-side gerenderd en volgt het design system van de UX designer.
