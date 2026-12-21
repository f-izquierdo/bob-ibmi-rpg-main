# IBM i RPG Modernization with Bob - Lab Repository

Welcome to the IBM i RPG Modernization lab repository! This repository contains both the **walkthrough materials** for learning Bob's capabilities and a **demo project** for presentations.

---

## 📚 Repository Contents

### 1. **Walkthrough Materials** (`Walkthrough/` folder)
Step-by-step lab exercises for learning IBM i RPG modernization with Bob:

- **[01-intro.md](Walkthrough/01-intro.md)** - Introduction to Bob and lab overview
- **[02-project-documentation.md](Walkthrough/02-project-documentation.md)** - Using Bob to document existing code
- **[03-database-modernization.md](Walkthrough/03-database-modernization.md)** - Converting DDS to SQL DDL
- **[04-rpg-code-modernization.md](Walkthrough/04-rpg-code-modernization.md)** - Refactoring to free-format RPG
- **[05-feature-implementation.md](Walkthrough/05-feature-implementation.md)** - Adding new features with Bob
- **[06-unit-test-generation.md](Walkthrough/06-unit-test-generation.md)** - Generating unit tests
- **[07-final-exercise.md](Walkthrough/07-final-exercise.md)** - Comprehensive final exercise

**Supporting Images:** `Walkthrough/*.png` files provide visual guidance throughout the walkthrough.

### 2. **Demo Project** (`demo-project/` folder)
A self-contained, presentation-ready demo package for showcasing Bob's capabilities:

```
demo-project/
└── country/                       # Complete demo package
    ├── README.md                  # Detailed project documentation
    ├── docs/                      # Demo guides
    │   ├── DEMO_SCRIPT.md         # 20-30 min step-by-step demo
    │   └── SETUP_GUIDE.md         # Setup and troubleshooting
    ├── qddssrc/                   # DDS database files (legacy)
    │   ├── COUNTRY.PF             # Physical file
    │   └── COUNTR1.LF             # Logical file
    ├── qrpglesrc/                 # RPG source code (legacy)
    │   ├── CUS200.PGM.SQLRPGLE    # Subroutines and definitions module
    │   ├── COU300.RPGLE           # Service program
    │   └── COU301.RPGLE           # Interactive program
    ├── qdspfsrc/                  # Display files
    │   └── COU301D.DSPF           # Country selection screen
    └── qilesrvsrc/                # Service program bindings
        └── FCOUNTRY.BND           # Export definitions
```

---

## 🎯 How to Use This Repository

### For Learning (Walkthrough)

**Start here if you want to learn Bob's capabilities step-by-step:**

1. **Begin with the introduction**
   ```bash
   # Open the repository root in VS Code
   # Read Walkthrough/01-intro.md to get started
   ```

2. **Follow the numbered guides** (01 through 07)
   - Each guide builds on the previous one
   - Includes hands-on exercises with Bob
   - Contains screenshots and examples
   - Estimated time: 2-3 hours total

3. **Work through exercises**
   - Use Bob in different modes (Ask, Plan, Code)
   - Practice with real RPG code patterns
   - Learn modernization techniques
   - Build confidence with AI-assisted development

**Best for:**
- Developers new to Bob
- Teams learning IBM i modernization
- Self-paced learning
- Training workshops

### For Presenting (Demo Project)

**Use this for live demonstrations and presentations:**

1. **Navigate to the demo project**
   ```bash
   cd demo-project/country
   ```

2. **Prepare for your demo**
   - Read `demo-project/country/docs/SETUP_GUIDE.md`
   - Review `demo-project/country/docs/DEMO_SCRIPT.md`
   - Practice the demo flow (20-30 minutes)

3. **Present the demo**
   - Follow the step-by-step script
   - Show Bob's capabilities live
   - Emphasize business value
   - Answer questions with confidence

**Best for:**
- Executive presentations
- Customer demonstrations
- Conference talks
- Proof of concept sessions

---

## 🚀 Quick Start Guide

### Option A: Learning Path (Walkthrough)

```bash
# 1. Clone/open this repository
git clone <repository-url>
cd <repository-name>

# 2. Open in VS Code

# 3. Start with the introduction
# Open and read: Walkthrough/01-intro.md

# 4. Follow the numbered guides in order
# Work through exercises 01 → 07
```

### Option B: Demo Path (Presentation)

```bash
# 1. Navigate to demo project
cd demo-project/country

# 2. Open in VS Code

# 3. Read the setup guide
# Open: docs/SETUP_GUIDE.md

# 4. Follow the demo script
# Open: docs/DEMO_SCRIPT.md
```

---

## 📖 Walkthrough Overview

The walkthrough guides you through a complete IBM i modernization journey:

### Module 1: Introduction (Walkthrough/01-intro.md)
- Understanding Bob and its modes
- Lab structure and objectives
- Getting started with Bob

### Module 2: Project Documentation (Walkthrough/02-project-documentation.md)
- Analyzing existing RPG applications
- Generating architecture diagrams
- Creating comprehensive documentation

### Module 3: Database Modernization (Walkthrough/03-database-modernization.md)
- Converting DDS to SQL DDL
- Creating SQL views from logical files
- Updating RPG to use SQL access

### Module 4: RPG Code Modernization (Walkthrough/04-rpg-code-modernization.md)
- Converting fixed-format to free-format
- Improving variable names
- Converting subroutines to subprocedures

