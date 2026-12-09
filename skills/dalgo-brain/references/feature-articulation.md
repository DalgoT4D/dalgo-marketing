# Feature Articulation — How Dalgo Explains What the Product Does

How to talk about any Dalgo feature, in any format: demo, deck slide, website section, LinkedIn carousel, sales call, docs page, release note.

**Primary source:** the Dalgo product webinar demo ([Dalgo team member], Senior Product Manager, Aug 2026) — the working reference for how features get explained. **Secondary source:** [docs.dalgo.org](https://docs.dalgo.org/intro) — canonical feature names and scope.

**The governing rule:** a feature is never introduced as a capability. It is introduced as **an observed field behaviour that wasn't working, the plain mechanism that changes it, and the decision it now makes possible.** Capability lists are what competitors write.

---

## The six-move sequence

Every feature explanation in the demo followed this order. Use it whole for a demo or long-form; compress to moves 2–4 for a slide or a caption.

**1. Anchor to one organisation and one goal — then never leave it.**
The demo invented a single NGO (Dalgo Brain Education Foundation: reduce inequity in education; improve scores, close the gender score gap, reach 10 million students by June 2026) and carried the *same* organisation, the *same* three datasets, and the *same* goal through every single feature. One example, held to the end, beats four illustrative ones.

**2. Show the destination first, then walk backwards.**
The demo opened on the finished dashboard — *"this is probably what you want as an outcome"* — and only then asked **"But how do you get here?"** before going back to sources, warehouse, transformation, pipeline. Lead with the thing the reader wants; the plumbing earns attention once they've seen what it's for.

**3. Name the field behaviour that isn't working.**
Not the missing feature — the *behaviour*. This is the move that makes Dalgo's feature copy specific:
- *Reports:* "the dashboard is closed, and then the M&E lead goes and writes a long email to the field team saying this is what needs to be done. And then two weeks later, not a lot of that is done."
- *Alerts:* "it's very pull-centric. It relies on your motivation and your investment in data to come in and look at this regularly."
- *Access control:* "right now everyone can see everything."
Always a scene, always something a real team would recognise.

**4. Name the mechanism plainly, exactly once.**
"Bring all of this data into one central location. We're going to call that a warehouse." "Reports are snapshots of dashboards." "Alerts are push. They're criteria-based." One clean sentence, no elaboration, no stacking of adjectives. Then move on.

**5. Land the payoff as a decision, an hour returned, or an action taken.**
Not "improved visibility." *"Maybe people don't need to come in and look at a dashboard every day. Maybe they only need to come in to know what they need to do next."* The end of a feature explanation is always somebody doing something differently.

**6. State the honest limit in the same breath.**
"This is our version one." "Right now the platform doesn't do that." "That'll totally depend on the dataset itself." Never let a feature explanation close without its boundary. Conceding scope is what makes the rest of the claim believable — and it is the single most consistent trust move in the source demo.

---

## The pull/push frame

The demo's most useful structural idea, and the way to organise any full-platform explanation:

> "Most of these things demand that you still come in and look at the dashboards. It's very pull-centric."

- **Pull** — Charts, Dashboards, KPIs, Reports. The user comes to the data. Depends on their motivation and their habit.
- **Push** — Alerts. The data goes to the user. Criteria-based, scheduled, routed to email or Slack.

The payoff line to reach for: *"A lot of people face dashboard adoption issues. If your field team is not adopting the dashboard, maybe they don't need a dashboard. Maybe you just push alerts to them and let them know where things stand and what they need to do."*

Use this frame whenever the ask is "why would our field team actually use this?" — it reframes adoption from a training problem into a delivery-mode choice.

---

## Canonical feature articulation

Product names follow docs.dalgo.org. The platform surfaces **Impact** (home), **KPIs**, **Charts**, **Dashboards**, **Reports**, **Data** (ingest, transform, orchestrate), **Alerts**, **Settings**.

For each feature: the field problem → the plain mechanism → the payoff. Pick the register from `voice-and-tone.md`; do not change the substance.

### Data Integration (Ingest)
- **Field problem:** programs generate data in a dozen places — surveys, chatbots, spreadsheets, case management tools. "In most cases there's not just one single collection tool that solves all of your problems."
- **Mechanism:** connect your sources; the data lands in a warehouse your organisation owns. Native connectors for Kobo, ODK, SurveyCTO, CommCare, Avni, Glific; 600+ sources via Airbyte; custom apps get a connector built, and once built it's available to everyone.
- **Payoff:** one place where the data actually is, and it stays yours.
- **Note:** the "connector built once, available to all" point is a strong nonprofit-sector move — say it. It signals a shared commons, not a bespoke build.

### Transformation (Clean)
- **Field problem:** raw data can't be used. "We all know that it's raw data. It cannot be readily usable."
- **Mechanism:** a UI-based transformation workflow — pick datasets, join on the keys you choose, drop columns you don't need, compute what you do. Anything SQL can do, Dalgo can do; complex models are built with the consulting team.
- **Payoff:** clean, joined tables that charts and KPIs can be built on without redoing the work each month.
- **Reach for the ceiling example, not the floor:** matching and reconciling records across different collection tools, and qualitative theme extraction — both delivered for real partners. "Aggregation and summarisation" undersells it.

### Orchestration (Pipelines)
- **Field problem:** the cleaning is redone from scratch every reporting cycle.
- **Mechanism:** configure it once and set a schedule. Data pulls in, transformations run, clean datasets land back in the warehouse — every day, unattended.
- **Payoff:** this is the "one-time setup versus a repeated process" claim. It is where the week-to-an-hour numbers actually come from — attribute time savings here, not to dashboards.

### Charts & Dashboards
- **Field problem:** six spreadsheets and a deck rebuilt by hand before every review.
- **Mechanism:** build charts, KPIs and dashboards point-and-click, no SQL. Filter by geography or time. Drill down from a state to a district to a single site. Share publicly with a link, or keep it to your team.
- **Payoff:** the review meeting starts with the numbers already on screen.
- **The nonprofit-specific differentiator — always include one:** log frame-aligned KPIs (input/output/outcome), district and ward-level maps, and individualised views so a village-level functionary sees their own progress. Generic BI does not carry these. This is the honest reason to choose Dalgo over a visualisation tool, and it should appear in every dashboard explanation.

### KPIs
- **Field problem:** leadership wants the handful of numbers that matter, not a dashboard tour.
- **Mechanism:** KPIs pulled from your cleaned tables, tagged by indicator type and by program. Filter to outcome indicators, or to one program, or to "what needs my attention" and "what's critically off track." Add notes against a trend so the *why* travels with the number.
- **Payoff:** a bird's-eye view aligned to the log frame the organisation already runs on.
- **Honest limit, always attached:** KPIs are set up manually against your data, and version one tags indicators by type rather than linking input → output → outcome. Framework mapping (BRSR, CSR, funder-specific frameworks) is not in the product. Say so.

### Reports
- **Field problem:** the review happens, the dashboard closes, someone writes a long email, and two weeks later little has moved. The discussion of the dashboard lives everywhere except the dashboard.
- **Mechanism:** a report is a snapshot of a dashboard, frozen to a period. Add an executive summary. Comment and tag colleagues inside it — they get notified by email and in-platform, and reply there. Download as PDF, share a link, or email it.
- **Payoff:** institutional knowledge accumulates in the same place as the numbers, so the next review starts from the last one instead of from scratch.
- **The line the source lands on:** *"Don't let the dashboard die a silent death."* Field-observed, memorable, reusable.

### Alerts
- **Field problem:** everything else waits for someone to log in.
- **Mechanism:** criteria-based, scheduled push. Set a condition on a KPI, choose the frequency, write the message, route it to email or Slack. Variables carry live values into the text. Link a dashboard so the alert names where to look next. The platform tells you at setup whether the alert would currently fire.
- **Payoff:** the person who needs to act hears about it without opening anything — including the field team that never adopted the dashboard.
- **Write the alert body the way the source does:** state the fact, then the next action. *"Congratulations, we've achieved our target… set up a meeting with the program leads and start a campaign."* An alert that only reports a number is half a feature.

### Trust & Access
- **Field problem:** everyone can see everything, and leadership has no answer for the governance question.
- **Mechanism:** roles and permissions decide who sees which dashboard. Data sits in your own warehouse. Open source under AGPL-3.0 on GitHub (DalgoT4D) — no vendor lock-in.
- **Payoff:** the thing leadership can put in front of a board or a funder.
- **Careful wording on DPDP:** the conservative phrasing is **"DPDP-aligned"** or **"built to meet India's DPDP Act."** Policies, contracts and an SOP were reviewed against DPDP with Pacta and updated. Avoid the flat assertion "we are DPDP compliant" in written, funder-facing copy until the open gap in `living-knowledge.md` is closed.

### AI and what's next
- **Rule:** always separate **live / in beta / planned**, and say which is which. The demo does this cleanly.
- Live now: fine-grained access control and sharing; theming and branding.
- In beta with selected partners: an AI chatbot over a dashboard — ask a question, get the answer without reading the whole dashboard.
- Being experimented with: describing your data and KPIs in natural language and having pipelines, dashboards, alerts and reports set up for you.
- Planned: trial accounts, better onboarding, richer notifications, qualitative data, and linking indicators along the theory of change.
- **Never let a roadmap item read as available.** A named future feature is a direction, and the current state must be visible in the same sentence.

---

## Differentiating without overclaiming

The demo's answer to "how is this different from Looker Studio / Superset / Power BI" is worth copying exactly, because it wins by scope rather than by superiority:

1. **Name what they are, accurately and without disparagement.** "Superset and Looker Studio are business intelligence and visualisation tools."
2. **Name where Dalgo sits.** "Dalgo goes end to end" — integration, cleaning, transformation, orchestration, then visualisation, then reports and alerts. Visualisation is one stage of a longer chain.
3. **Name the audience.** Built for nonprofits: log frames, funder reporting, district-level views, unlimited users, no per-user pricing.
4. **Name what comes with it.** "Dalgo comes with the guidance of the team. The other two are enterprise tools you'd use independently."
5. **Concede the ceiling out loud.** "We by no means mean to compete with Superset or Looker Studio in terms of being such a high enterprise-level tool with teams of hundreds of people."

Dalgo also offers Superset to organisations that want it as an alternative visualisation layer. Say that — it removes the suspicion that the comparison is self-serving.

## Explaining price as a feature question

When "it's open source, why does it cost money" comes up, the source answer holds: all the code is on GitHub and you can host it yourself. What the subscription buys is someone running the infrastructure, support, and a consulting team. Then the sentence that does the work:

> "Most nonprofits don't have the tech capacity to set up and maintain infrastructure, and neither should they. Nonprofits focus on their programs, and their teams are built to support their programs. That's why we exist."

**"And neither should they"** is the move — it releases the reader from a failing they were about to feel. Reach for it whenever a capability gap is being discussed.

## Answering "can Dalgo do X?"

The pattern to copy: **gate the answer on their data, then say what's possible.** "That'll totally depend on the dataset itself… provided you do have the data at that level, the calculations and metrics can be built." Honest, and it moves the conversation to the real constraint instead of promising into a vacuum.

When the answer is no, the source says so plainly and then asks a question back: *"No, there isn't a way to do that right now within the platform. We'd be eager to understand more about how you do this."* Never soften a no into a maybe.

---

## Anti-patterns for feature copy

- **The capability list.** Three features stacked in one sentence with no field problem in front of them. If a slide has to list, each line still gets its own concrete noun.
- **Feature named as its own benefit.** "Powerful alerting engine." The benefit is the field team acting without opening a dashboard.
- **Roadmap in the present tense.** Any beta or planned item written as though it ships today.
- **Adjectives standing in for mechanism.** "Advanced transformations" tells the reader nothing; "reconciling records across two collection tools" tells them everything.
- **Generic-BI framing.** If the paragraph would read identically for a commercial analytics tool, the nonprofit-specific move is missing — put back the log frame, the district map, or the funder report.
- **Dropping the example.** Switching organisations mid-explanation loses the thread that makes a demo or a page cohere.
- **Overclaiming governance.** See the DPDP note above.

## The check

Read the feature paragraph back and ask: **could a nonprofit M&E lead point at a specific afternoon of their own work in it?** If not, the field behaviour in move 3 is missing or too abstract. And the standing test still applies — *could this have been written about any SaaS data platform?*

---

*Spelling: product docs and product-facing copy use -isation (visualisation, organisation). Keep feature copy consistent with the docs.*
