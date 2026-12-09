# Decisions

Open content and setup decisions for the handover. One row per decision. A row is closed when it has an answer, who gave it, and a date. Until then, nothing downstream changes.

| # | Decision | Options | Owner | Needed by | Answer | Decided on |
|---|---|---|---|---|---|---|
| 1 | Public or private repository | Private (recommended: transcripts name people; the skills hold sheet IDs). Public only if transcripts, IDs and the two internal skills stay out | Leadership | Week 0 | | |
| 2 | DPDP wording | "DPDP compliant" (CLAUDE.md) / "DPDP-readiness in progress" (dalgo-brain) / "Dalgo is DPDP-compliant as a Data Processor, independently audited by Pacta. Your organisation remains the Data Fiduciary." (website ground truth) | Leadership | Week 0 | | |
| 3 | Connector count | 300+ / 500+ (Airbyte's catalogue) / 600+ (live on dalgo.org) | Product | Week 0 | | |
| 4 | Successor | Named person, with one day in the week of 5 Jan 2027 for the acceptance test | Leadership | 19 Dec 2026 | | |
| 5 | Editorial brochure kit | Keep in the repo / move to Drive with the brand kit | Marketing | 12 Dec 2026 | | |
| 6 | Drive home for session decks and recordings | Data Education / the Feb 2026 Data Education folder / Claude Context > Data Education + Other Webinars | Marketing | Week 1 | | |
| 7 | Bhumi volunteer count | 130,000 (deck) / 125,000 (Bhumi, Sep 2026) | Marketing, confirm with Bhumi | Week 1 | | |
| 9 | Claude artifacts the skills depend on | Rule for every skill: anything built in a Claude artifact (Claude Design, a Claude Code artifact) must be regenerable from files in this repo, and the artifact link is a convenience only. Applies to the Case Study Studio (the case study template hub: export its templates into `references/design/`) and to data lifecycle intelligence (the Lead Magnet Design System V3 and the handoffs, already exported under `3-design/`; confirm nothing is only in the artifact). Checked in each skill's PR | Marketing | the studio and lifecycle PRs | Rule agreed 9 Dec 2026 | 9 Dec 2026 |
| 8 | Which Meera is canonical | Implementer across 3 districts (earlier deck) / portfolio owner across 30 programmes (31 Oct 2026 funder edition) | Marketing | Week 1 | | |

Once decisions 2 and 3 are closed, write the answer into all three places: `CLAUDE.md`, `skills/dalgo-brain/SKILL.md` and `references/positioning.md`, and the website audit's `references/ground-truth.md`.
