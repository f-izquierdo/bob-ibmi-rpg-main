# IBM Bob 2.0.0 — Knight Swift Transportation Walkthrough
## IBM i RPG Modernization Demo

**Duration:** 35–45 minutes  
**Audience:** IBM i developers, architects, and decision-makers  
**Bob Version:** 2.0.0  
**Customer:** Knight Swift Transportation  

---

## Reference Links

| Resource | URL |
|---|---|
| Bob 2.0.0 changelog | https://public-dev.bob.ibm.com/docs/ide/changelog |
| Migration guide (from 1.0) | https://pages.github.ibm.com/Markus-Eisele/bob-book/poster/bob-2-preview/ |
| Subagents | https://public-dev.bob.ibm.com/docs/ide/features/subagents |
| MCP server management | https://public-dev.bob.ibm.com/docs/ide/configuration/mcp/mcp-in-bob |
| Review workflow | https://public-dev.bob.ibm.com/docs/ide/features/code-reviews |
| Workspace-scoped modes | https://public-dev.bob.ibm.com/docs/ide/features/modes |
| Skills settings tab | https://public-dev.bob.ibm.com/docs/ide/features/skills |

---

## Today's Agenda

1. **Subagents** — parallel workstreams for multi-file tasks
2. **MCP server management** — visual tool server configuration
3. **Review workflow** — built-in code review before merging
4. **Workspace-scoped modes management** — per-project mode customisation
5. **Skills settings tab** — manage specialised skills per workspace
6. **Simplified default modes + expanded Agent capabilities**
7. **Chat & approvals** — editable commands, sequential approvals, new UI
8. **Inline HTML generation** — rich output inside the chat

---

## What's New in Bob 2.0.0 (Presenter Background)

| Feature | What to Show |
|---|---|
| Simplified 3-mode layout (Plan / Agent / Ask) | Mode switcher in the chat header |
| Expanded context window in Agent | Larger file coverage in a single turn |
| Subagents | Complex task that fans out into parallel workstreams |
| Agent steering & message queue | Queue a follow-up while Bob is still running |
| Chat interface redesign | New look, layout, and context pills |
| Editable commands | Edit a shell command before approving |
| Sequential tool approvals | One approval prompt at a time |
| Unified diff view | Syntax-highlighted diff before approving a change |
| MCP Servers settings tab | Open Settings → MCP Servers |
| Workspace-scoped modes tab | Open Settings → Modes |
| Skills settings tab | Open Settings → Skills |
| Inline HTML generation | Rich reports and tables rendered inside the chat |
| IBM Bob Premium Package for i | Mention at close |

---

## Pre-Demo Setup (10 minutes before)

### Environment checklist
- [ ] Bob 2.0.0 installed and signed in
- [ ] Demo project (`demo-project/country/`) open in VS Code
- [ ] Bob chat panel visible (it opens automatically in 2.0.0)
- [ ] Fresh chat session — no prior history
- [ ] Auto-approve **OFF** so approvals are visible to the audience
- [ ] Screen resolution comfortable for screen share (≥1280 px wide)
- [ ] This script open on a second screen or printed

### Files to have ready in the explorer
```
demo-project/country/
├── qddssrc/
│   ├── COUNTRY.PF       ← physical file (DDS)
│   └── COUNTR1.LF       ← logical file (DDS)
├── qrpglesrc/
│   ├── COU300.RPGLE     ← service program
│   └── COU301.RPGLE     ← interactive program
├── qdspfsrc/
│   └── COU301D.DSPF
└── qilesrvsrc/
    └── FCOUNTRY.BND
```

---

## Part 1 — Interface Tour & Simplified Modes (5 minutes)

### 1.1 Chat opens automatically
**SAY:**
> "The first thing you'll notice in 2.0.0 is that the chat window opens as soon as Bob starts. No hunting for the panel — you're ready to work immediately."

**SHOW:** Bob panel open with chat ready.

---

### 1.2 Three focused modes
**SAY:**
> "Bob 2.0.0 ships with exactly three default modes. Each has a clear, non-overlapping purpose."

**SHOW:** Mode switcher in the chat header. Click through each:

| Mode | Purpose |
|---|---|
| **Plan** | Spec-driven planning before you write a line of code |
| **Agent** | Writing, editing, refactoring — the default workhorse |
| **Ask** | Explanations and analysis, no file edits |

> "Previous versions had five modes. The new three-mode layout removes decision overhead — developers stop asking 'which mode should I use?' Advanced and Orchestrator capabilities are folded directly into Agent mode."

**MIGRATION NOTE (for customers on 1.0):**
> "If your team has existing custom modes from 1.0, they carry forward. The migration guide at the reference link covers exactly what changes and what doesn't."

