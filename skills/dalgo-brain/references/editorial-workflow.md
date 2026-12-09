# Dalgo Editorial Review System

The workflow that turns the six-person [review board](review-board.md) into a repeatable pipeline. Every substantive Dalgo piece — customer-facing or internal-with-external-reach — passes through these seven stages before it publishes.

**How to run it.** For a full pre-publication review, walk the stages in order and report findings *stage by stage*, naming the reviewer who owns each. A stage that fails sends the piece back with a specific fix — it does not pass "with reservations." Stage 7 is the only stage that can publish; the first six can only clear a piece *to the next stage*.

**When to run the full seven vs. a lighter pass.**
- **Full seven:** anything published under Dalgo's name — case studies, blog posts, website copy, decks, press, newsletters, webinar listings, funder-facing materials.
- **Fast lane (Stages 1, 6, 7):** short internal notes, quick social replies, low-stakes copy — fact-check, voice, gatekeeper. Escalate to the full seven the moment a metric, a technical claim, or an impact claim appears.

**Ordering logic.** Accuracy is cheapest to fix and most expensive to ship wrong, so facts and technical truth come first. Relevance and strategy come next — a piece can be true and still not matter. Positioning and voice come after — a piece can be true, relevant, and still not sound like Dalgo. The gatekeeper is last because engagement and publish-safety are only worth judging once the substance is settled.

---

## Stage 1 — Fact Accuracy

- **Reviewer:** M&E Expert (lead) + Data SME (supporting), cross-checked against the proof-point library and customer transcripts.
- **Objective:** Every fact, metric, quote, and named outcome is true and traceable to a named source.
- **Pass criteria:** Every number, org name, date, and quote is verifiable against `references/voice-of-customer.md`, the proof-point library, or a linked Drive source. Quotes are verbatim and attributed. No stat without a named origin.
- **Fail criteria:** Any invented, rounded-past-recognition, or unsourced metric; any paraphrased-as-verbatim quote; any claim ("25+ NGOs," "under 10% churn," "1 week → 1 hour") that can't be traced to source. Fabricated proof points fail instantly and are logged.

---

## Stage 2 — Technical Accuracy

- **Reviewer:** Data SME (lead) + M&E Expert (for measurement/evaluation terms).
- **Objective:** Every technical and measurement claim is correct and correctly scoped.
- **Pass criteria:** Data terms (ELT, warehouse, pipeline, connector, transformation, row-level security) are used precisely; architecture claims match how Dalgo actually works; AI claims are specific and shipped (Chat with Data = piloted); "real-time" is honest for the cadence; MEL terms (monitoring vs. evaluation, output vs. outcome, indicator, log frame) are used correctly; simplifications stay directionally true.
- **Fail criteria:** ETL/ELT confusion; wrong tool category (Superset called "Power BI," a collection tool called "BI"); vague "AI-powered"; overstated "real-time"; an output sold as an outcome; a causal impact claim Dalgo can't make; any simplification a practitioner would call flat wrong.

---

## Stage 3 — NGO Relevance

- **Reviewer:** Program & Implementation Expert (lead) + Impact & Learning Specialist (supporting).
- **Objective:** The piece reflects real NGO conditions and is executable by a real organization.
- **Pass criteria:** Assumes lean teams and imperfect data, not a data department; acknowledges field/collection constraints (paper, WhatsApp, Excel, patchy connectivity); shows the honest onramp (consulting-supported onboarding, weeks-to-months timelines); treats adoption as work; a real program manager could see a path they could walk.
- **Fail criteria:** "Switch it on in minutes" magic; assumed data team; field messiness wished away; adoption assumed rather than earned; timelines inflated into instant results; the org's real starting point ignored.

---

## Stage 4 — Strategic Clarity

- **Reviewer:** NGO Leadership Reviewer (lead) + Impact & Learning Specialist (supporting).
- **Objective:** The piece matters — it connects to a real stake and lands the primary benefit.
- **Pass criteria:** Answers "why should leadership care?" early; connects to a leadership stake (funder credibility, scaling, professionalism, board defensibility); leads with decision-making/confidence, with time-saved as secondary proof; ties data work to a decision or action (a visible learning loop); the call to action is one the reader can act on; governance/cost concerns are addressed where a cautious reader would raise them.
- **Fail criteria:** No organizational stake; leads with time-saved to a decision-maker audience; stops at "cleaner data / a dashboard" with no decision attached; a placeholder or unauthorizable CTA; governance/cost anxieties raised then left unanswered.

