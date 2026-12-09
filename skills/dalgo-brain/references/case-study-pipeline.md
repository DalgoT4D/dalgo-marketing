# Case Study Pipeline — from raw customer material to published case study

The end-to-end path from a partner's raw source material (webinar recording,
interview video, impact assessment) to a Dalgo case study. Two stages, two
tools: the **/customer-knowledge skill** produces the evidence base; **this
file plus dalgo-brain** turns it into the story.

## Stage A — Evidence base (run /customer-knowledge first)

Every case study is grounded in a **vetted customer-knowledge sheet** — the
`Raw Extract | Polished Version` workbook the /customer-knowledge skill
produces (`skills/customer-knowledge/` in this repository). It extracts
transcripts, restores mangled entities against a logged glossary, cleans
chunk-by-chunk under a "clean, never compose" contract, and runs an
independent hallucination audit that outputs BLOCK/CHECK flags for human
review.

**Hard gate: no case study is drafted from an unvetted sheet.** The sheet's
Sources tab has a Vetted checkbox per source — [Dalgo PMM Lead] (or the reviewing human)
ticks it after adjudicating flags. Until then, the material is not quotable.
This gate exists because case studies carry Dalgo's proof stats; one invented
number poisons the whole proof system.

Vetted sheets live in Customer Context
([internal Drive folder (redacted)](#internal-drive-redacted)).

## Stage B — Drafting the case study

### Format: match the published pattern

Format is informed by past case studies — before drafting, read one or two
recent ones from the Dalgo blog
([projecttech4dev.org/blogs/?category=dalgo](https://projecttech4dev.org/blogs/?category=dalgo));
the SHOFCO and STiR pieces are the register benchmarks. The recurring arc:

1. **Mission lede.** The org's origin and mission, told humanly (SHOFCO opens
   with a soccer ball and 20 cents). Dalgo does not appear in the opening.
2. **Who they are and at what scale.** Programs, geography, beneficiaries —
   concrete numbers from the vetted sheet.
3. **The data challenge (the "before").** Name the tools, count the hours.
   "CommCare, Kobo, Mobiwater, Google Sheets, and paper" beats "fragmented
   systems."
4. **What they tried first** *(when the sheet supports it)*. Failed or partial
   prior attempts (SHOFCO's CommCare + Power BI stack) make the turn to Dalgo
   credible and honest — this is the "acknowledge the messiness" voice
   principle doing structural work.
5. **The turn to Dalgo.** Why they chose it — in their reasons, not ours.
6. **What was built.** Pipelines, dashboards per stakeholder level, training
   hours. Specific, not architectural.
7. **Impact.** Decision-making and confidence outcomes lead; time savings
   follow as secondary proof (pre-decided call — do not re-litigate).
8. **What made adoption work.** Lessons in the partner's own framing
   (co-creation, leadership endorsement, feedback loops).
9. **Verbatim testimonial**, attributed with name, role, org.
10. **What's next** for the partner.

Length: match recent published case studies (roughly 1,200–1,800 words).
Register: Sage — calm, evidence-led. NGO is the hero; Dalgo is the guide.

### Anchor to Reasons to Believe

Each case study is evidence for the RTB system, not free-floating praise.
Before drafting, open `references/positioning.md` → "Reasons to Believe" and
pick the **one or two RTBs this partner's story actually proves** (e.g.
SHOFCO proves RTB 5 — real, measurable outcomes — and RTB 3 — your data
stays yours, via the NGO-owned warehouse and row-level security). Shape the
impact section so those RTBs are demonstrated by the partner's numbers, never
asserted. One asset = one lead benefit + at most one proof point still
applies; the second RTB stays supporting texture, not a second headline.

### Sourcing rules (non-negotiable)

- **Quotes:** verbatim from the vetted sheet's Polished column only, attributed.
  Never paraphrase, never quote from the Raw column (ASR errors), never quote
  a chunk that still carries an open flag.
- **Numbers:** every figure traces to a specific row of the vetted sheet or an
  existing entry in the proof stats bank. If a number appears in both and they
  disagree, stop and resolve with [Dalgo PMM Lead] before drafting.
- **Names/tools:** spellings come from the sheet's Substitutions tab (the
  entity log), which is already reconciled against published sources.

### After publication

Feed the system back:
1. New verified numbers from the case study → propose additions to the
   "Key proof stats" bank in SKILL.md (with the case study as source).
2. Strong verbatim lines → propose for `references/voice-of-customer.md`.
3. The published URL → add to the partner's row in the knowledge sheet's
   Sources tab, closing the loop from raw recording to published proof.

## Validation

Run dalgo-brain's three checks (positioning / voice / proof), plus one more:
**traceability — could you point to the sheet row behind every number and
quote?** If any answer is "it's roughly what they said," it goes back to the
sheet.