---

### 1.3 Expanded context window in Agent
**SAY:**
> "Agent mode in 2.0.0 has a significantly larger context window. In practice that means Bob can read and reason across a full service program, all its copybooks, and its test file in a single turn — no more splitting tasks because you ran out of context."

---

### 1.4 Chat interface redesign
**SAY:**
> "The chat interface has been redesigned for clarity and usability. Two things to point out right away."

**DEMONSTRATE — Context pills:**
1. Copy a snippet of text from `COU300.RPGLE`.
2. Paste it into the Bob chat input.
3. **SHOW:** It collapses into a compact pill.

> "Previously pasted context would flood the input box. Now it collapses to a pill so you can see what you've added at a glance without losing your place."

**DEMONSTRATE — Sequential tool approvals:**
> "In 1.0, if Bob needed to run three tools back to back, all three approval prompts could stack up. In 2.0.0 they appear one at a time — a deliberate, clear flow. You review one decision, approve it, then the next appears. No accidental bulk-approving."

---

## Part 2 — MCP Server Management (5 minutes)

> **Why this matters for Knight Swift:** MCP servers let you connect Bob to internal systems — ticketing, CI/CD, custom APIs — without writing glue code. Managing them visually is new in 2.0.0.
>
> **Docs:** https://public-dev.bob.ibm.com/docs/ide/configuration/mcp/mcp-in-bob

### 2.1 Open the MCP Servers tab
**ACTION:** Open Bob Settings → **MCP Servers** tab.

**SAY:**
> "Previously, adding a tool server meant editing a JSON config file. In 2.0.0 there's a dedicated MCP Servers tab. You can add, remove, enable, or disable tool servers without touching any config by hand."

**SHOW:** The MCP Servers panel — list of installed servers, enable/disable toggles, and the Add button.

---

### 2.2 What MCP servers enable
**SAY:**
> "An MCP server is a bridge between Bob and any external capability — a Jira project, a GitHub repo, an IBM i job queue, a corporate wiki. Once connected, Bob can read from and write to those systems as part of any task."

**EXAMPLE — relevant to Knight Swift:**
> "Imagine Bob can query your transportation management system directly to look up shipment records while writing an RPG update. That's what an MCP server connection enables — Bob has live context, not just code."

---

### 2.3 Scope and security
**SAY:**
> "MCP servers are scoped to the workspace. A server configured in this project isn't available in another project unless you add it there — so there's no accidental cross-project data leakage."

---

## Part 3 — Workspace-Scoped Modes Management (4 minutes)

> **Docs:** https://public-dev.bob.ibm.com/docs/ide/features/modes

### 3.1 Open the Modes tab
**ACTION:** Open Bob Settings → **Modes** tab.

**SAY:**
> "In 2.0.0, modes are managed per-workspace. Open the Modes tab and you see every mode available in this project — the three built-in defaults plus any custom ones your team has defined."

**SHOW:** The Modes tab with the default three modes listed.

---

### 3.2 Workspace-scoped custom modes
**SAY:**
> "You can create a mode that's specific to this project — for example, a 'RPG Reviewer' mode that always enforces your team's coding standards, or a 'DDS Analyst' mode that only reads files and never edits them."

> "Custom modes live in the workspace — they version-control alongside the source. New team members get the modes when they clone the repo."

**KEY POINT:**
> "This is how you build institutional knowledge into Bob. The mode carries your team's conventions and project-specific rules so every developer uses Bob consistently."

---

## Part 4 — Skills Settings Tab (3 minutes)

> **Docs:** https://public-dev.bob.ibm.com/docs/ide/features/skills

### 4.1 Open the Skills tab
**ACTION:** Open Bob Settings → **Skills** tab.

**SAY:**
> "Skills are focused instruction packages that Bob loads on demand. Think of them as domain expertise you can attach to Bob for a specific project or task."

**SHOW:** The Skills tab — list of available skills, toggle to enable per workspace.

---

### 4.2 What skills look like in practice
**SAY:**
> "For IBM i work there are skills that encode things like — RPG free-format conventions, IBM i Db2 SQL dialect nuances, CL command best practices. When enabled, Bob applies that knowledge without you having to explain it every prompt."

> "Skills are also workspace-scoped, so the team shares a consistent baseline. And because they're files in the repo, they can be peer-reviewed and version-controlled just like code."

---

## Part 5 — Subagents (10 minutes)

> **Why this is the flagship demo moment:** Subagents let Bob split a complex task into parallel workstreams. Show Knight Swift something that would previously require multiple manual steps or multiple developers.
>
> **Docs:** https://public-dev.bob.ibm.com/docs/ide/features/subagents

