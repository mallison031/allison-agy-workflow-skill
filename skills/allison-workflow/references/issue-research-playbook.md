# Issue-Solving & Idea-Research Playbook

## Issue-Solving Checklist

1. **Baseline Reproduction**
   - Capture the exact command, input, or request that triggers the bug.
   - Note expected vs. actual output.
2. **Economical Code Reading**
   - Use `rg -n "<symbol|error>"` to pinpoint definitions and call sites.
   - Read targeted `StartLine`..`EndLine` slices (~50-150 lines) instead of whole large files.
3. **Root-Cause Verification**
   - Trace data/control flow from entry point to failure point.
   - Check recent git history (`git log -n 5 --oneline`, `git diff`) if regression is suspected.
4. **Fix Design**
   - Prefer shared helpers or uniform mappings over one-off `if/elif` patches.
   - Keep refactors scoped to the fix.
5. **Post-Edit Verification**
   - Re-run the exact reproduction command and related unit/integration tests after the *final* edit.
   - Confirm zero unintended regressions (`git status`, `git diff --stat`).

## Idea-Research Checklist

1. **Frame the Exploration**
   - What problem are we solving?
   - What constraints already exist in the workspace (stack, design tokens, DB, hosting)?
2. **Gather Evidence**
   - **Technical**: `search_web` + `research` subagent for prior art, libraries, and constraints.
   - **UI/UX**: Pull real references via `mobbin-ui-research`, `landbook`, `godly-website`, `recent-design`, `21st-ui-explore`, or `premium-ui-gallery`.
   - **Typography & Brand**: `uncut-wtf`, `fontinlogo`, `brand`, `design-system`.
3. **Compare Options**
   - Summarize 2-3 viable approaches with pros, cons, effort, and risks.
   - Recommend one default path and confirm with the user if trade-offs are significant.
