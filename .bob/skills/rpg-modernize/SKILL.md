---
name: rpg-modernize
description: Use when the user wants to modernize an IBM i RPG file — converts DDS physical/logical files to SQL DDL/views, refactors fixed-format or mixed-format RPGLE to fully free-format, and updates file access to embedded SQL. Triggers on phrases like "modernize", "convert DDS to SQL", "refactor to free-format RPG", "convert to SQLRPGLE".
---

# RPG Modernize

Follow these steps in order when modernizing an IBM i RPG source file or DDS database file.

## Step 1 — Identify the target

Use `ask_followup_question` if the target file is not already clear from the conversation. You need to know:
- Which file(s) to modernize (DDS source, RPGLE source, or both)
- Whether backward compatibility with existing callers must be maintained

## Step 2 — Read and analyse the source

Use `read_file` to read every file involved before producing any output:
- The DDS `.PF` and/or `.LF` file(s) if database modernization is requested
- The `.RPGLE` or `.SQLRPGLE` source if RPG modernization is requested
- Any related service program binding source (`.BND`) to understand exported symbols

Do not skip this step. Never assume field names, key structures, or procedure signatures.

## Step 3 — Database modernization (DDS → SQL)

Perform this step only if DDS files are in scope.

**Physical file → SQL DDL table:**
- Output file: `qsqlsrc/<FILENAME>.sql` (lowercase `.sql` extension, uppercase member name)
- Use `CREATE TABLE` with standard SQL data types (`CHAR`, `VARCHAR`, `DECIMAL`)
- Preserve the original record format name with `RCDFMT`
- Add `PRIMARY KEY` matching the DDS key field(s)
- Add `LABEL ON COLUMN` entries to preserve column headings from DDS `COLHDG`
- Add `COMMENT ON TABLE` and `COMMENT ON COLUMN` entries
- Include `DROP TABLE IF EXISTS` before the `CREATE TABLE`

**Logical file → SQL view:**
- Output file: `qsqlsrc/<FILENAME>.sql`
- Use `CREATE VIEW … AS SELECT … FROM <base-table> ORDER BY <key-field>`
- Add `RCDFMT` label to match the original logical file record format
- Include `DROP VIEW IF EXISTS` before the `CREATE VIEW`

## Step 4 — RPG modernization (fixed-format → fully free)

Perform this step only if an RPGLE file is in scope.

**File naming rules — critical, do not deviate:**
- If converting a `.RPGLE` file to use embedded SQL: rename to `.SQLRPGLE`
- Never use extensions like `.RPGUNIT`, `.FREEF`, `.FREE`, or anything not recognised by CRTSQLRPGI/CRTBNDRPG
- Valid output extensions: `.RPGLE`, `.SQLRPGLE`

**Conversion rules:**
- Replace the `H`-spec header with `**free` at the top of the file
- Convert all `F`-specs to `dcl-f` statements
- Convert all `D`-specs to `dcl-s`, `dcl-ds`, or `dcl-pr`/`dcl-pi` as appropriate
- Use `pos(n)` for indicator data structure fields mapped to indicator positions
- Convert `begsr`/`endsr` subroutines to `dcl-proc`/`end-proc` subprocedures
- Replace `exsr <name>` calls with `<name>()` procedure calls
- Replace `chain <key> <file>` record-level access with embedded SQL `EXEC SQL SELECT … INTO … FROM … WHERE …`
- Replace `setll`/`read` loops with SQL cursors or `EXEC SQL SELECT … INTO … FROM … ORDER BY …`
- Check SQL success with `SQLCODE = 0` (found) / `SQLCODE = 100` (not found); do not use `%found()` after SQL operations
- Remove explicit `open`/`close` file operations when replacing with SQL
- Keep `*inlr = *on` and `return` at the end of the main procedure

**Service program exports:**
- If the `.BND` file lists exported symbols, ensure every exported procedure remains present with the same name and parameter interface after modernization

## Step 5 — Generate a deployment guide

Create `qsqlsrc/DEPLOY.md` (or append to an existing one) with:
1. Commands to run the SQL DDL scripts: `RUNSQLSTM SRCFILE(QSQLSRC) SRCMBR(<member>)`
2. Commands to compile updated modules: `CRTSQLRPGI OBJ(<name>) SRCFILE(QRPGLESRC) SRCMBR(<member>)`
3. Command to recreate the service program if applicable: `CRTSRVPGM …`
4. A rollback section describing how to revert to the original DDS/RPGLE objects

## Step 6 — Review checklist before finishing

Before reporting completion, verify:
- [ ] All output file extensions are `.sql`, `.RPGLE`, or `.SQLRPGLE` — nothing else
- [ ] No `chain`/`setll`/`read` operations remain in any `.SQLRPGLE` file
- [ ] Every symbol listed in the `.BND` file is still exported with the same signature
- [ ] `DROP … IF EXISTS` precedes every `CREATE` in SQL files
- [ ] `**free` is the very first line of every modernized RPG file (no blank lines before it)
