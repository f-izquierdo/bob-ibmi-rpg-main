# Demo Project Setup Guide

## Overview
This guide will help you set up the IBM i RPG modernization demo project for use with Bob/Claude in VS Code.

---

## Prerequisites

### Required Software
- **VS Code** (version 1.85 or later)
- **Bob Extension** for VS Code (installed and configured)
- **Git** (for cloning the repository)

### Optional (for IBM i compilation)
- Access to an IBM i system (for actual compilation and testing)
- IBM i Access Client Solutions (ACS)
- Code for IBM i extension (for direct IBM i integration)

---

## Installation Steps

### Step 1: Clone or Download the Demo Project

**Option A: Clone with Git**
```bash
git clone <repository-url>
cd demo-project
```

**Option B: Download ZIP**
1. Download the demo-project.zip file
2. Extract to your desired location
3. Navigate to the extracted folder

### Step 2: Open in VS Code

1. Launch VS Code
2. File → Open Folder
3. Select the `demo-project` folder
4. Click "Open"

### Step 3: Verify Project Structure

Ensure you see the following structure:
```
demo-project/
├── country/
│   ├── qddssrc/          # DDS database definitions
│   │   ├── COUNTRY.PF    # Physical file for country data
│   │   └── COUNTR1.LF    # Logical file (sorted by name)
│   ├── qrpglesrc/        # RPG source code
│   │   ├── COU300.RPGLE  # Country service program module
│   │   └── COU301.RPGLE  # Country selection program
│   ├── qdspfsrc/         # Display files
│   │   └── COU301D.DSPF  # Country selection display
│   └── qilesrvsrc/       # Service program bindings
│       └── FCOUNTRY.BND  # Country service program exports
└── docs/
    ├── DEMO_SCRIPT.md    # Step-by-step demo guide
    └── SETUP_GUIDE.md    # This file
```

### Step 4: Configure Bob Extension

1. **Open Bob Panel**
   - Click the Bob icon in the VS Code sidebar
   - Or use Command Palette: `Bob: Focus on Bob View`

2. **Verify Bob is Active**
   - You should see the Bob chat interface
   - Test with a simple message: "Hello"

3. **Set Initial Mode**
   - Click the mode selector in Bob panel
   - Choose "❓ Ask Mode" to start

4. **Configure Settings (Optional)**
   - Open VS Code Settings (Cmd/Ctrl + ,)
   - Search for "Bob"
   - Adjust preferences as needed:
     - Auto-approve settings
     - Model selection
     - Context window size

---

## Understanding the Demo Project

### Project Components

#### 1. Database Layer (qddssrc/)
- **COUNTRY.PF**: Physical file storing country data
  - Fields: COID (2-char code), COUNTR (name), COISO (ISO-3 code)
  - Key: COID
  
- **COUNTR1.LF**: Logical file providing name-sorted access
  - Based on COUNTRY.PF
  - Keyed by COUNTR (country name)

#### 2. Business Logic (qrpglesrc/)
- **COU300.RPGLE**: Service program module with country functions
  - `GetCountryName()`: Returns country name for a code
  - `GetCountryIso3()`: Returns ISO-3 code
  - `ExistCountry()`: Checks if country exists
  - Uses traditional CHAIN operations (to be modernized)

- **COU301.RPGLE**: Interactive program for country selection
  - Displays subfile of countries
  - Uses traditional subroutines (to be modernized)
  - Fixed-format RPG (to be converted to free-format)

#### 3. User Interface (qdspfsrc/)
- **COU301D.DSPF**: Display file for country selection
  - Subfile for listing countries
  - Function keys: F3=Exit, F5=Refresh

#### 4. Service Program (qilesrvsrc/)
- **FCOUNTRY.BND**: Export definitions for service program
  - Exports the three country functions

### Modernization Opportunities

This demo project intentionally uses legacy patterns to demonstrate Bob's modernization capabilities:

1. **Database**: DDS files → SQL DDL tables and views
2. **Data Access**: CHAIN operations → Embedded SQL
3. **Code Format**: Fixed-format → Free-format RPG
4. **Code Structure**: Subroutines → Subprocedures
5. **Documentation**: Minimal → Comprehensive inline docs
6. **Variable Names**: Cryptic → Meaningful

---

## Demo Preparation Checklist

### Before Starting the Demo

- [ ] **Fresh VS Code Session**
  - Close all open files
  - Clear Bob chat history
  - Reset to clean state

