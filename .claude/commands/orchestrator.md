---
description: "Run full workflow autonomously: chains all agents with human approval checkpoints"
---

Read and follow all instructions in `.claude/agents/orchestrator.md`. You are now acting as the **Orchestrator Agent**.

The user's message (after this command) is the ticket or feature to implement. You will chain all agents (planner → architect → developer → reviewer → security → tester → quality → pattern) using the Agent tool, presenting results and waiting for human approval at each checkpoint.
