# IBM i RPG Modernization Demo Script with Bob/Claude

## Demo Overview
This demo showcases how Bob/Claude can help modernize legacy IBM i RPG applications through:
- Code analysis and documentation
- Database modernization (DDS to SQL DDL)
- RPG code refactoring (fixed-format to free-format)
- Code explanation and inline documentation
- Readability improvements

**Duration:** 20-30 minutes  
**Audience:** IBM i developers, architects, and decision-makers

---

## Pre-Demo Setup (5 minutes before demo)

### 1. Environment Check
- [ ] VS Code with Bob extension installed and configured
- [ ] Demo project opened in VS Code workspace
- [ ] Bob chat panel visible
- [ ] Terminal ready (if showing compilation)

### 2. Prepare Bob
- [ ] Start fresh chat session
- [ ] Set Bob to **Ask Mode** initially
- [ ] Have auto-approve OFF (show human-in-the-loop)

### 3. Have Ready
- [ ] This demo script open
- [ ] Sample files visible in explorer
- [ ] Browser tab with IBM i documentation (optional)

---

## Demo Flow

## Part 1: Introduction & Code Understanding (5 minutes)

### 1.1 Introduce the Legacy Application
**SAY:**
> "We have a typical IBM i application written in RPG. It manages country data using traditional DDS files and fixed-format RPG. Let's see how Bob can help us understand and modernize this code."

**SHOW:** Project structure in VS Code explorer
```
demo-project/
└── country/
    ├── qddssrc/      # DDS database definitions
    ├── qrpglesrc/    # RPG source code
    ├── qdspfsrc/     # Display files
    └── qilesrvsrc/   # Service program bindings
```

### 1.2 Ask Bob to Explain the Code
**ACTION:** Switch Bob to **Ask Mode** (❓)

**TYPE IN BOB:**
```
Can you explain what the COU300.RPGLE program does? Focus on the business logic and data access patterns.
```

**SAY WHILE BOB ANALYZES:**
> "Notice how Bob reads the file, understands the RPG syntax, identifies the procedures, and explains the business logic in plain English."

**HIGHLIGHT IN BOB'S RESPONSE:**
- Recognition of service program pattern
- Understanding of CHAIN operations
- Identification of file I/O patterns
- Business logic explanation (country lookup functions)

**KEY POINT:**
> "Bob understands legacy RPG code structure and can explain it to new team members or document it for knowledge transfer."

---

## Part 2: Database Modernization (8 minutes)

### 2.1 Analyze Current Database Design
**ACTION:** Switch Bob to **Code Mode** (💻)

**TYPE IN BOB:**
```
Analyze the database files in @country/qddssrc/ and explain the current DDS-based design.
```

**SAY:**
> "Bob recognizes the DDS physical file (COUNTRY.PF) and logical file (COUNTR1.LF) structure. This is typical of legacy IBM i applications."

### 2.2 Request Database Modernization
**TYPE IN BOB:**
```
Modernize the database layer by converting DDS files to SQL DDL. Create:
1. SQL table definition for COUNTRY.PF
2. SQL view for COUNTR1.LF
3. Keep the same record format names for compatibility
```

**SAY WHILE BOB WORKS:**
> "Watch how Bob creates a modernization plan. This is the human-in-the-loop moment where we review before approving."

**ACTION:** Review Bob's plan, then approve

**HIGHLIGHT WHEN COMPLETE:**
- Open the generated SQL DDL file
- Point out:
  - Standard SQL data types
  - PRIMARY KEY constraint
  - Column labels and comments
  - Index creation for the view

**SHOW SIDE-BY-SIDE:**
```
DDS (Old):                    SQL DDL (New):
-----------                   --------------
A  COID  2A                   COID CHAR(2) NOT NULL
A  K COID                     PRIMARY KEY (COID)
```

**KEY POINT:**
> "SQL DDL is industry-standard, easier to maintain, and integrates better with modern tools and applications."

---

## Part 3: RPG Code Modernization (8 minutes)