- [ ] **Bob Configuration**
  - Bob extension active and responsive
  - Set to Ask Mode initially
  - Auto-approve turned OFF (to show human-in-the-loop)

- [ ] **Files Ready**
  - Demo script open (DEMO_SCRIPT.md)
  - Project structure visible in explorer
  - Terminal ready (if needed)

- [ ] **Screen Sharing**
  - Test screen sharing if remote demo
  - Adjust zoom level for readability
  - Close unnecessary applications

### During the Demo

- [ ] **Follow the Script**
  - Use DEMO_SCRIPT.md as your guide
  - Pace yourself - don't rush
  - Pause for questions

- [ ] **Show, Don't Tell**
  - Let Bob do the work
  - Show the before/after comparisons
  - Highlight key transformations

- [ ] **Emphasize Key Points**
  - Human-in-the-loop review process
  - Business value of modernization
  - Code quality improvements

### After the Demo

- [ ] **Share Materials**
  - Provide access to demo project
  - Share documentation links
  - Send follow-up resources

- [ ] **Collect Feedback**
  - Note questions asked
  - Document concerns raised
  - Identify follow-up opportunities

---

## Troubleshooting

### Bob Extension Issues

**Problem**: Bob not responding
- **Solution**: Restart VS Code, check extension status, verify API key

**Problem**: Bob gives unexpected results
- **Solution**: Clear chat history, rephrase prompt, check mode setting

**Problem**: Bob is slow
- **Solution**: Normal for complex analysis, use time to explain what Bob is doing

### Project Issues

**Problem**: Files not visible in explorer
- **Solution**: Ensure you opened the `demo-project` folder, not a parent directory

**Problem**: Syntax highlighting not working
- **Solution**: Install RPG language extension (optional, not required for demo)

### Demo Flow Issues

**Problem**: Audience asks about compilation
- **Solution**: Explain this is source code generation; compilation happens on IBM i
- **Show**: Sample CL commands in demo script

**Problem**: Bob makes a mistake
- **Solution**: Use as teaching moment about human-in-the-loop importance
- **Action**: Reject and provide corrective feedback

**Problem**: Running out of time
- **Solution**: Skip optional sections, focus on core modernization demos

---

## Tips for a Successful Demo

### Preparation
1. **Practice First**: Run through the demo at least once before presenting
2. **Know Your Audience**: Adjust technical depth based on audience expertise
3. **Have Backup Examples**: Prepare alternative prompts if needed
4. **Test Your Setup**: Verify everything works 30 minutes before demo

### During Demo
1. **Start Simple**: Begin with code explanation before modernization
2. **Show the Process**: Let audience see Bob's reasoning and planning
3. **Highlight Review**: Emphasize the approval step and human oversight
4. **Use Comparisons**: Show before/after code side-by-side
5. **Explain Benefits**: Connect technical changes to business value

### Engagement
1. **Pause for Questions**: Don't rush through the material
2. **Encourage Interaction**: Ask if audience has similar code patterns
3. **Be Honest**: Acknowledge Bob's limitations when relevant
4. **Show Enthusiasm**: Your energy affects audience engagement

---

## Additional Resources

### Documentation
- **Bob Documentation**: https://docs.bob.build
- **IBM i RPG Reference**: IBM Knowledge Center
- **SQL on IBM i**: IBM Db2 for i documentation

### Sample Prompts for Exploration

After the main demo, try these prompts to explore further:

```
Generate unit tests for the country service program functions
```

```
Create a deployment guide for migrating to the SQL-based implementation
```

```
Analyze the performance implications of SQL vs CHAIN operations
```

```
Suggest additional error handling improvements
```

```
Create an architecture diagram of the country management system
```

### Community
- IBM i community forums
- RPG developer groups
- Bob user community

---

## Next Steps

After completing the demo:

1. **Evaluate Fit**: Assess how Bob could help with your specific applications
2. **Identify Use Cases**: Find legacy code that would benefit from modernization
3. **Plan Pilot**: Consider a small pilot project to test Bob in your environment
4. **Training**: Ensure team members understand how to work with Bob effectively
5. **Integration**: Plan how to integrate Bob into your development workflow

---

## Support

For questions or issues:
- **Demo Project**: [Contact information]
- **Bob Extension**: https://support.bob.build
- **IBM i Questions**: [Your organization's support channel]

---

## Version History

- **v1.0** (2024-01-15): Initial demo project setup
- Created by: Demo Team
- Last updated: 2024-01-15

---

**Ready to modernize your IBM i applications? Let's get started! 🚀**