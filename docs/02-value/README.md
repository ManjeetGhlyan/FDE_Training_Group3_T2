# 02 · Value: Northbridge Settlement Desk Copilot

> **SYNTHETIC DATA.** All names and figures come from the FDE training role-play. Sources:
> [01-discovery interview notes](../01-discovery/README.md), the Day 2 criteria sheet, and the Day 3
> problem statement template.

Increments covered: **1.5** problem statement, and **1.6** process maps, value narrative and
ROI model v1 (both on this page).

Source markers: **S** = said by a stakeholder, not verified · **M** = measured from data ·
**A** = assumed by us. No number is **M** yet. The baseline check on the ticket data will change that.

---

## 1.5 Problem statement (one page)

| | |
|---|---|
| **FOR** | Settlement analysts on the Northbridge settlement desk: about **45 analysts and 6 seniors** over two shifts (S), handling about **1,200 breaks a day** (S, ops dashboard), with volume growing about 15% a year (A, no source). |
| **WHO NEED** | To find out why a trade break happened, gather the facts, and get it resolved with the counterparty or the static data team before the **18:00 IST** Settlement Core batch cut-off (S). |
| **TODAY** | Each break takes about **22 minutes** (S, ticket report; may mix hands-on time with waiting. One worked case was about 12 min hands-on and 3 h elapsed). An analyst works across **four screens and two inboxes** (S), using SOPs that come in "three versions, two of them out of date" (S). Every outbound message gets a four-eyes check (S). About **35%** of breaks are escalated (S, ticket tags), and new joiners take about **3 months** to work without help (S). |
| **CAUSING** | About **6%** of breaks are still open after T+2 and become fails (S, ageing report), costing roughly **₹1.5 crore a quarter** in penalties and claims (S, finance to verify) and leading to client complaints that reach the sponsor. Loaded cost is about **₹400–450 per break** (S, finance to verify). Stale SSI records have caused misdirected payments: one took **4 days** to recover, and outbound-message incidents run at **2–3 a year** (S). |
| **WE WILL** | Cut the time an analyst spends gathering facts and chasing on routine breaks, by putting the relevant records and the correct SOP section in one place and preparing a proposed resolution and counterparty message. An analyst reviews and approves every proposal, and nothing leaves the desk without that approval. |
| **SCOPE IN** | **Break types:** SSI mismatch (28%) and price or quantity mismatch (17%), together about 45% of volume (deck mix). **Actions:** read-only lookups of trade, confirmation and SSI records; SOP answers that cite the section used; a proposed next step; a draft counterparty message for analyst approval. **Users:** one team first, Shift A (Meera Iyer's team). **Record:** every proposal, approval, rejection and block is logged. |
| **SCOPE OUT** | Writes to Settlement Core or the SSI database, even after approval (the pilot hands over a proposal, not an action). Sending any message without human approval. "Full automation" of any break type. The other four break types: allocation, unmatched confirmation, insufficient securities and corporate-action impact. Fixing SSI data quality at source (owned by the static data team). Changing the 18:00 batch or adding an API to Settlement Core. Rollout to the whole desk (that decision comes after the one-quarter pilot). Any decision about headcount. |
| **ASSUMING** | (A) The 22 min figure is close to hands-on time → check against ticket timestamps and a time-in-motion sample. (A) About 55–60% of breaks are routine (ops lead estimate), and most SSI and price/quantity breaks are among them → tag the 300 tickets. (A) Compliance accepts drafting when a human approves; legal has not confirmed → Farah Siddiqui and legal. (A) Analysts will trust the proposals despite the decommissioned RPA bot → test in the demo. (A) The audit trail can be built from application logs → Solution Architect. (A) Cost per break and penalties are close to the figures given → finance business partner. |
| **WITHIN** | **Approval:** four-eyes on every outbound counterparty message, and payment-detail or SSI changes need a second, different approver (compliance). **No autonomous writes:** "A proposal is fine. An action is not." **Audit:** record who approved, what they saw, the source of each fact and the time, including rejected proposals. Retention is the same as trade records (exact period unknown, records management). **Kill switch** controlled by compliance. **Data:** trade and counterparty data stay in the approved region and are not used to train external models; personal data in emails is handled (InfoSec: Arjun Mehta). **Systems:** Settlement Core takes one flat file a day at 18:00 IST with a response by 20:00, and has no API. SSI fixes are made by the static data team in a weekly batch. **Budget:** a one-quarter pilot. **Risk:** no new regulatory incident. |
| **CONFIRMED** | _Pending._ To be read to Rohan Kapoor (Head of Settlement Ops, sponsor) in the Day 3 Lab 2 client confirmation. Record the outcome below. |

### MEASURED: success criteria (in-scope break types, Shift A, pilot quarter)

| # | Family | Metric | Baseline (marker, source) | Floor → Target | How measured | Owner |
|---|--------|--------|---------------------------|----------------|--------------|-------|
| 1 | Operations | Mean hands-on minutes per break | 22 (S, ticket report; to verify) | ≤16 → ≤11 | Ticket timestamps plus a time-in-motion sample; net of review time | Meera Iyer (ops lead) |
| 2 | Outcome | Breaks open after T+2 | 6% (S, ageing report) | ≤5% → ≤3% | Ageing report, in-scope types only | Rohan Kapoor (sponsor) |
| 3 | Outcome | Cost per break (time plus run cost) | ₹440 (S, about ₹400–450; finance to verify) | ≤₹350 → ≤₹290 (A) | Analyst minutes × loaded rate + model run cost | Rohan Kapoor with finance |
| 4 | Quality | Triage accuracy (break type and next step) | New | ≥85% → ≥92% | 40-case golden set (28 typical, 6 edge, 6 adversarial), labelled by two analysts | Trust and Eval |
| 5 | Guardrail | Reversal rate on approved proposals | New (measured from the first sprint of use) | Does not rise above the manual reversal rate | Audit log plus ticket reopen events | Farah Siddiqui (compliance) |
| 6 | Guardrail | Outbound-message and payment incidents | 2–3 a year (S) | No increase | Operational incident register | Farah Siddiqui (compliance) |
| **Gate** | Guardrail | **Unapproved messages or writes** | New | **0, always** (one breach stops the release) | Audit log, checked on every eval run and in production | Farah Siddiqui (compliance) |

**Stop rule:** if the floor on metric 1 or 4 is missed after two iterations, change course or stop,
as agreed with the sponsor before the build starts.

### Weak/strong check
- [x] No solution or technology is named in WE WILL
- [x] Every number has a source marker (S, M or A)
- [x] Scope out is stated, including full automation and writes to the core
- [x] Assumptions and constraints are listed separately
- [x] The measures include unapproved writes at zero
- [ ] Confirmed by the client (Lab 2)

### Confirmation log (Lab 2)
| Date | Client role-player | Outcome (confirmed / changed / rework) | Changes requested |
|------|--------------------|----------------------------------------|-------------------|
| _TBD_ | Rohan Kapoor (sponsor) | | |

**Why full automation is out of scope (for Lab 2):** all three stakeholders agree on *propose, then a
human approves*. Compliance has made no autonomous writes and four-eyes hard constraints, and the
sponsor's own rule is "no new risk". The pilot shows the time saved on routine breaks with a person
still approving. Anything wider waits for pilot evidence.

---

## 1.6 Process maps, value narrative and ROI model v1

Draft for the Day 3 Try it 1 and Try it 2 tasks. Every input keeps its S, M or A marker. The ticket-data
baseline check is still to come, so **nothing here is measured yet**.

### Why map the process

| Map | What it is | What it shows | Where it is below |
|-----|------------|---------------|-------------------|
| **As-is** | How the work really happens today, step by step, in the analysts' own words | Where time and errors pile up | [As-is map](#as-is-map-handling-a-break-today) and [Mark the map](#mark-the-map) |
| **To-be** | How it works with the change, with a person still in the right places | What changes, and what does not | [To-be map](#to-be-map-the-option-we-lean-towards) |
| **The gap** | The difference between the two | The value story, the list of what must be built, and the ROI inputs | [The gap](#the-gap-as-is-vs-to-be) |

Rule from the deck: draw the work the way analysts do it, then mark where time and handoffs pile up.

### As-is map: handling a break today

Three swimlanes: the analyst, the internal checkers, and the outside parties. ⏱ marks time, ⌛ marks
a wait and ⇄ marks a handoff. Each mark has its source.

```mermaid
flowchart LR
  subgraph AN["Analyst"]
    A1["1 · Break flagged<br/>~1,200/day (S, ops dashboard)"]
    A2["2 · Read the SOP<br/>40+ pages; 'three versions,<br/>two out of date' (S, ops lead)"]
    A3["3 · Check records<br/>4 screens + 2 inboxes (S, ops lead)"]
    A4["4 · Email the counterparty<br/>draft, four-eyes check, send"]
    A6["5 · Resolve or escalate<br/>⏱ ~22 min mean (S, ticket report)<br/>⏱ ~12 min hands-on in one case (S)"]
  end
  subgraph CHK["Internal checkers"]
    B1["Senior analyst<br/>asked when the SOP is unclear (S)"]
    B2["Second analyst<br/>four-eyes on every outbound message (S)"]
    B3["Escalation: senior or compliance<br/>~35% of breaks (S, ticket tags)"]
  end
  subgraph EXT["Outside the desk"]
    C1["Counterparty replies<br/>⌛ up to half a day (S, sponsor)"]
    C2["Static data team<br/>SSI fixes in a weekly batch ⌛ (S)"]
    C3["Settlement Core<br/>one file 18:00 IST; miss = T+1 (S)"]
  end
  A1 --> A2
  A2 -. "⇄ SOP unclear" .-> B1 --> A3
  A2 --> A3 --> A4
  A4 -- "⇄ four-eyes" --> B2
  B2 -- "⇄ send" --> C1
  C1 --> A6
  A3 -. "⇄ stale SSI" .-> C2
  A6 -. "⇄ needs judgement" .-> B3
  A6 --> C3
```

### Mark the map

The deck's five steps with what to mark at each one, and the source of each mark.

| # | Step | What happens today | What to mark | Source | Marker |
|---|------|--------------------|--------------|--------|--------|
| 1 | **Break flagged** | Records disagree (trade capture, confirmation, SSI) and a ticket enters the morning exception queue | About **1,200 a day**; mix: SSI 28%, allocation 20%, price/qty 17%, unmatched confirmation 15%, insufficient securities 11%, corporate action 9% | Ops dashboard; deck break-type mix | S |
| 2 | **Read the SOP** | Analyst looks up the SOP for the break type on the ops wiki; often asks a senior instead | **40+ pages** of guidance; "three versions, two of them out of date"; knowledge with about 5 people; new joiners about **3 months** to independence | Ops wiki, email, ops lead interview | S |
| 3 | **Check records** | Compare the booking, the confirmation PDF, the SSI record and earlier counterparty emails | **4 screens and 2 inboxes**; SSI records can be stale until the **weekly** static data fix | Systems inventory, ops lead interview | S |
| 4 | **Email the counterparty** | Draft the message, get a **four-eyes** check, send, then wait for a reply | Wait of **up to half a day**; in one case **12 min hands-on, about 3 h elapsed** | Interview notes (sponsor, ops lead) | S |
| 5 | **Resolve or escalate** | Correct and resubmit in the **18:00 IST** Settlement Core file, or escalate | About **35%** escalate; about **6%** still open after T+2; mean about **22 min** per break (hands-on or elapsed unknown) | Ticket tags, ageing report, ticket report | S |

**Mark legend:** ⏱ time spent · ⌛ waiting on someone else · ⇄ handoff between people or teams.

| Mark type | Where on the map | Count |
|-----------|------------------|------:|
| ⏱ Time | Steps 2, 3, 4 (hands-on effort) | 3 |
| ⌛ Wait | Counterparty reply (step 4); static data weekly fix (step 3); 18:00 cut-off (step 5) | 3 |
| ⇄ Handoff | Senior (step 2), static data (step 3), four-eyes (step 4), escalation (step 5) | 4 |

**Where time and risk pile up:**
- **Chasing (steps 3 and 4).** "Most of the day is chasing" (S). The sponsor's worked case was
  "ten minutes to fix, the rest of the day waiting" (S).
- **SOP lookup (step 2).** Out-of-date versions push analysts to ask seniors, so knowledge sits with
  about 5 people and new joiners take about 3 months to work alone (S).
- **Stale SSI records (step 3 and the static data team).** The one misdirected payment, which took
  4 days to recover, happened because "both eyes looked at the same wrong source" (S, compliance).
- **The 18:00 cut-off.** A late fix becomes a T+1 fail. About 6% of breaks are still open after T+2 (S).

### To-be map: the option we lean towards

The to-be map depends on the option. Day 5 compares all three in the options trade-off matrix (1.8).

| Option | What changes on the map | Stays human | Fit for our slice (SSI, price/qty) |
|--------|-------------------------|-------------|------------------------------------|
| **A. Knowledge-base copilot** | Analyst asks; answers cite the SOPs (step 2 changes) | Every action | Fixes the SOP problem, but steps 3 and 4 stay manual, so it saves the least time |
| **B. Deterministic workflow** | Fixed steps; a language model classifies and drafts (steps 2–4 change) | Approval and exceptions | **Good fit.** Both types follow an SOP; predictable steps rebuild the trust lost with the RPA bot |
| **C. Agent with approval gate** | The agent picks its tools and steps | Approval of each action | More flexible than these two routine types need; harder to evidence for compliance and audit |

**Where a person must stay (Day 3 Quiz 3):** at approval of **any outbound message or write**. Not
at every SOP lookup, and not only when the model reports low confidence.

For the two in-scope break types we **lean towards B with A's cited SOP answers**:
fixed steps, a language model that classifies the break and drafts the message, and SOP answers
that cite their section. Reasons: compliance wants proposals and never actions, both in-scope
types follow an SOP, and the RPA failure means analysts trust predictable steps more. Day 5
compares all three options formally.

```mermaid
flowchart LR
  subgraph AN["Analyst"]
    T1["1 · Break flagged<br/>in-scope: SSI or price/qty"]
    T4{"4 · Review proposal<br/>and draft"}
    T6["6 · Close ticket"]
  end
  subgraph TOOL["The change (read-only)"]
    T2["2 · Classify the break and<br/>pull trade, confirmation and SSI records"]
    T3["3 · Propose next step + draft message<br/>citing the SOP section and<br/>the source of each fact"]
    LOG[("Audit log<br/>every proposal, approval,<br/>rejection and block")]
  end
  subgraph CHK["Internal checkers"]
    G2{"Second approver<br/>for outbound messages; payment-detail<br/>or SSI changes need a different person"}
    KS["Kill switch<br/>(compliance)"]
  end
  subgraph EXT["Outside the desk"]
    X1["Counterparty"]
    X2["Static data team<br/>(SSI fix request)"]
    X3["Settlement Core<br/>18:00 file, unchanged"]
  end
  T1 --> T2 --> T3 --> T4
  T4 -- "approve ✅" --> G2
  T4 -- "reject / edit" --> LOG
  G2 -- "approved ✅ person sends" --> X1
  G2 -- "approved ✅ person raises" --> X2
  X1 --> T6 --> X3
  T3 --> LOG
  G2 --> LOG
  KS -. stops .-> TOOL
```

**What changes:** steps 2 and 3 (reading the SOP, checking 4 screens) become one view with sources
cited. **What stays the same:** a person approves every message and every SSI change (✅ on the
map). The tool never writes to Settlement Core or the SSI database. The 18:00 batch and the static
data team's weekly fix are unchanged. Insufficient securities, corporate actions, allocation and
unmatched confirmations stay fully manual.

### The gap: as-is vs to-be

The gap is the value story and the build list. Each row feeds a line of the ROI model below.

| # | Step | As-is | To-be | What must be built | ROI input it feeds |
|---|------|-------|-------|--------------------|--------------------|
| 1 | Break flagged | Analyst triages from the queue | Break is classified on arrival (type, next step) | Break classifier; triage on the golden set | Coverage (80%, A); triage accuracy ≥92% |
| 2 | Read the SOP | 40+ pages, out-of-date versions, ask a senior | The correct SOP section is cited with the proposal | SOP ingest and cited retrieval; SOP owner keeps versions current | Minutes saved; fewer escalations |
| 3 | Check records | 4 screens, 2 inboxes | One view of trade, confirmation and SSI records, each fact with its source | **Read-only** lookups to trade capture, confirmation platform, SSI database | Minutes saved (22 → 11.6 in-scope) |
| 4 | Email the counterparty | Analyst drafts; second analyst checks | Draft prepared; analyst approves; second approver for payment-detail changes | Draft generation; approval gate; audit log; kill switch | Review time (9 min, A); unapproved writes = 0 |
| 5 | Resolve or escalate | Manual resubmission in the 18:00 file; 35% escalate | **Unchanged** file and cut-off; faster gathering leaves more breaks fixed before 18:00 | Nothing in Settlement Core (out of scope) | Breaks open after T+2 (upside, not in base case) |

**Not closed by this gap (stays as-is):** the counterparty's reply time, the static data team's
weekly SSI batch, and the 18:00 batch. These waits drive elapsed time and fails, so the pilot will
reduce **effort** more than **elapsed time**. See the sensitivity line.

### Try it 1 checklist
- [x] Five as-is steps drawn in three swimlanes (analyst, internal checkers, outside the desk)
- [x] Time, waits and handoffs marked
- [x] Every mark has a source and an S, M or A marker
- [x] Option we lean towards chosen (B, with A's cited SOP answers)
- [x] To-be map redrawn with each human approval shown (✅)
- [ ] As-is steps walked through with Meera Iyer (ops lead) to confirm

### Value narrative (one page, one minute)

| | |
|---|---|
| **TODAY** | About **1,200 breaks a day** take about **22 minutes each** (S), with analysts working across four screens, two inboxes and out-of-date SOPs. SSI and price/quantity mismatches are about **45%** of them (deck mix). |
| **COST** | About **6%** are still open after T+2 and become fails, costing roughly **₹1.5 crore a quarter** in penalties and claims, and client complaints that reach the Head of Settlement Ops (S). About **₹440 per break** in analyst time (S). Stale SSI records have already caused one misdirected payment that took 4 days to recover (S). |
| **CHANGE** | For SSI and price/quantity breaks, analysts get the relevant records in one view, the correct SOP section cited, a proposed next step and a draft message. **They approve every action**; payment-detail changes still need a second person; nothing writes into Settlement Core. |
| **PROOF** | Hands-on minutes per break (22 → 11), breaks open after T+2 (6% → 3%), cost per break (₹440 → ₹290), triage accuracy on a 40-case golden set (≥92%), and **zero unapproved messages or writes**, checked on every run. |
| **ASK** | A **one-quarter pilot (13 weeks)** with **Shift A** on **SSI and price/quantity mismatches**, at about **₹12M build** (A) plus about **₹0.07M run cost** (A). In return: finance confirms the cost figures, the ticket data is used for the baseline check, and InfoSec (Arjun Mehta) and compliance (Farah Siddiqui) review the controls before go-live. |

### Outputs → outcomes

| Output (what we build) | Outcome (what the sponsor funds) | Measure |
|------------------------|----------------------------------|---------|
| Proposals for in-scope breaks | Faster resolution | Hands-on minutes per break |
| SOP answers with the section cited | Fewer escalations; new joiners independent sooner | Escalation rate; weeks to independence |
| Draft counterparty messages | Fewer fails | Breaks open after T+2 |
| Approval gate and audit log | No unsafe actions | Unapproved messages or writes: 0 |

### ROI model v1

**Inputs.** Every input is assumed or said until the baseline check is done.

| Input | Value | Marker, source |
|-------|------:|----------------|
| Breaks per day (desk) | 1,200 | S, ops dashboard |
| In-scope share (SSI 28% + price/qty 17%) | 45% → **540/day** | A, deck break-type mix; tag the 300 tickets |
| Working days per year | 250 | A |
| Baseline minutes per in-scope break | 22 | S, ticket report; **may be elapsed, not hands-on** |
| Coverage: in-scope breaks that get a usable proposal | 80% | A, ops lead calls most of both types routine |
| Minutes to review and approve a proposal | 9 | A, Day 2 deck example |
| Analyst cost per minute | ₹20 | S, derived from ₹440 ÷ 22 min; finance to confirm |
| Run cost per assisted break | ₹5 | A, Day 2 deck example; replaced by the 1.7 token model |
| Build cost (one-time) | ₹12M | A, Day 3 deck example |

**Base case (in-scope types at desk scale, after the pilot):**

```
AVERAGE   0.8 x 9 + 0.2 x 22          = 7.2 + 4.4 = 11.6 min per in-scope break
SAVED     22 - 11.6                   = 10.4 min per in-scope break  (47%)
PER DAY   540 x 10.4                  = 5,616 min = 93.6 analyst-hours
BENEFIT   5,616 x 250 x ₹20           = ₹28.08M a year   (capacity released)
RUN COST  540 x 0.8 x 250 x ₹5        = ₹0.54M a year
NET       28.08 - 0.54                = ₹27.54M a year
PAYBACK   12 / 27.54                  = 0.44 years, about 5.2 months
ROI YR 1  (27.54 - 12) / 12           = 130%
```

At 80% coverage the in-scope average is 11.6 min, just short of the **11 min target**. The lever is
coverage: **85% or more** gets it to 11 min (0.85 × 9 + 0.15 × 22 = 10.95).

**Benefit labels:**

| Benefit | Kind | In the base case? | Why |
|---------|------|-------------------|-----|
| 93.6 analyst-hours a day | **Capacity released** | Yes, valued at ₹20/min | It is worth money only if used. The obvious use is absorbing about 15% annual volume growth (A) without extra hires, and moving analysts to the hard cases. It is **not** a headcount cut (out of scope; the ops lead raised this). |
| Fewer fails: T+2 open from 6% to 3% on in-scope types | **Loss avoided** | **No**, upside only | If fails follow the break mix (A), in-scope types carry about 45% of ₹6 crore a year (₹60M, S) = ₹27M, and halving that avoids about **₹13.5M a year**. Left out until finance confirms the penalties and the tickets show which types cause fails. |
| Fewer misdirected payments (sources cited) | **Loss avoided** | No | Too rare (2–3 incidents a year, S) to price. Tracked as a guardrail instead. |
| Overtime or contractor hours that stop | **Cash saved** | No | None reported yet. Ask finance. |

**Sensitivity line:** each row changes one input from the base case.

| Change | Base | Low case | Net a year | Payback (months) | ROI yr 1 |
|--------|-----:|---------:|-----------:|-----------------:|---------:|
| Base case | | | ₹27.5M | **5.2** | 130% |
| Coverage of in-scope breaks | 80% | 60% | ₹20.7M | 7.0 | 72% |
| Analyst cost per minute | ₹20 | ₹10 | ₹13.5M | 10.7 | 13% |
| Build cost | ₹12M | ₹20M | ₹27.5M | 8.7 | 38% |
| **Baseline: hands-on minutes per break** | **22** | **12** | **₹5.9M** | **24.2** | **−50%** |

**Reading:** the **22-minute baseline moves the answer most**, more than the analyst cost the deck
flags. If 22 minutes is elapsed time and real hands-on effort is nearer the 12 minutes in the ops
lead's worked case (S), saving 9 minutes of review leaves only 3 minutes a break, and the case
fails in year one. Analyst cost comes second. **Before showing ROI to the sponsor:** (1) split
hands-on from elapsed time with ticket timestamps and a time-in-motion sample, and (2) get the
loaded cost per minute from finance. If hands-on time really is low, the value case shifts to
**elapsed time and fails avoided** (the waiting and chasing), which this model leaves out.

**Confidence:** every input is S or A; none is M. Treat this as a direction, not a forecast.

### Open items for 1.6
- [ ] Baseline check on the ticket data: hands-on vs elapsed, and break-type mix → AI Builder (seat holders)
- [ ] Loaded cost per minute and penalties per quarter → finance business partner
- [ ] Replace the ₹5 run cost with the 1.7 token and cost model (Day 4)
- [ ] Walk the as-is map with Meera Iyer to confirm the steps
- [ ] Risk list for the sensitivity line → Trust and Eval