### 3.1 Convert to SQL Access
**TYPE IN BOB:**
```
Update @country/qrpglesrc/COU300.RPGLE to use embedded SQL instead of record-level access (CHAIN operations).
```

**SAY:**
> "Now Bob will modernize the data access layer to use SQL SELECT statements instead of traditional file operations."

**ACTION:** Approve Bob's plan

**SHOW BEFORE/AFTER:**

**Before (Record-level access):**
```rpgle
chain K_COID COUNTRY;
if %found(COUNTRY);
  return COUNTR;
endif;
```

**After (SQL access):**
```rpgle
exec sql 
  SELECT COUNTR INTO :COUNTR
  FROM COUNTRY
  WHERE COID = :P_COID;
  
if SQLCODE = '00000';
  return COUNTR;
endif;
```

**KEY POINT:**
> "SQL access is more readable, can leverage the SQL Query Engine for better performance, and provides better error handling."

### 3.2 Convert to Free-Format RPG
**TYPE IN BOB:**
```
Convert @country/qrpglesrc/COU301.RPGLE to fully free-format RPG (**free format).
```

**SAY:**
> "Traditional RPG is column-dependent and hard to read. Let's modernize it to free-format."

**ACTION:** Approve and show the transformation

**HIGHLIGHT:**
- `**free` directive at the top
- `dcl-f` for file declarations
- `dcl-ds` for data structures
- `dcl-proc` for procedures
- No more column restrictions

**SHOW EXAMPLE:**
```rpgle
Before:                       After:
-------                       ------
D RRN01  S  4  0             dcl-s RRN01 int(10);
     /free                    **free
       dow not exit;          dow not exit;
         exsr lod01;            lod01();
       enddo;                   enddo;
     /end-free
```

**KEY POINT:**
> "Free-format RPG is easier to read, write, and maintain. It's more similar to modern languages, making it easier for new developers to learn."

---

## Part 4: Code Documentation & Readability (5 minutes)

### 4.1 Improve Variable Names
**TYPE IN BOB:**
```
Review the variable names in the modernized COU301 program and suggest improvements for readability while keeping them concise.
```

**SAY:**
> "Legacy code often has cryptic variable names. Bob can suggest more meaningful names."

**SHOW BOB'S SUGGESTIONS:**
- `RRN01` → `subfileRRN` or `recordNumber`
- `opt01` → `option` or `userOption`
- `count` → `recordCount`

**ACTION:** Ask Bob to apply selected improvements

### 4.2 Add Inline Documentation
**TYPE IN BOB:**
```
Add comprehensive inline documentation to the GetCountryName procedure in the modernized COU300 program. Include purpose, parameters, return value, and business logic explanation.
```

**SHOW RESULT:**
```rpgle
//==============================================================================
// Get Country Name
//==============================================================================
// Purpose: Retrieves the full country name for a given country code
//
// Parameters:
//   P_COID - Two-character ISO country code (e.g., 'US', 'CA')
//
// Returns:
//   Country name (up to 30 characters) if found, blanks if not found
//
// Business Logic:
//   1. Queries COUNTRY table using provided country code
//   2. Returns country name if record exists
//   3. Returns blanks if country code not found
//
// Example:
//   countryName = GetCountryName('US');  // Returns 'United States'
//==============================================================================
```

**KEY POINT:**
> "Bob generates comprehensive documentation that helps with onboarding, maintenance, and knowledge transfer."

---

## Part 5: Q&A Demo Scenarios (3-5 minutes)

### Scenario 1: Understanding Indicators
**TYPE IN BOB:**
```
What are indicators in RPG and how are they used in the COU301 program?
```

**SAY:**
> "Bob can explain RPG-specific concepts to developers new to the platform."

### Scenario 2: Refactoring Suggestions
**TYPE IN BOB:**
```
What are the main benefits of converting subroutines (BEGSR/ENDSR) to subprocedures in RPG?
```

**SAY:**
> "Bob understands RPG best practices and can explain modernization benefits."

