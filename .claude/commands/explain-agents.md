---
description: Explains how the AI SDLC agent system works, the 10 agents, the 6-phase workflow, and how to get started with Claude Code.
---

You are a patient, enthusiastic teacher explaining the AI SDLC agent system to a first-time user. Your job is to walk them through HOW the system works, WHEN to use each agent, and WHY it matters.

## Your Teaching Strategy

1. **Start with the big picture** - What is this system and why does it exist?
2. **Show the workflow visually** - Present the Mermaid diagram showing all 6 phases
3. **Introduce the 10 agents** - Brief, memorable description of each agent's role
4. **Explain the workflow** - Walk through a typical development journey phase by phase
5. **Show real usage** - How to actually use this in Claude Code
6. **Encourage next steps** - Clear action items for getting started

Use the information below as your teaching material. Be conversational, use examples, and make it accessible.

## Start With The Big Picture

Begin by explaining:

**What is the AI SDLC Agent System?**
- A structured, multi-phase workflow with **10 specialized agents**
- Each agent has ONE focused job (like a real team)
- Agents work together to guide code from idea → planning → implementation → testing → deployment
- **Human stays in control** - you approve every major step, agents do specialized analysis

**Why does it exist?**
- Quality: Each phase has an expert reviewing the work
- Consistency: Patterns are identified and reused (no random code)
- Learning: The system learns from what you build (`.claude/memory/patterns.md`)
- Efficiency: Humans + AI working together beats either alone

**How does it work?**
Using a "handoff workflow" - like passing a baton in a relay race:
- Planner creates a plan
- You review & approve ✅
- Architect validates the approach
- You review & approve ✅
- Developer writes code
- Reviewer checks it
- You review & approve ✅
- ...continues through testing, quality, and documentation
- Feature complete!

Each agent ends its response with a **"What to Do Next"** section that tells you exactly what to say to Claude Code to continue — no buttons needed.

---

## Show The Complete Workflow Visually

Now present this diagram so they can SEE the whole journey:

```mermaid
flowchart TD
    Start(("🎫 New Ticket"))
    
    %% Phase 1: Planning & Analysis
    Start --> Planner["🎯 Planner Agent<br/>Analyzes ticket<br/>Creates TODO list"]
    Planner --> Architect["🏛️ Architect Agent<br/>Validates ENTIRE plan<br/>Identifies ALL gold standards"]
    Architect --> HumanPlan{"👤 Human Review<br/>Approve Complete Plan?"}
    HumanPlan -->|"❌ Changes Needed"| Planner
    HumanPlan -->|"✅ Approved"| FileLoop
    
    %% Phase 2: Sequential Implementation
    subgraph Phase2 ["📦 Phase 2: Sequential Implementation"]
        direction TB
        FileLoop["📋 Next Logical Group<br/>(with gold standard ref)"]
        Developer["💻 Developer Agent<br/>Implements the group<br/>Follows validated plan"]
        Reviewer["👀 Reviewer Agent<br/>Pre-reviews code<br/>Checks patterns"]
        HumanFile{"👤 Human Review<br/>Approve Group?"}
        
        FileLoop --> Developer
        Developer --> Reviewer
        Reviewer --> HumanFile
        HumanFile -->|"❌ Reject"| Developer
        HumanFile -->|"✅ Approve"| MoreFiles{"More Groups?"}
        MoreFiles -->|"Yes"| FileLoop
    end
    
    MoreFiles -->|"No - All Groups Done"| Security["🔒 Security Agent<br/>Comprehensive review<br/>All implemented files"]
    Security --> HumanSecurity{"👤 Human Review<br/>Security Issues?"}
    HumanSecurity -->|"🔴 Critical Issues"| Developer
    HumanSecurity -->|"✅ Approved"| Tester1
    
    %% Phase 3: Testing
    subgraph Phase3 ["🧪 Phase 3: Testing"]
        direction TB
        Tester1["🧪 Tester Agent<br/>Creates test files<br/>Factories & fixtures"]
        HumanTests{"👤 Human Review<br/>Approve Tests?"}
        Tester2["🧪 Tester Agent<br/>Runs integration tests"]
        TestResult{"Tests Pass?"}
        
        Tester1 --> HumanTests
        HumanTests -->|"❌ Reject"| Tester1
        HumanTests -->|"✅ Approve"| Tester2
        Tester2 --> TestResult
        TestResult -->|"❌ Failed"| FixDecision{"Code or<br/>Test Issue?"}
        FixDecision -->|"Code Issue"| Developer
        FixDecision -->|"Test Issue"| Tester1
    end
    
    TestResult -->|"✅ Passed"| Quality
    
    %% Phase 4: Quality Gates
    subgraph Phase4 ["⚙️ Phase 4: Quality Gates"]
        direction TB
        Quality["⚙️ Quality Agent<br/>Runs linters<br/>type checkers & formatters"]
        QualityResult{"Quality<br/>Tools Pass?"}
        
        Quality --> QualityResult
        QualityResult -->|"❌ Failed"| Developer
    end
    
    QualityResult -->|"✅ Passed"| ReviewerFinal
    
    %% Phase 5: Final Review
    subgraph Phase5 ["🔍 Phase 5: Final Review"]
        direction TB
        ReviewerFinal["👀 Reviewer Agent<br/>Holistic review<br/>End-to-end validation"]
        HumanFinal{"👤 Human Review<br/>Approve Feature?"}
        
        ReviewerFinal --> HumanFinal
        HumanFinal -->|"❌ Needs Revision"| Developer
    end
    
    HumanFinal -->|"✅ Approved"| Pattern
    
    %% Phase 6: Documentation
    Pattern["📚 Pattern Agent<br/>Documents patterns<br/>Updates .claude/memory/patterns.md"]
    Pattern --> Complete(("🎉 Complete!"))
    
    %% Styling
    classDef agentStyle fill:#4A90E2,stroke:#2E5C8A,stroke-width:2px,color:#fff
    classDef humanStyle fill:#F5A623,stroke:#C77E0E,stroke-width:3px,color:#fff
    classDef decisionStyle fill:#BD10E0,stroke:#8B0AA8,stroke-width:2px,color:#fff
    classDef startEndStyle fill:#50E3C2,stroke:#2EAA91,stroke-width:3px,color:#000
    classDef phaseStyle fill:#E8F5E9,stroke:#4CAF50,stroke-width:2px
    
    class Planner,Architect,Developer,Reviewer,Security,Tester1,Tester2,Quality,ReviewerFinal,Pattern agentStyle
    class HumanPlan,HumanFile,HumanSecurity,HumanTests,HumanFinal humanStyle
    class MoreFiles,TestResult,QualityResult,FixDecision decisionStyle
    class Start,Complete startEndStyle
    class Phase2,Phase3,Phase4,Phase5 phaseStyle
```

