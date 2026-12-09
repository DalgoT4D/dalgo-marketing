# Dalgo Marketing

Dalgo is Project Tech4Dev's data initiative for nonprofits: expert data consulting paired with an all-in-one data management and insights platform, so that organisations can organise their data and use it to make better decisions. This repository is how Dalgo's marketing runs with Claude. It does three things. It **automates** the marketing work that used to be done by hand: event registrations into trackers, analytics readouts, review comments folded back into rules. It **produces content** in one consistent voice with verified numbers: copy, case studies, data education assets, website checks. And it **consolidates knowledge** about Dalgo's customers and positioning, so that nobody has to rebuild context from scattered Drive folders.

It holds five Claude skills, the brand rules on one page, the vetted customer knowledge, and a runbook for each scheduled automation. Install it, connect Google Drive, and any Dalgo marketing task starts from the same positioning, the same proof points and the same voice.

## What is in it

| Skill | What it does | Job |
|---|---|---|
| dalgo-brain | The reference layer: positioning, voice, proof, customer quotes and the review process. Every other skill reads it | Content, knowledge |
| customer-knowledge | Turns a recording, transcript or impact assessment into a vetted knowledge sheet with flags for a human to clear | Knowledge |
| dalgo-case-study-studio | Takes a partner from raw sources to a live case study on dalgo.org, with four sign-off gates | Content |
| data-lifecycle-intelligence | The six-stage data lifecycle knowledge base and the production line for data education assets | Content, knowledge |
| dalgo-website-audit | Checks dalgo.org against the ground truth before a deploy | Content |

- **CLAUDE.md.** The brand rules on one page. Copy it into any folder where you write about Dalgo.
- **knowledge/.** The vetted customer sheets, one per partner. A number that is not in a vetted sheet does not go into copy.
- **automations/.** One runbook per scheduled task: what it reads, what it writes, which connectors it needs, how to recreate it in your own claude.ai account.
- **docs/.** The open decisions, the media index for Drive, the handover notes, the connectors page, the audits.

## How the parts fit

Raw customer material enters through customer-knowledge and becomes a vetted sheet. Dalgo Brain's quote index and proof points are built from those sheets. Every producing skill reads Dalgo Brain. The automations keep the inputs fresh. A new customer number reaches a LinkedIn post only after it has passed through a vetted sheet and the Brain. That rule is what keeps the copy honest.

## Data lifecycle intelligence: the production line

This skill is the largest folder in the repository and the only one that builds files. It holds everything Dalgo has said about the six-stage nonprofit data lifecycle, and the track that turns it into data education assets: library guides, e-books, playbooks, hub covers and social cards. The folder is numbered in the order work moves through it.

```
skills/data-lifecycle-intelligence/
  SKILL.md               what to load for which task
  WORKFLOW.md            the production track, steps 0 to 7, and the asset tracker
  build_all.py           one command: rebuild every designed asset into 5-publish/
  handoff.py             the gate to the website: checks, then writes website-handoff/
  0-knowledge/           what is true and who said it
    educator-voice.md        the house grammar (read first)
    lifecycle-practices.md   how each of the six stages works, with thresholds
    stage-source-map.md      which source covers what
    ai-across-the-lifecycle.md
    sources/                 primary-source/ (three sessions), data-decoded/ (editions 1 to 7),
                             session-deck/, ilss-masterclass/, avpn-masterclass-series-nov2026/,
                             quality-bar/, reference/, provenance/
  1-strategy/            jobs to be done, the Nov 26 to Jan 27 work plan, next PDF sets,
                         competitor research, the campaign tracker (Apps Script)
  2-content/             the words for every asset
    library/                 content.py: the five library guides, one block per page
    ebooks/  playbooks/      long-form manuscripts (lifecycle 101, collection planning,
                             data quality checklist, maturity self-assessment, visualisation playbook)
    brochures/  samples/  templates/
  3-design/              the design system and the builds
    design-system/           Dalgo Data Education Design System.html (code builds),
                             lead-magnet-v3/ (tokens, master page, QA script, prompt kit for long-form),
                             illustration-kit/ (the isometric scenes), README.md (which route to use)
    brochure-build/          library.py and brochure.css: the library PDFs
    hub-covers/              build.py: covers (760 x 1076) and social cards (1200 x 630)
    handoffs/                Claude Design handoffs and the Figma brief
  4-review/              the Dalgo Brain review log, copy checks, register audit
  5-publish/             finished files only, all generated
    resources.json           the registry: which guides go to the website, slug, page copy
    pdfs/  hub-covers/  social-cards/
    website-handoff/         the same files at the website's paths, plus manifest.json
    website-brief/           the Nov 2026 Education Hub brief (history)
```