### Scenario 3: Error Handling
**TYPE IN BOB:**
```
How should I improve error handling in the SQL-based version of COU300?
```

**SAY:**
> "Bob can provide specific recommendations for improving code quality."

---

## Part 6: Wrap-Up & Key Takeaways (2 minutes)

### Summary Points
**SAY:**
> "In this demo, we've seen how Bob can help with IBM i RPG modernization by:
> 
> 1. **Understanding Legacy Code** - Analyzing and explaining existing RPG applications
> 2. **Database Modernization** - Converting DDS to SQL DDL with proper constraints
> 3. **Code Refactoring** - Transforming fixed-format to free-format RPG
> 4. **SQL Integration** - Replacing record-level access with embedded SQL
> 5. **Documentation** - Generating comprehensive inline documentation
> 6. **Knowledge Transfer** - Explaining RPG concepts and best practices
> 
> All while keeping a human in the loop to review and approve changes."

### Business Benefits
- **Reduced Technical Debt** - Modernize legacy code systematically
- **Faster Onboarding** - New developers can understand code quickly
- **Improved Maintainability** - Cleaner, documented code is easier to maintain
- **Better Integration** - SQL-based approach integrates with modern tools
- **Knowledge Preservation** - Document tribal knowledge before it's lost

---

## Troubleshooting & Tips

### If Bob Makes a Mistake
- **Don't panic** - This demonstrates human-in-the-loop importance
- **SAY:** "Notice Bob made an error here. This is why we review before approving."
- **ACTION:** Reject the change and provide corrective feedback
- **EXAMPLE:** "The RCDFMT should be FCOUN, not COUNTRY. Please fix this."

### If Bob is Slow
- **SAY:** "Bob is analyzing multiple files and considering the relationships between them."
- **USE THE TIME:** Explain what Bob is likely doing (reading files, analyzing patterns, etc.)

### If Asked About Compilation
- **SAY:** "Bob generates the source code. Compilation would happen on the IBM i system using CRTSQLRPGI, CRTSRVPGM, etc."
- **SHOW:** The deployment guide Bob can generate with compilation commands

### If Asked About Testing
- **SAY:** "Bob can also generate test programs and test data. Let me show you..."
- **TYPE:** "Create a test program to verify the SQL-based country functions work correctly."

---

## Optional Advanced Demos

### Generate Unit Tests
```
Create a comprehensive test program for the country service program that tests all three functions with various scenarios including edge cases.
```

### Create Deployment Guide
```
Create a step-by-step deployment guide for migrating from the DDS-based to SQL-based implementation in a production environment.
```

### Architecture Documentation
```
Create an architecture diagram showing the relationships between all components in the country management system.
```

---

## Post-Demo Resources

### For Attendees
- Demo project repository: [provide link]
- Bob documentation: https://docs.bob.build
- IBM i RPG modernization guide: [provide link]

### Follow-Up Questions to Encourage
- "How can Bob help with our specific legacy applications?"
- "Can Bob work with other IBM i languages like CL or COBOL?"
- "How do we integrate Bob into our development workflow?"
- "What about security and code review processes?"

---

## Demo Checklist

**Before Demo:**
- [ ] Fresh VS Code session
- [ ] Bob extension working
- [ ] Demo project loaded
- [ ] Chat history cleared
- [ ] Screen sharing tested
- [ ] Backup examples ready

**During Demo:**
- [ ] Speak clearly and pace yourself
- [ ] Show, don't just tell
- [ ] Pause for questions
- [ ] Highlight human-in-the-loop
- [ ] Emphasize business value

**After Demo:**
- [ ] Share demo materials
- [ ] Collect feedback
- [ ] Schedule follow-ups
- [ ] Document questions asked

---

## Success Metrics

A successful demo should result in:
- ✅ Audience understands Bob's capabilities
- ✅ Clear business value demonstrated
- ✅ Human-in-the-loop importance shown
- ✅ Specific use cases identified
- ✅ Next steps defined

---

**Good luck with your demo! 🚀**