### 5.1 Set the scene — the modernisation task
**SAY:**
> "We have a typical IBM i application — DDS physical and logical files, fixed-format RPG, record-level CHAIN operations, minimal documentation. Knight Swift will recognise this pattern."

**SHOW:** Project structure in the VS Code explorer.

---

### 5.2 Trigger a subagent-worthy task
**ACTION:** Switch to **Agent** mode.

**TYPE IN BOB:**
```
Modernise the RPG layer. I need two things done:
1. Update COU300.RPGLE to use embedded SQL instead of CHAIN operations
2. Convert COU301.RPGLE to fully free-format RPG (**free)

These are independent — work on them in parallel.
```

**SAY:**
> "This is Subagents. Bob is going to break this into two parallel workstreams — one focused on COU300, one on COU301 — rather than doing them sequentially. Watch for the approval prompts."

---

### 5.3 Walk through the subagent approvals
**WHEN THE SUBAGENT APPROVAL PROMPT APPEARS:**
> "Bob is asking permission before spawning each subagent — you're always in control. You can see what mode each subagent will run in and exactly what it intends to do. Approve them one at a time."

**ACTION:** Approve both subagents.

**SAY WHILE THEY RUN:**
> "Each subagent runs in its own focused context. One is handling the SQL migration, the other is handling the free-format conversion. Results come back to the main Bob session and are combined."

---

### 5.4 Show the results
**SHOW BEFORE/AFTER for COU300 (CHAIN → SQL):**
```rpgle
// Before — record-level access
chain K_COID COUNTRY;
if %found(COUNTRY);
  return COUNTR;
endif;

// After — embedded SQL
exec sql
  SELECT COUNTR INTO :wCountrName
  FROM COUNTRY
  WHERE COID = :P_COID;

if SQLCODE = 0;
  return wCountrName;
endif;
```

**SHOW BEFORE/AFTER for COU301 (fixed-format → free-format):**
```rpgle
// Before — fixed-format with mixed /free
D RRN01  S  4  0
     /free
       dow not exit;
         exsr lod01;
       enddo;
     /end-free

// After — fully free-format
**free
dcl-s subfileRRN int(10);

dow not exitProgram;
  lod01();
enddo;
```

**KEY POINTS:**
> "SQL access leverages the SQL Query Engine — better performance, richer error handling via SQLCODE, and compatible with every modern IBM i tool. Free-format RPG removes the 80-column constraint and is readable by any developer who knows a C-style language."

---

## Part 6 — Review Workflow (5 minutes)

> **Docs:** https://public-dev.bob.ibm.com/docs/ide/features/code-reviews

### 6.1 Introduce the workflow
**SAY:**
> "2.0.0 ships with a built-in Review workflow. It analyses your changes, surfaces findings categorised by severity, and presents structured feedback — all inside VS Code, before you raise a pull request."

**ACTION:** Open the command palette → `Bob: Open Review Panel` (or use the review panel icon).

---

### 6.2 Run a review on the modernised files
**SAY:**
> "Bob reads the diff of what was just changed — the SQL migration and the free-format conversion — and checks for issues."

**HIGHLIGHT IN THE REVIEW OUTPUT:**
- Findings grouped by file and severity
- Specific line references with explanation
- Actionable suggestions, not just complaints

**KEY POINT:**
> "For large diffs, Bob automatically splits the review into passes and combines the results. No more running out of context on a big PR — the whole changeset gets reviewed."

---

### 6.3 Act on a finding
**SAY:**
> "You can click any finding and Bob jumps to that line. You can ask Bob to fix it directly from the review panel — close the loop without switching context."

---

## Part 7 — Chat & Approvals in Depth (5 minutes)

### 7.1 Editable commands
**SAY:**
> "When Bob proposes a shell command, you can now edit it directly in the approval box before running it."

**TYPE IN BOB:**
```
Show me the line count of each RPG source file using a shell command.
```

**WHEN THE COMMAND APPROVAL BOX APPEARS:**
> "The command appears in an editable field. If Bob got the path slightly wrong, or you want to add a flag, you change it here — no cancelling and rephrasing."

---

### 7.2 Sequential approvals — one at a time
**SAY:**
> "Notice that approvals appear one at a time. This is intentional. In 1.0, multiple tool calls could stack approvals — it was easy to click through without reading each one. In 2.0.0 you see one decision, make it, then the next appears. More deliberate, less accidental."

---

### 7.3 Message queue and agent steering
**ACTION:** While Bob is still processing, type a follow-up:

**TYPE IN BOB:**
```
Also add inline documentation to the GetCountryName procedure — 
purpose, parameters, return value, and a usage example.
```

**SAY:**
> "The message joined a queue — Bob didn't stop, it will pick this up after finishing the current step. You can queue multiple messages and drag to reorder them. The queue persists if you close and reopen the panel."