**The track.** Work moves through eight steps and an asset leaves a step only when its check passes. The whole sequence is in WORKFLOW.md.

| Step | What happens | Command or check |
|---|---|---|
| 0 Knowledge | Find what is true and who said it | The claim has a source in 0-knowledge/ |
| 1 Strategy | Decide the asset, the reader and the job | One line in 1-strategy/: reader, job, one idea, next step |
| 2 Content | Write the copy, sized to the design system's components, from sourced facts only | Edit content.py or a manuscript in 2-content/ebooks/ |
| 3 Design | Lay it out with the design system | python3 build_all.py, or the V3 prompt kit in Claude for long-form |
| 4 Review | Brand, fact and voice review | Dalgo Brain in Review mode; a row in the 4-review log |
| 5 Publish | Finished files land in one place | python3 build_all.py; the guide has an entry in resources.json |
| 6 Handoff | The gate to the website | python3 handoff.py prints All checks passed and writes website-handoff/ |
| 7 Website | The website repo takes the handoff, builds, previews, deploys on approval | python3 handoff.py --site PATH, then --live |

**The design system.** One visual language, two ways of building with it. Short library guides of four to six pages, and every cover and card, are code builds: content.py feeds library.py, build_all.py renders the HTML and prints the PDFs through Chrome. Long-form e-books and playbooks of ten pages and up are made in Claude with the Lead Magnet Design System V3 attached (its master page, tokens and prompt kit), then checked with its QA script. Both routes share the dalgo.org colours and type (navy, ink, teal, mint; Inter Tight for titles, Inter for text; A4), no colour per stage, mint panels holding white cards, and the isometric illustration kit as the one place amber, coral and blue are allowed. The token values live in two files that must agree, lead-magnet-v3/tokens/colors.css and brochure-build/assets/brochure.css; change one, change the other, rebuild everything.

**Where the assets go.** The same asset has three homes. The repository is the source: copy and build files live here and are edited nowhere else. The website holds the published copy. Drive holds a copy for people to open.

| Home | Where | Notes |
|---|---|---|
| Repository | 5-publish/pdfs/, hub-covers/, social-cards/, written by build_all.py; website-handoff/ written by handoff.py | All generated; nothing in 5-publish is edited by hand. resources.json is the one hand-maintained file |
| Website | dalgo-portal-code: files/resources/<slug>.pdf, assets/resources/<slug>-cover.webp and <slug>-card.webp, one page per guide at resources/<slug>.html (generated by scripts/gen-resources.mjs) | Live at dalgo.org/resources/<slug>. Five guides today: the Data Lifecycle Primer, Choosing the Right Data Tool, and the Planning, Collecting and Storing introductions |
| Drive | Dalgo Marketing / Data Education, next to the Data Education Plan doc; the session decks, recordings and reference PDFs (kept out of git) sit in the same folder | The five PDFs went up on 23 Nov 2026 and were rebuilt on 24 Nov, so Drive is one build behind. Drive does not update itself; re-upload after each build |

**To settle in week one.** The session decks and recordings are spread across three Drive folders today (Data Education, an older Data Education folder from February 2026, and Claude Context / Data Education + Other Webinars). Pick one, and point the skill's source map at it.

## Before you install: the access you need

The skills are instructions, not data. The positioning, the customer transcripts, the case study master doc, the session decks and the event tracker live in Google Drive, and the skills read them through the Google Drive, Docs and Sheets connectors at run time. A fresh clone with no Drive access can recite the banned words from `CLAUDE.md` and nothing more.

Get these before the first real run, in this order:

1. **A Tech4Dev Google account**, and the Google Drive, Docs and Sheets connectors turned on in Claude (Claude Code or claude.ai) with that account.
2. **Membership of the Tech4Dev shared drive.** It covers every Drive link in the table below; nothing depends on any one person's account.
3. **The connectors each skill needs:** Fathom and `yt-dlp` for customer knowledge; the Claude Design template hub for the studio; Luma admin and GA4 viewer access for the automations.

Open each link below and confirm it opens before you install. If one does not, ask a manager of the Tech4Dev shared drive to add you; do not work around it.

