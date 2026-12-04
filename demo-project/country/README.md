# IBM i RPG Modernization Demo with Bob/Claude

A comprehensive demonstration project showcasing how Bob/Claude can help modernize legacy IBM i RPG applications through intelligent code analysis, refactoring, and documentation.

## 🎯 Purpose

This demo project provides a realistic IBM i application that demonstrates common legacy patterns and shows how Bob can help modernize them. It's designed for:

- **Live demonstrations** of Bob's capabilities with IBM i RPG code
- **Training sessions** for teams learning to use Bob for modernization
- **Proof of concept** evaluations for organizations considering Bob
- **Reference implementation** showing modernization best practices

## 📋 What's Included

### Sample Application: Country Management System

A typical IBM i application with intentional legacy patterns:

```
demo-project/
├── country/
│   ├── qddssrc/          # DDS database definitions (legacy)
│   │   ├── COUNTRY.PF    # Physical file for country data
│   │   └── COUNTR1.LF    # Logical file (sorted by name)
│   ├── qrpglesrc/        # RPG source code (legacy format)
│   │   ├── COU300.RPGLE  # Service program with country functions
│   │   └── COU301.RPGLE  # Interactive country selection program
│   ├── qdspfsrc/         # Display files
│   │   └── COU301D.DSPF  # Country selection screen
│   └── qilesrvsrc/       # Service program bindings
│       └── FCOUNTRY.BND  # Export definitions
└── docs/
    ├── DEMO_SCRIPT.md    # Complete demo walkthrough (20-30 min)
    └── SETUP_GUIDE.md    # Setup and preparation instructions
```

### Documentation

- **[DEMO_SCRIPT.md](docs/DEMO_SCRIPT.md)** - Step-by-step demo guide with talking points, prompts, and expected outcomes
- **[SETUP_GUIDE.md](docs/SETUP_GUIDE.md)** - Complete setup instructions and troubleshooting tips

## 🚀 Quick Start

### Prerequisites

- VS Code (1.85 or later)
- Bob Extension for VS Code (installed and configured)
- Git (optional, for cloning)

### Setup (5 minutes)

1. **Clone or download this project**
   ```bash
   git clone <repository-url>
   cd demo-project
   ```

2. **Open in VS Code**
   ```bash
   code .
   ```

3. **Verify Bob is active**
   - Open Bob panel in VS Code sidebar
   - Test with: "Hello, can you see the project files?"

4. **Review the demo script**
   - Open `docs/DEMO_SCRIPT.md`
   - Follow the step-by-step instructions

### Run the Demo (20-30 minutes)

Follow the comprehensive [DEMO_SCRIPT.md](docs/DEMO_SCRIPT.md) which covers:

1. **Code Understanding** - Let Bob explain the legacy RPG code
2. **Database Modernization** - Convert DDS to SQL DDL
3. **RPG Modernization** - Transform to free-format with SQL access
4. **Documentation** - Generate inline documentation
5. **Q&A Scenarios** - Interactive exploration

## 💡 What Bob Can Demonstrate

### 1. Code Analysis & Explanation
- Understand legacy RPG syntax and patterns
- Explain business logic in plain English
- Identify data access patterns and file operations
- Document code structure and relationships

### 2. Database Modernization
- Convert DDS physical files to SQL DDL tables
- Transform logical files to SQL views
- Add proper constraints and indexes
- Maintain backward compatibility

### 3. RPG Code Refactoring
- Convert fixed-format to free-format RPG
- Replace record-level access with embedded SQL
- Transform subroutines to subprocedures
- Improve variable naming and code structure

### 4. Documentation Generation
- Create comprehensive inline documentation
- Generate architecture diagrams
- Produce deployment guides
- Document modernization decisions

### 5. Code Quality Improvements
- Suggest better error handling
- Recommend performance optimizations
- Identify refactoring opportunities
- Apply modern best practices

## 🎓 Learning Objectives

After completing this demo, participants will understand:

- ✅ How Bob analyzes and understands legacy RPG code
- ✅ The process of modernizing DDS to SQL DDL
- ✅ Converting fixed-format to free-format RPG
- ✅ Replacing traditional file I/O with SQL
- ✅ The importance of human-in-the-loop review
- ✅ Business benefits of code modernization
- ✅ How to integrate Bob into development workflows

## 📊 Demo Flow Overview

