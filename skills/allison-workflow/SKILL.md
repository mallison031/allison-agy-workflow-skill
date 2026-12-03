---
name: allison-workflow
description: >-
  Core Antigravity (AGY) operating workflow for solving technical issues,
  researching ideas, and routing work to installed skills for maximum
  productivity. Activate when starting a non-trivial engineering task,
  debugging an issue, researching product/design/architecture ideas, or
  deciding which installed skills and subagents to combine.
---

# Allison AGY Workflow

A repeatable loop for turning ambiguous requests into verified outcomes using
structured issue solving, targeted research, and installed AGY skills.

## 1. Triage & Skill Routing (Before Writing Code)

1. **Classify the request**:
   - **Bug / Issue** -> Follow *Issue-Solving Loop* below.
   - **Idea / Exploration / Build** -> Follow *Idea Research Loop* below.
   - **Multi-step / >=3 phases** -> Publish a live checklist with `update_steps`.
   - **Ambiguous scope or destructive/external action** -> Ask 1-3 focused questions with `ask_question` before acting.
2. **Route to installed skills first**:
   - Check [skill-catalog.md](./references/skill-catalog.md) and read the matching `SKILL.md` before hand-rolling UI, infra, database, video, or security work.

## 2. Issue-Solving Loop

See [issue-research-playbook.md](./references/issue-research-playbook.md) for the full checklist.

1. **Locate before reading**: Search with `rg -n` / `grep -rn` for exact symbols, error strings, and call sites. Read only the relevant line ranges.
2. **Reproduce & isolate**: Confirm the failing behavior (test, command, log) before editing. Identify root cause rather than patching symptoms.
3. **Plan & execute cleanly**:
   - Reuse existing helpers/patterns; avoid duplicating logic.
   - Keep changes local to the task and preserve unrelated comments/docstrings.
4. **Verify after final edit**: Run the relevant test/build/lint command *after* the last edit and observe the full output.
5. **Report accurately**: State only file paths, symbol names, behaviors, and test results directly observed in this session.

## 3. Idea Research Loop

1. **Define the question**: Clarify constraints (stack, target users, timeline, non-goals).
2. **Fan out research**:
   - Codebase / local context -> `research` subagent (read-only) or targeted `rg`.
   - External patterns / docs -> `search_web`.
   - UI / Brand / Motion inspiration -> Consult installed gallery skills (`landbook`, `godly-website`, `recent-design`, `mobbin-ui-research`, `21st-ui-explore`, `uncut-wtf`).
   - Many independent slices -> `run_workflow` or parallel `invoke_subagent` calls.
3. **Synthesize**: Present 2-3 concrete options with trade-offs and a clear recommendation before implementing.

## 4. Productivity & Delegation Rules

- **Parallelize independent reads/searches** in the same turn.
- **Delegate heavy exploration** to `research` subagent to keep the main context window clean.
- **No polling**: Wait reactively for background tasks and subagents.
- **Verify end-to-end**: Never claim a repo, deploy, or test is working without checking the final state.