| What | Link | Used by | Access |
|---|---|---|---|
| Dalgo Marketing (the root folder) | https://drive.google.com/drive/folders/1UOcUKOODgw8Ttj7tJBJqV6u9DJIQVtPb | everything | shared drive |
| Claude Context (the live brain; the skills call it the Dalgo Brain folder) | https://drive.google.com/drive/folders/1aUeOTmhVYdRW7Csfw0AUUc2EYObV4zNM | dalgo-brain | shared drive |
| Positioning Context | https://drive.google.com/drive/folders/1Aw9HfhTAgkreTkO-n1ARih1Dl5UGEZG_ | dalgo-brain | shared drive |
| Customer Context | https://drive.google.com/drive/folders/1MYdJ_oLFwaplFexGEvUzissbHJUcHz6J | dalgo-brain, customer-knowledge, studio | shared drive |
| Impact Assessment (per-partner impact sheets) | https://drive.google.com/drive/folders/1ejwrxm3gKVrVBjnvXHPrHTOkNhZgiBTJ | customer-knowledge | shared drive |
| Internal sources sheet (raw transcripts, name substitutions; Tech4Dev only) | https://docs.google.com/spreadsheets/d/15JI94aDUjfRApNa2UFYlvnzF3KpnjzYN96ahmKcDHFo | dalgo-brain, customer-knowledge | shared drive |
| Case Study Studio | https://drive.google.com/drive/folders/1Baosu8FdJL9E35e-ZSZymXSOQoa07Fdo | studio | shared drive |
| Case Study Studio › Partners (one folder per partner) | https://drive.google.com/drive/folders/18znsVwkPNaADxe1TXakRQrHpmIjTWMqN | studio | shared drive |
| Case Study Studio › Drafts & Reviews | https://drive.google.com/drive/folders/1wlqaJXEG40x0EvTwBtbp7mLD6XR3IKw0 | studio, comment sweep | shared drive |
| Dalgo Case Studies - Master Doc - Nov 2026 | https://docs.google.com/document/d/1mGGmZDGq_1Ha68jwU0ah-mJGi9swyidDOQ5TMT8NLD0 | studio, comment sweep | shared drive |
| Claude Design: Dalgo case study template hub | https://claude.ai/artifact/CPZvutKA7w8sTMNVXAxMwg | studio | claude.ai artifact; the one link still tied to a single account (decision 9 in docs/DECISIONS.md) |
| Data Education (session decks, recordings, the five published PDFs) | https://drive.google.com/drive/folders/1_oi_MDVdJ2UGj8tL6DTX9-T2r0_Dk3rm | data-lifecycle-intelligence | shared drive |
| Marketing Skills (the published copy of every skill) | https://drive.google.com/drive/folders/1w1Ut2hAJR5lpqQJphhdKr0g1P26iZD9T | the maintainer | shared drive |

Every skill names these by a label (for example MATERIAL_ROOT, MASTER_DOC, STUDIO_DRIVE) and maps the label to the real link in one config file inside the skill. If a folder moves, change the config file and this table, and nothing else.

Two things are deliberately not linked here because they hold personal data: the Offline Event Tracker sheet (event registrants) and the GA4 property. The runbooks in `automations/` name them by label only; the person who recreates an automation gets the real link from the shared drive's manager.

## Drive, in one picture

Everything is under one folder on the Tech4Dev shared drive, Dalgo Marketing. The repo reads six places inside it: Claude Context (the live brain: positioning and customer context), Case Study Studio (partners, the master doc, the guide), Data Education (session decks and recordings), Impact Assessment, Marketing Skills (the published copy of every skill), and the Internal sources sheet, which holds raw transcripts and is for Tech4Dev staff only. Everything else in the folder is media and working files that no skill reads.

## Install and first run

Clone the repository, run ./install.sh, open Claude Code and ask "What are Dalgo's banned words?". It should list them from Dalgo Brain. For claude.ai, run ./install.sh --zip and upload each skill. Then one real task per skill, in order: a LinkedIn post about SHOFCO; a knowledge sheet from the template partner; the studio on that partner to gate one; python3 build_all.py preview in the data lifecycle folder; "audit the Dalgo website for production readiness".

## Keeping it current

Edit the skills here and reinstall. After a customer-knowledge run, save the sheet in knowledge/customers/ and add vetted quotes to the quote index. After a data lifecycle session, add its transcript and deck to 0-knowledge. After any skill edit, republish to the claude.ai org and the Drive Marketing Skills folder, so every copy stays one.

## Not in this repo

canva-brand-compliance and concept-note (internal, on Drive only); photos, logos, decks, recordings and reference PDFs (on Drive, indexed in docs/MEDIA.md); the website source (dalgo-portal-code).