---

## Stage 5 — Consistency with Dalgo Positioning

- **Reviewer:** PMM & Comms Reviewer (lead), against `references/positioning.md`.
- **Objective:** The piece holds the line on what Dalgo is, is not, and how it's differentiated.
- **Pass criteria:** NGO is the hero, Dalgo the guide; nonprofit-specificity is present (not "social impact orgs" generic); the two-step arc (Automate the Chaos → Illuminate the Story) is intact; Dalgo 2.0 framed as expansion, never as fixing 1.0; RTBs used only with verified proof; competitive framing acknowledges the alternative's logic before reframing; consistent with "What We Are Not."
- **Fail criteria:** Generic "data platform for social impact"; Dalgo as hero; time-saved as headline benefit; 2.0 framed as correcting a failure; invented RTBs; a competitor dismissed as a "bad choice"; consulting sold as a separate product rather than an onramp; positioning that contradicts the positioning file.

---

## Stage 6 — Voice Review

- **Reviewer:** PMM & Comms Reviewer (lead), against `references/voice-and-tone.md`, `references/voice-dna.md`, and `references/writing-examples.md`.
- **Objective:** It sounds like Dalgo — Sage register, plainspoken, specific, understated.
- **Pass criteria:** No banned words or contrast constructions; no banned opener; before/after is the natural unit; one move per paragraph; concrete over abstract (named org, role, number); warmth through specificity, not adjectives; the close is as specific as the opener; format and length fit the channel; passes the generic-SaaS test.
- **Fail criteria:** Any banned word/construction survives; abstraction where a specific belonged; warmth-by-adjective; a placeholder close ("find out more"); jargon performing intelligence; register drift into the Caregiver shadow ("empowering nonprofits to unlock their potential"); the piece could have been written about any SaaS company.

---

## Stage 7 — Final Publication Approval

- **Reviewer:** PMM & Comms Reviewer, as final gatekeeper. This is the only stage that can publish.
- **Objective:** The piece is not only accurate and on-brand but genuinely engaging — and safe to publish.
- **Pass criteria:** Message clear in the first few sentences; a compelling insight, not just information; a memorable, repeatable takeaway; data → decision → impact throughline intact; works across channels (newsletter / webinar / LinkedIn); every prior stage cleared; and it is safe to publish — no fabricated quote, no unsourced metric, no impersonation of a real person or org.
- **Fail criteria:** Buried lede; information without insight; no memorable takeaway; an unresolved failure from any earlier stage; anything unsafe to publish. The gatekeeper's "no" stops the piece regardless of prior approvals.

---

## Failure handling

- A failed stage returns the piece to the author with the reviewer named and a **specific rewrite**, not a vague note. "This fails Stage 6" is useless; "'leverage your data' → 'put your data to work'" is the standard.
- A piece that fails a stage re-enters at that stage after revision — earlier passed stages don't need re-running unless the fix touched them.
- When reviewers genuinely disagree and the documents don't settle it (see "Handling disagreement" in [`review-board.md`](review-board.md)), the piece is flagged with both views surfaced and the open question is logged in [`living-knowledge.md`](living-knowledge.md). The workflow never manufactures a consensus that the institutional record doesn't support.

---

## One-line stage map

| Stage | Question | Owner |
|---|---|---|
| 1. Fact Accuracy | Is every fact and number true and sourced? | M&E Expert + Data SME |
| 2. Technical Accuracy | Are the technical and measurement claims correct? | Data SME + M&E Expert |
| 3. NGO Relevance | Could a real NGO actually do this? | Program & Implementation Expert |
| 4. Strategic Clarity | Why should leadership care, and does it lead with the right benefit? | Leadership Reviewer |
| 5. Positioning Consistency | Does it hold the line on what Dalgo is? | PMM & Comms Reviewer |
| 6. Voice | Does it sound like Dalgo? | PMM & Comms Reviewer |
| 7. Publication | Is it engaging, memorable, and safe to publish? | PMM & Comms Reviewer (gatekeeper) |
