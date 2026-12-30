# 02 · Value: Northbridge Settlement Desk Copilot

> **SYNTHETIC DATA.** All names and figures come from the FDE training role-play. Sources:
> [01-discovery interview notes](../01-discovery/README.md), the Day 2 criteria sheet, and the Day 3
> problem statement template.

Increments covered: **1.5** problem statement (this page). **1.6** value narrative, process maps
and ROI model v1 come next.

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

## 1.6 Value narrative, process maps and ROI (next)

_TBD._ As-is and to-be process maps, value narrative, ROI model v1 with a sensitivity line.
Token and cost model (1.7) follows on Day 4.