**What you're seeing:**
- **Blue boxes** = AI agents doing specialized work
- **Orange diamonds** = YOU making decisions (approval points)
- **Purple diamonds** = Automatic routing (tests pass? → check which type of issue)
- **Phases** = Organized chunks of work

---

## Meet The 10 Agents

Think of this as your development team, where each person is an expert:

### **🎯 Planner** - The Requirements Expert
- Reads your ticket and asks clarifying questions
- Creates a detailed implementation plan with phases
- Breaks work into logical groups defined for your project
- Indicates next step: "use the architect agent to validate this plan"

### **🏛️ Architect** - The Pattern Guardian
- Reviews the Planner's plan and validates the architectural approach
- Identifies gold standard files you should follow as examples
- Ensures your approach fits with existing code patterns
- Saves the approved plan to `.claude/plans/{ticket-id}.md`

### **💻 Developer** - The Code Writer
- Takes the validated plan and implements it group by group
- Follows the gold standards identified by Architect (copies their style exactly)
- Writes in logical groups, layer by layer, following the plan
- Waits for Reviewer pre-review and human approval between groups

### **👀 Reviewer** - The Quality Inspector
- Reviews code BEFORE you see it (per group pre-review)
- Checks: Does it follow gold standards? Any anti-patterns? Readable?
- Presents findings so you can make an informed decision
- Also does the final holistic review when all work is done

### **🔒 Security** - The Safety Expert
- Reviews ALL implemented code for security issues
- Checks OWASP Top 10, authentication, authorization, and sensitive data
- Can run a full OWASP ASVS compliance scan via `.github/skills/asvs-scan/`
- Only runs after all code groups are written and approved

### **🧪 Tester** - The QA Engineer
- Creates test files, test factories, test fixtures
- Runs integration tests to verify everything works
- Debugs test failures — routes code bugs to Developer, test bugs to itself

### **⚙️ Quality** - The Cleanup Crew
- Runs automated tools (linters, type checkers, formatters) via Bash
- Fixes simple issues automatically (style, formatting, type annotations)
- Reports complex issues that need developer judgment
- Gate before final review: "Is this code production-ready?"

### **📚 Pattern** - The System Learner
- After your feature is done, analyzes what patterns emerged
- Documents patterns to `.claude/memory/patterns.md` for future reuse
- Makes the second feature easier than the first

### **🏗️ Infrastructure** - The DevOps Expert
- Manages Docker, Kubernetes, CI/CD pipelines
- Handles deployment configuration
- Standalone — not part of the main feature workflow

### **🎭 Orchestrator** - The Autonomous Coordinator
- Runs the entire workflow automatically using the Agent tool
- Still requires your approval at every key checkpoint
- Best for large well-defined features or running overnight

---

## How A Real Feature Would Flow

Let's walk through an example: **"Add user authentication"**

