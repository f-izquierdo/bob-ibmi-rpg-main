# 5-Minute Demo Script — IBM Bob v2 (Tell → Show → Tell)

**Format:** Tell / Show / Tell  
**Duration:** ~5 minutes  
**Audience:** IBM i developers, architects, or decision-makers  
**Mode used:** Agent (v2 — replaces Code mode from v1)

---

## Pre-Demo Setup (before the session)

- [ ] `demo-project/country/` open as the workspace root in VS Code
- [ ] Bob chat panel visible — fresh session, no prior history
- [ ] Auto-approve **OFF** (show the human-in-the-loop moment)
- [ ] Mode selector visible — confirm it shows **Agent**

---

## The Script

---

### TELL — Set the Stage (60 seconds)

**SAY:**
> "Every IBM i shop has files like these — a DDS physical file describing a
> database table, an RPG service program that reads it with CHAIN operations,
> the whole thing written in fixed-format syntax that pre-dates most of the
> developers on the team.
>
> Modernising it means touching three things at once: the database definition,
> the data-access layer, and the program structure. Doing that by hand takes
> days and carries real risk. I want to show you how Bob does it in about two
> minutes, in parallel, with a human reviewing every change."

**SHOW:** Project structure in the VS Code Explorer:
```
demo-project/country/
├── qddssrc/   COUNTRY.PF   COUNTR1.LF
├── qrpglesrc/ COU300.RPGLE  COU301.RPGLE
└── qilesrvsrc/ FCOUNTRY.BND
```

---

### SHOW — The Demo (~3 minutes)

#### Step 1 — One prompt, two parallel workstreams

**ACTION:** Confirm mode selector reads **Agent**.

**TYPE IN BOB:**
```
Modernise the RPG layer. Work on both files in parallel:
1. Update COU300.RPGLE — replace CHAIN operations with embedded SQL
2. Convert COU301.RPGLE — rewrite to fully free-format RPG (**free)
```

**SAY WHILE BOB PLANS:**
> "Notice Bob immediately produces a todo list — a transparent plan before it
> touches a single file. This is the human-in-the-loop moment. Read it,
> adjust it if needed, then approve."

**ACTION:** Approve the plan.

**SAY WHILE SUBAGENTS SPIN UP:**
> "Bob splits into two subagents running in parallel — one owns COU300,
> one owns COU301. They work simultaneously, then report back. The wait is
> shorter than doing them sequentially."

---

#### Step 2 — Review the SQL migration (COU300)

**SHOW** the diff for `COU300`:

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

**SAY:**
> "CHAIN is replaced by a SQL SELECT. The SQL Query Engine can optimise this
> path; SQLCODE gives us standardised error handling. Any tool that speaks
> SQL — Db2 Web Query, JDBC, any modern reporting layer — can now reach this
> data directly."

**ACTION:** Approve the file write.

---

#### Step 3 — Review the free-format conversion (COU301)

**SHOW** the diff for `COU301`:

```rpgle
// Before — mixed fixed/free format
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

**SAY:**
> "The 80-column constraint is gone. `dcl-s`, `dcl-f`, `dcl-proc` — any
> developer who knows a C-style language can read this. New hires don't need
> an IBM i orientation before they can contribute."

**ACTION:** Approve the file write.

---

#### Step 4 — Ask Bob to review its own work

**TYPE IN BOB:**
```
Review the two files you just changed. List any issues by severity.
```

**SAY:**
> "Bob has a built-in Review workflow. It diffs what changed and surfaces
> findings — categorised by severity, with line references and suggested
> fixes — before you raise a pull request. Close the loop without leaving
> VS Code."

---

### TELL — So What? (60 seconds)

**SAY:**
> "In under three minutes Bob did what used to be a multi-day task:
>
> - It replaced record-level CHAIN access with embedded SQL — better
>   performance, standard error handling, open to every modern tool.
> - It converted fixed-format declarations to free-format — readable by
>   any developer, not just RPG veterans.
> - It did both in parallel using subagents, not sequentially.
> - It reviewed its own output before we merged anything.
>
> And at every step — the plan, each file write, the review — a human
> stayed in the loop. Nothing happened automatically.
>
> That's the shift Bob v2 enables: modernisation becomes a structured,
> reviewable, repeatable process rather than a risky manual effort."

---

## Fallback Prompts (if time allows or audience wants more)

```
Generate an HTML summary of everything that changed — 
suitable for sharing with a project manager.
```

```
Add inline documentation to the GetCountryName procedure — 
purpose, parameters, return value, and a usage example.
```

```
Create a test program for the country service program that 
covers all three exported functions including edge cases.
```

---

## Troubleshooting

| Situation | Response |
|---|---|
| Bob proposes a subagent | "Bob is being transparent — it shows you the mode and scope each subagent will use before it runs. Approve them one at a time." |
| Bob makes an error | "This is the value of reviewing before approving. Reject it, give corrective feedback, Bob tries again." |
| Asked about compilation | "Bob generates source. Compilation runs on IBM i: `CRTSQLRPGI`, `CRTSRVPGM`. Bob can also generate the deployment script." |
| Asked about v1 vs v2 modes | "v1 had five modes including Code and Advanced. v2 simplifies to three — Plan, Agent, Ask. Agent absorbs what Code and Advanced did, with a larger context window." |

---

*Script version: Bob v2 — 5-min Tell/Show/Tell — 2025*
