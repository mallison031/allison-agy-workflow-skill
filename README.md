# allison-agy-workflow-skill

A portable Antigravity (AGY) skill package capturing a structured workflow for:
1. **Solving technical issues** (root-cause isolation, economical code reading, clean fixes, strict post-edit verification)
2. **Researching ideas** (parallel exploration, design/architecture benchmarking, option synthesis)
3. **Orchestrating installed skills** (routing domain work to specialized AGY skills instead of starting from scratch)

## Repository Layout

```text
allison-agy-workflow-skill/
├── README.md
├── .gitignore
├── scripts/
│   └── install.sh
└── skills/
    └── allison-workflow/
        ├── SKILL.md
        └── references/
            ├── issue-research-playbook.md
            └── skill-catalog.md
```

## Installation

### Global install (available across all workspaces)

Run the install script to symlink `allison-workflow` into `~/.gemini/skills/` and `~/.agents/skills/`:

```bash
./scripts/install.sh
```

Or copy/symlink manually:

```bash
ln -s "$(pwd)/skills/allison-workflow" "$HOME/.gemini/skills/allison-workflow"
```

### Project-local install

Copy `skills/allison-workflow` into `<your-repo>/.agents/skills/allison-workflow`.

## Updating the Workflow

Edit `skills/allison-workflow/SKILL.md` (core loop) or `skills/allison-workflow/references/` (playbooks & skill routing), then commit and push.
