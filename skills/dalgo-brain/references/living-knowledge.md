# Dalgo Living Knowledge

The mechanism that makes the Dalgo Brain get smarter every time a new document is added. This file is not content to copy from — it is the *process* for merging new knowledge without overwriting what's already trusted, plus the running record of what's known, what's missing, and what's changed.

**Prime directive: merge, don't overwrite.** New documents are added to the institutional record, not swapped in for it. When new knowledge refines an existing claim, the existing file is updated in place with the new source cited. When new knowledge contradicts an existing claim, the contradiction is *preserved and flagged* — never silently resolved.

---

## How new knowledge enters the brain

When a new document arrives (transcript, case study, deck, newsletter, research paper, product doc, webinar), run this loop:

1. **Read for patterns, not summary.** The job is never to summarize the document. It's to find the *reusable pattern* — a proof point, a customer phrase, a pain articulation, a voice move, a technical fact, an objection.
2. **Route the pattern to its home file:**
   | Pattern type | Goes to |
   |---|---|
   | Verified metric / named outcome | proof-point library + `positioning.md` key stats |
   | Verbatim customer quote / pain articulation | `voice-of-customer.md` |
   | A voice move worth imitating | `voice-dna.md` + `writing-examples.md` |
   | A positioning shift or new RTB proof | `positioning.md` |
   | A new objection + response | `voice-of-customer.md` objection library |
   | A reviewer catching a new class of mistake | the relevant persona in `review-board.md` |
   | Anything that doesn't fit / is unresolved | this file's **Open Gaps** and **Change Log** |
3. **Check for an existing home before creating a new one.** Update the file that already covers this rather than duplicating. Three near-identical entries mean the vocabulary should be promoted, not repeated.
4. **Apply the promotion threshold.** A single customer's phrase is an anecdote. **Three or more independent sources** promote it to controlled vocabulary or an anchor phrase. Never let one org's wording become a "market pattern" on its own.
5. **Preserve disagreement.** If the new document contradicts an existing claim, record both under **Contradictions to Preserve** with sources — do not force consensus.
6. **Strengthen the reviewers.** If a document reveals a mistake the board *should* have caught but no persona covers, add that check to the right reviewer's checklist and note it in the Change Log.
7. **Log it.** Every material change gets one line in the Change Log below.

---

## How the reviewers evolve

The six-person board is not fixed. It sharpens as evidence accumulates:

- **New Common Correction** → when a mistake recurs across 2+ real pieces, add it to the relevant reviewer's "Common Corrections."
- **New Escalation trigger** → when a piece slips through and causes a problem, add the trigger that would have caught it to that reviewer's Escalation Rules.
- **New Review Question** → when a useful question emerges in an actual review, add it to that persona's list.
- **New reviewer** → only when a genuinely new lens is needed that none of the six covers, and there's a document base to ground it in. Do not invent a reviewer for expertise the record doesn't hold.

Every reviewer change is logged below, so the board's evolution is auditable.

---

## Open Gaps (what the record doesn't yet cover)

*Identify gaps instead of hallucinating. When a review needs knowledge that isn't in the documents, log it here rather than guessing.*