---

## Part 8 — Inline HTML Generation (3 minutes)

> **What it is:** Bob can generate and render rich HTML reports, tables, and summaries directly inside the chat — not just markdown text.

### 8.1 Trigger an HTML report
**TYPE IN BOB:**
```
Generate an HTML summary of the country application — what it does, 
the files it contains, and the modernisation changes we just made. 
Format it as a structured report I could share with a stakeholder.
```

**SAY:**
> "Bob generates a self-contained HTML document and renders it inline in the chat. You can open it in a browser tab or save it — it's a complete shareable artefact."

---

### 8.2 Why this matters
**SAY:**
> "For Knight Swift this means Bob can produce delivery artefacts — change summaries, migration reports, architecture overviews — in a format a manager or auditor can read without opening VS Code. It's documentation as a by-product of the work, not a separate task."

**EXAMPLE output Bob might produce:**
- A table of all modernised procedures with before/after summary
- A data dictionary generated from the SQL DDL
- A change log formatted for a project management ticket

---

## Part 9 — IBM Bob Premium Package for i (2 minutes)

**SAY:**
> "Everything we've shown today is available out of the box. For teams doing significant IBM i work there's a Premium Package for i."

**HIGHLIGHT what it adds:**
- Curated modes, skills, and workflows purpose-built for IBM i
- Direct connectivity to your IBM i environment
- Coverage for RPG, SQL, Db2 for i, CL, DDS, and COBOL
- IBM i documentation embedded as context

> "It accelerates the exact kind of work we've been doing today — and extends it to CL, COBOL, and direct system connectivity from VS Code."

---

## Part 10 — Wrap-Up & Key Takeaways (2 minutes)

**SAY:**
> "Let me summarise what 2.0.0 brings to an IBM i modernisation workflow at Knight Swift:
>
> 1. **Subagents** — parallel workstreams for independent tasks, faster results
> 2. **MCP server management** — connect Bob to your internal systems visually, no JSON
> 3. **Review workflow** — structured code review before every merge, inside VS Code
> 4. **Workspace-scoped modes** — encode your team's standards; version-control them alongside code
> 5. **Skills tab** — attach domain expertise to Bob per project, shared across the team
> 6. **Three simplified modes** — Plan, Agent, Ask — less decision overhead, larger context window
> 7. **Chat & approvals** — editable commands, one-at-a-time approvals, message queue
> 8. **Inline HTML generation** — stakeholder-ready reports as a by-product of development
>
> All while keeping a human in the loop at every meaningful decision point."

---

## Troubleshooting Notes

| Situation | What to say / do |
|---|---|
| Bob makes an incorrect change | "This is exactly why we review before approving. Let me reject this and give Bob corrective feedback." Reject, type correction. |
| Subagent approval is confusing | "Bob is being transparent — it shows you the mode and scope each subagent will use before it runs." |
| Bob is slow | "Bob is running parallel tool calls across several files simultaneously. The wait is shorter than sequential calls but still visible with large files." |
| Asked about compilation | "Bob generates the source. Compilation runs on IBM i with CRTSQLRPGI, CRTSRVPGM, etc. Bob can also generate the deployment script." |
| Asked about testing | Type: `Create a test program for the country service program that covers all three functions including edge cases.` |
| Asked about 1.0 migration | Point to: https://pages.github.ibm.com/Markus-Eisele/bob-book/poster/bob-2-preview/ |

---

## Post-Demo Checklist

**After the session:**
- [ ] Share the demo project repo link
- [ ] Share Bob 2.0.0 release notes: https://public-dev.bob.ibm.com/docs/ide/changelog
- [ ] Share migration guide (if on 1.0): https://pages.github.ibm.com/Markus-Eisele/bob-book/poster/bob-2-preview/
- [ ] Note questions — especially around Premium Package for i and MCP integrations
- [ ] Schedule a technical follow-up if compilation / deployment / MCP connectivity was raised
- [ ] Collect feedback

---

## Optional Follow-On Prompts

Use these if time allows or Knight Swift wants to explore further:

```
Generate a full deployment guide with rollback steps for migrating 
from DDS-based to SQL-based COUNTRY.
```

```
Analyse performance differences between the CHAIN-based and 
SQL-based implementations of GetCountryName.
```

```
Create a comprehensive unit test program for the modernised 
country service program, covering edge cases and error conditions.
```

```
Create an architecture diagram showing all component relationships 
in the country management system after modernisation.
```

```
Generate an HTML report summarising all changes made during this 
session — suitable for sharing with the project manager.
```

---

*Script version: Bob 2.0.0 — Knight Swift Transportation — June 2026*