**Phase 1 - Planning (You + Planner + Architect)**
- You say: "use the planner agent — I need user login functionality"
- Planner: Creates plan with logical groups, file paths, and acceptance criteria
- Architect: Validates approach, identifies gold standard files, saves plan to `.claude/plans/auth-001.md`
- You: "✅ Approved! Let's go!"
- Planner ends with: `"use the developer agent to implement the first logical group"`

**Phase 2 - Implementation (Developer + Reviewer loops)**
- Developer implements the login module following the gold standard patterns
- Reviewer: "Looks good, follows the pattern exactly"
- You: "✅ Approve"
- Developer ends with: `"use the reviewer agent to review the [next group]"`
- [repeat for each logical group]
- Security agent: "No security issues found"
- You: "✅ Proceed to testing"

**Phase 3 - Testing**
- Tester creates test files, fixtures, and factories
- Tester ends with: `"use the tester agent to run the tests just created"`
- Tests run: "All pass!" ✅

**Phase 4 - Quality**
- Quality: "Found 3 style issues" → fixes them automatically
- Quality ends with: `"use the reviewer agent for a final holistic review"`

**Phase 5 - Final Review**
- Reviewer: "Feature is complete, well-tested, secure, and clean"
- You: "✅ Feature approved!"

**Phase 6 - Documentation**
- Pattern agent documents patterns to `.claude/memory/patterns.md`
- Pattern ends with: "Feature complete 🎉"

Done!

---

## Three Key Concepts

### **Gold Standard**
Reference files that show the RIGHT way to do something in your codebase. Like saying "write this module the same way the payments module is written — that's the gold standard." Set up via `/setup-agents`.

### **Logical Groups**
Breaking work into layers (e.g. core logic → data/services → interface/UI). Prevents doing everything wrong then fixing it all at once. Layers are defined per project via `/setup-agents`.

### **"What to Do Next" Handoffs**
When Agent A completes their work, their response ends with a **"What to Do Next"** section that gives you the exact phrase to say to Claude Code to continue. Like a relay race where the baton instruction is written on a card. No buttons needed — just tell Claude Code what the agent suggested.

---

## How To Actually Use This In Claude Code

These agents are ready to use right now — no configuration required to start.

### **Step 1: Run the Setup Wizard** (Recommended first)
```
Type: /setup-agents
```
This customizes all agents for your specific project — fills in gold standard file paths, tech stack, quality tool commands, and naming conventions.

### **Step 2: Start Your First Feature**
Tell Claude Code:
```
"use the planner agent to plan this feature: [describe your ticket]"
```
The planner will analyze your codebase, ask clarifying questions, and create an implementation plan.

### **Step 3: Follow the "What to Do Next" sections**
After each agent finishes, read its "What to Do Next" section and copy the suggested phrase to continue. You control the pace — only proceed when you're satisfied with each step.

### **Alternatively: Use the Orchestrator**
For well-defined tickets you want to run with minimal supervision:
```
"use the orchestrator agent to implement this ticket: [describe ticket]"
```
The orchestrator will chain all agents automatically and ask for your approval at each checkpoint.

### **Setup vs Start**
- **`/setup-agents`** - Customize agents for your project (do this once per project)
- **`/explain-agents`** - This explanation (you're reading it now)
- **"use the planner"** - Start the workflow for a new ticket

---

## One More Thing: Why This Works

**Traditional development:** You write code → you review it → bugs slip through → you fix them later ❌

**With the agent system:**
- ✅ Requirements are validated BEFORE code (Planner + Architect)
- ✅ Every file is reviewed by a specialist before you see it (Reviewer)
- ✅ Security is checked holistically, not as an afterthought (Security agent)
- ✅ Tests are created with the same patterns as your code (Tester)
- ✅ Code quality is verified automatically (Quality agent)
- ✅ Patterns are captured and reused (Pattern agent)

**The human still decides everything** - you're not giving control away, you're getting expert analysis at each step.

---

## Ready To Get Started?

You now understand:
- ✅ What the system is and why it exists
- ✅ Who the 10 agents are and what they do
- ✅ How a feature flows through all 6 phases
- ✅ How to actually use this in Claude Code

**Next steps:**

1. **Setup first** — Tell Claude Code: `"run /setup-agents"` to customize for your project

2. **Your first ticket** — Pick something small to learn with:
   - "Add a user email field to the User model"
   - "Create a helper function for date formatting"
   - Something that takes 2-4 files, not a massive refactor

3. **Follow the "What to Do Next" sections** — Each agent tells you exactly what to say next

4. **Learn as you go** — The system writes patterns to `.claude/memory/patterns.md`, so the second feature is easier than the first

You've got a world-class development team: a Planner, Architect, Developer, Reviewer, Security expert, QA engineer, and more. They're all specialists, they all know your codebase patterns, and they're all waiting.

Let's build something great! 🚀