| Gap | Why it matters | What would close it |
|---|---|---|
| **DPDP compliance status** — CLAUDE.md says "DPDP compliant"; `positioning.md` says "DPDP-readiness in progress." Aug 2026 webinar adds: Pacta review of contracts, terms, policies and methods of operation completed; policies updated; a DPDP-aligned SOP written; "90% there if not 100," with "one or two small threads to close." | A governance/leadership claim that must not be overstated to funders. | Confirmation that the remaining threads are closed, and a dated internal sign-off. Until then, written copy uses "DPDP-aligned" / "built to meet India's DPDP Act" — see `feature-articulation.md` → Trust & Access. |
| **East Africa proof depth** — SHOFCO (Kenya) is the main East Africa case; positioning claims partners "across India and East Africa." | Geographic credibility for the stated market. | More named East Africa outcomes to match the India depth. |
| **"600+ connectors" provenance** — cited as an RTB; the named native connectors (SurveyCTO, CommCare, Kobo, Avni, Glific, mGramSeva) are the credible backbone. | Data SME needs to defend the number if pressed. | Source for the 600+ figure and what it counts. |
| **Chat with Data maturity** — "live (piloted)." | AI claims must be precise; the line between piloted and GA matters. | Current product status; update `positioning.md` anti-pattern note when it moves. |
| **Quantified impact (not efficiency) outcomes** — most proof is efficiency (time saved); SHRI (99% uptime, cost-per-use) is the rare program-outcome case. | The M&E Expert flags efficiency-sold-as-impact; more true outcome data would let Dalgo make stronger, honest impact claims. | Program-outcome metrics attributable (as contribution) to better data use. |
| **Churn / scale figures freshness** — "25+ NGOs, under 10% churn." | Dated figures erode credibility. | Current numbers; refresh date. |

*Add a row whenever a review hits a wall the documents can't answer. Remove a row only when a sourced document closes it — and log that in the Change Log.*

---

## Contradictions to Preserve

*Where sources genuinely disagree, hold the tension — don't average it.*

| Tension | Source A | Source B | Handling |
|---|---|---|---|
| DPDP status | CLAUDE.md: "DPDP compliant" | `positioning.md`: "DPDP-readiness in progress" | Use the more conservative claim ("readiness in progress") in funder-facing copy until reconciled. Flagged as an Open Gap. |
| "Leverage" as a titling verb | `voice-and-tone.md`: banned as a verb | `event-and-session-copy.md`: allowed in webinar *titles* as sector convention | Both true, scoped by context: banned in Dalgo's own narrating voice; permitted only in sector-convention event titling. Not a real contradiction — a documented exception. |

---

## Change Log

*One line per material change. Newest first. This is how the brain's evolution stays auditable.*

- **2026-08-11** — Added `feature-articulation.md`: the standing pattern for how Dalgo explains product features, abstracted from the Aug 2026 product webinar demo ([Dalgo team member], SPM) with docs.dalgo.org as the naming source. Captures the six-move sequence (anchor to one org → show the destination → name the field behaviour → name the mechanism once → land the payoff as a decision → state the limit), the pull/push frame for adoption, canonical articulation per feature, the scope-not-superiority differentiation answer, the open-source-pricing answer, and feature-copy anti-patterns. SKILL.md routing table and reference table updated. New voice moves logged for `voice-dna.md`: "Don't let the dashboard die a silent death" and "and neither should they."
- **2026-08-11** — DPDP open gap refined (not closed): the Aug 2026 webinar adds a source — policies, contracts and an SOP reviewed against DPDP with Pacta and updated; described on the call as "90% there if not 100," while a second speaker on the same call asserted flat compliance. Written funder-facing copy continues to use the conservative wording ("DPDP-aligned" / "built to meet India's DPDP Act"). Recorded in the gap row below.
- **2026-07-23** — Added the Editorial Review Board: six reviewer personas (`review-board.md`), the 7-stage editorial workflow (`editorial-workflow.md`), the Voice DNA guide (`voice-dna.md`), and this living-knowledge process (`living-knowledge.md`). Grounded entirely in existing positioning, voice, customer-transcript, and proof-point files. Seeded the Open Gaps and Contradictions registers. SKILL.md updated to route review/audit tasks through the board.

---

## Health checks (run when adding documents, or quarterly)

- [ ] Does any new metric have a named source? (If not → don't use it; log as a gap.)
- [ ] Has any customer phrase reached 3+ sources and earned promotion to controlled vocabulary?
- [ ] Has any claim gone stale (numbers, churn, product status)? → refresh or flag.
- [ ] Did any piece slip past the board? → add the missing check to the right reviewer.
- [ ] Is any Open Gap now closed by a new document? → resolve and log.
- [ ] Are the live Drive sources (`voice-of-customer.md` folders, blog) more than a quarter unsynced? → re-scan.