```mermaid
graph TD
    A[Start: Legacy RPG Application] --> B[Code Understanding]
    B --> C[Database Modernization]
    C --> D[DDS → SQL DDL]
    D --> E[RPG Code Modernization]
    E --> F[Fixed → Free Format]
    F --> G[CHAIN → SQL]
    G --> H[Documentation & Cleanup]
    H --> I[Q&A and Exploration]
    I --> J[End: Modernized Application]
    
    style A fill:#f9f,stroke:#333,stroke-width:2px
    style J fill:#9f9,stroke:#333,stroke-width:2px
    style D fill:#ff9,stroke:#333,stroke-width:2px
    style F fill:#ff9,stroke:#333,stroke-width:2px
    style G fill:#ff9,stroke:#333,stroke-width:2px
```

## 🔑 Key Features of This Demo

### Realistic Legacy Patterns
- Traditional DDS database definitions
- Fixed-format RPG with column dependencies
- Record-level file access (CHAIN operations)
- Subroutines instead of subprocedures
- Minimal documentation
- Cryptic variable names

### Clear Modernization Path
- SQL DDL with proper constraints
- Free-format RPG (**free)
- Embedded SQL for data access
- Proper subprocedures with parameters
- Comprehensive inline documentation
- Meaningful variable names

### Human-in-the-Loop Emphasis
- Review and approval steps built into demo
- Shows Bob's reasoning and planning
- Demonstrates error correction
- Highlights the importance of human oversight

## 💼 Business Value

This demo helps communicate:

### Technical Benefits
- **Improved Maintainability** - Cleaner, documented code
- **Better Performance** - SQL Query Engine optimization
- **Easier Integration** - Standard SQL interfaces
- **Reduced Complexity** - Modern, readable syntax
- **Future-Proofing** - Alignment with IBM's direction

### Business Benefits
- **Faster Onboarding** - New developers understand code quickly
- **Reduced Technical Debt** - Systematic modernization approach
- **Knowledge Preservation** - Document tribal knowledge
- **Lower Maintenance Costs** - Easier to modify and extend
- **Competitive Advantage** - Modern technology stack

## 🛠️ Customization

### Adapting for Your Organization

You can customize this demo by:

1. **Adding Your Code Patterns**
   - Replace sample files with your actual legacy code
   - Maintain the same directory structure
   - Update demo script with your specific examples

2. **Focusing on Specific Areas**
   - Skip sections not relevant to your audience
   - Deep-dive into areas of most interest
   - Add custom Q&A scenarios

3. **Adjusting Technical Depth**
   - Simplify for executive audiences
   - Add technical details for developers
   - Include compilation steps for hands-on workshops

## 📚 Additional Resources

### Documentation
- [Bob Documentation](https://docs.bob.build)
- [IBM i RPG Reference](https://www.ibm.com/docs/en/i)
- [SQL on IBM i](https://www.ibm.com/docs/en/i/7.5?topic=services-sql)

### Sample Prompts for Further Exploration

Try these with Bob after the main demo:

```
Generate comprehensive unit tests for the country service program
```

```
Create a deployment guide with rollback procedures
```

```
Analyze performance differences between CHAIN and SQL SELECT
```

```
Suggest additional modernization opportunities in this codebase
```

```
Create an architecture diagram showing all component relationships
```

## 🤝 Contributing

Suggestions for improving this demo project are welcome! Consider:

- Additional legacy patterns to demonstrate
- More comprehensive sample code
- Alternative modernization approaches
- Better documentation or examples
- Troubleshooting scenarios

## 📝 Version History

- **v1.0** (2024-01-15) - Initial release
  - Basic country management application
  - Complete demo script and setup guide
  - DDS and fixed-format RPG examples

## 📞 Support

For questions or issues:

- **Demo Project**: [Your contact information]
- **Bob Extension**: https://support.bob.build
- **IBM i Community**: [Relevant forums/groups]

## ⚖️ License

[Specify your license here]

## 🙏 Acknowledgments

- IBM i development community
- Bob/Claude development team
- Contributors and testers

---

## 🎬 Ready to Start?

1. **Read**: [SETUP_GUIDE.md](docs/SETUP_GUIDE.md) for preparation
2. **Follow**: [DEMO_SCRIPT.md](docs/DEMO_SCRIPT.md) for the demo
3. **Explore**: Try your own prompts and scenarios
4. **Share**: Feedback and improvements welcome!

**Let's modernize some IBM i code! 🚀**

---

*This demo project is designed to showcase Bob's capabilities with IBM i RPG modernization. It represents common legacy patterns and demonstrates practical modernization approaches using AI-assisted development.*