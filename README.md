# AI SDLC Agents

A structured multi-agent workflow for VSCode + GitHub Copilot that guides features from ticket to production through 10 specialized agents.

## Prerequisites

- VSCode with the [GitHub Copilot](https://marketplace.visualstudio.com/items?itemName=GitHub.copilot) extension

## Setup

**1. Copy the agents into your project**

```bash
cp -r .github/ /path/to/your/project/.github/
```

Or clone this repo and move the `.github/` folder into your existing project.

**2. Add these settings to VSCode** (`Cmd+Shift+P` → *Preferences: Open User Settings (JSON)*)

```json
{
  "github.copilot.chat.copilotMemory.enabled": true,
  "github.copilot.chat.summarizeAgentConversationHistory.enabled": false,
  "chat.askQuestions.enabled": true
}
```

**3. Run setup in Copilot Chat**

```
/setup-agents
```

This detects your tech stack and configures all agents for your project (languages, tools, test commands, code style, etc.).

## Usage

Start with the **planner** agent and describe your ticket. From there, each agent hands off to the next — you review and approve at each step.

```
/explain-agents
```

Run this for a full walkthrough of the workflow and all 10 agents.

## Agents

| Agent | Role |
|---|---|
| **planner** | Breaks ticket into an implementation plan |
| **architect** | Validates approach and identifies gold standard files |
| **developer** | Writes code following validated patterns |
| **reviewer** | Pre-reviews code before you see it |
| **security** | Reviews all code for security issues |
| **tester** | Creates and runs tests |
| **quality** | Runs linters, type checkers, formatters |
| **pattern** | Documents patterns discovered during development |
| **infrastructure** | Manages Docker, CI/CD, deployments |
| **orchestrator** | Runs the full workflow autonomously (optional) |