### Module 5: Feature Implementation (Walkthrough/05-feature-implementation.md)
- Adding new functionality with Bob
- Following modern development practices
- Integrating new features

### Module 6: Unit Test Generation (Walkthrough/06-unit-test-generation.md)
- Generating comprehensive test cases
- Testing modernized code
- Ensuring quality

### Module 7: Final Exercise (Walkthrough/07-final-exercise.md)
- Comprehensive hands-on project
- Applying all learned techniques
- Real-world scenario

---

## 🎬 Demo Project Overview

The `demo-project/` folder contains a **presentation-ready package** that demonstrates Bob's capabilities in a concise, impactful way.

### What Makes It Special

✅ **Self-Contained** - Everything needed for a complete demo
✅ **Realistic Code** - Actual legacy patterns IBM i developers recognize
✅ **Clear Progression** - Shows before/after transformations
✅ **Business Focused** - Emphasizes value, not just technical details
✅ **Human-in-the-Loop** - Demonstrates review and approval process

### Demo Capabilities Showcased

1. **Code Understanding** - Bob explains legacy RPG code
2. **Database Modernization** - DDS → SQL DDL conversion
3. **Code Refactoring** - Fixed-format → Free-format RPG
4. **SQL Integration** - CHAIN operations → Embedded SQL
5. **Documentation** - Comprehensive inline documentation
6. **Q&A** - Interactive exploration of RPG concepts

### Demo Duration

- **Quick Demo**: 15 minutes (core features only)
- **Standard Demo**: 20-30 minutes (recommended)
- **Extended Demo**: 45 minutes (with Q&A and exploration)

---

## 🎯 Choosing Your Path

### Use the Walkthrough When:
- ✅ Learning Bob for the first time
- ✅ Training a development team
- ✅ Building hands-on skills
- ✅ Understanding modernization techniques
- ✅ Working through exercises at your own pace

### Use the Demo Project When:
- ✅ Presenting to executives or stakeholders
- ✅ Demonstrating Bob's capabilities live
- ✅ Running proof of concept sessions
- ✅ Speaking at conferences or events
- ✅ Need a quick, impactful demonstration

### Use Both When:
- ✅ Running comprehensive training programs
- ✅ Onboarding new team members
- ✅ Evaluating Bob for your organization
- ✅ Building internal champions

---

## 💡 Key Concepts Covered

### Technical Skills
- Understanding legacy RPG patterns
- Database modernization (DDS to SQL)
- Code refactoring techniques
- Embedded SQL in RPG
- Free-format RPG syntax
- Service program design
- Unit testing approaches

### Bob Skills
- Using different Bob modes effectively
- Crafting effective prompts
- Reviewing and approving changes
- Iterating on AI suggestions
- Customizing Bob's behavior
- Integrating Bob into workflows

### Business Value
- Reducing technical debt
- Improving code maintainability
- Accelerating development
- Preserving knowledge
- Enabling modernization
- Supporting digital transformation

---

## 📋 Prerequisites

### Required
- **VS Code** (version 1.85 or later)
- **Bob Extension** for VS Code (installed and configured)
- **Basic RPG knowledge** (helpful but not required)

### Optional
- **IBM i system access** (for actual compilation)
- **Git** (for version control)
- **Code for IBM i extension** (for direct IBM i integration)

---

## 🤝 Support and Resources

### Documentation
- **Walkthrough Guides**: Numbered markdown files (01-07)
- **Demo Documentation**: `demo-project/country/docs/`
- **Bob Documentation**: https://bob.ibm.com/docs/ide
- **IBM i Resources**: [IBM i Documentation](https://www.ibm.com/docs/en/i)

### Getting Help
- Review the relevant guide or documentation
- Check troubleshooting sections
- Refer to Bob's official documentation
- Consult IBM i community resources

---

## 📊 Success Metrics

After completing the walkthrough or demo, you should be able to:

- ✅ Explain Bob's capabilities for IBM i modernization
- ✅ Use Bob effectively in different modes
- ✅ Modernize DDS to SQL DDL
- ✅ Refactor RPG to modern free-format
- ✅ Generate documentation and tests
- ✅ Articulate business value to stakeholders
- ✅ Integrate Bob into development workflows

---

## 🚀 Next Steps

### After the Walkthrough
1. Apply techniques to your own code
2. Share knowledge with your team
3. Identify modernization candidates
4. Plan pilot projects
5. Measure and communicate results

### After the Demo
1. Gather feedback from attendees
2. Schedule follow-up discussions
3. Plan proof of concept projects
4. Develop implementation roadmap
5. Build internal champions

---

## 📝 Version History

- **v1.0** (2024-01-15) - Initial release
  - Complete walkthrough materials (01-07)
  - Demo project with country management system
  - Comprehensive documentation

- **v2.0** (2026-12-20) - Updated for IBM Bob 2.3.0
  - Complete walkthrough materials (01-07)
  - Demo project with country management system
  - Comprehensive documentation
---

**Ready to modernize your IBM i applications with Bob? Choose your path and get started! 🚀**

- 📚 **Learning?** Start with [01-intro.md](Walkthrough/01-intro.md)
- 🎬 **Presenting?** Go to [demo-project/country/](demo-project/country/)