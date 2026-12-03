<p align="center">
  <img src="assets/pfp.jpg" alt="allison-agy-workflow-skill" width="140" />
</p>

# allison-agy-workflow-skill

A production-ready Antigravity (AGY) skill package and operator handbook built around a disciplined engineering workflow:

1. **Structured Issue Solving** — Locate before reading, reproduce and isolate root causes, apply minimal non-duplicative fixes, and verify against real test/build output after the final edit.
2. **Evidence-Based Idea Research** — Fan out discovery across codebase context, web documentation, and curated design galleries, then synthesize concrete options with trade-offs before building.
3. **Skill & CLI Orchestration** — Route domain work to specialized installed AGY skills and pair them with `agy` CLI features and slash commands (`/goal`, `/plan`, `/learn`, `/boost`, `/swarm`, etc.) for maximum leverage.

---

## Table of Contents

- [Repository Layout](#repository-layout)
- [Installation](#installation)
- [How `allison-workflow` Works](#how-allison-workflow-works)
- [Mastering the Antigravity CLI (`agy`)](#mastering-the-antigravity-cli-agy)
  - [Interactive Slash Commands](#interactive-slash-commands)
  - [Recommended Command Combinations](#recommended-command-combinations)
  - [Essential CLI Flags & Subcommands](#essential-cli-flags--subcommands)
  - [Configuration & Customization Precedence](#configuration--customization-precedence)
- [Installed Skills Reference](#installed-skills-reference)

---

## Repository Layout

```text
allison-agy-workflow-skill/
├── README.md
├── .gitignore
├── assets/
│   └── pfp.jpg
├── scripts/
│   └── install.sh
└── skills/
    └── allison-workflow/
        ├── SKILL.md
        └── references/
            ├── issue-research-playbook.md
            └── skill-catalog.md
```

---

## Installation

Anyone using Antigravity (`agy`) can install `allison-workflow` globally or per repository.

### Option 1: Install via Skills CLI (Recommended)

```bash
npx skills add mallison031/allison-agy-workflow-skill
```

### Option 2: Clone & Global Symlink (Available Across All Workspaces)

```bash
git clone https://github.com/mallison031/allison-agy-workflow-skill.git
cd allison-agy-workflow-skill
./scripts/install.sh
```

This symlinks `skills/allison-workflow` into both `~/.gemini/skills/allison-workflow` and `~/.agents/skills/allison-workflow`.

### Option 3: Project-Local Install (Team / Repo-Scoped)

Copy `skills/allison-workflow` into `<your-repo>/.agents/skills/allison-workflow` and commit it to version control so every contributor on the repository automatically inherits the workflow.

### Verify Installation

Start an `agy` session and confirm `allison-workflow` appears in your available skills, or ask the agent to activate `allison-workflow`.

### Updating the Workflow

Edit [SKILL.md](skills/allison-workflow/SKILL.md) (core operating loop) or [references/](skills/allison-workflow/references/) (playbooks and skill routing), then commit and push.

---

## How `allison-workflow` Works

1. **Triage & Route First**: Every non-trivial request is classified as either a **Bug/Issue** or an **Idea/Exploration/Build**. Before writing bespoke code, the agent checks [skill-catalog.md](skills/allison-workflow/references/skill-catalog.md) and loads any matching domain skill.
2. **Economical Code Reading**: Instead of dumping whole files into context, the agent searches for exact symbols/errors (`rg -n`), reads targeted line ranges, and delegates broad exploration to a read-only `research` subagent.
3. **Strict Verification**: Fixes are only reported as passing after running the relevant tests, linters, or build commands *after the final edit* and observing the real output.
4. **Honest Reporting**: Only directly observed file paths, symbol names, behaviors, and command outputs are reported.

---

## Mastering the Antigravity CLI (`agy`)

The Antigravity CLI (`agy`) is a terminal-first interface for fast, scriptable, and interactive agent workflows. Knowing *which* slash command or CLI flag to reach for turns multi-hour tasks into predictable runs.

### Interactive Slash Commands

Type `/` inside an interactive `agy` session to invoke specialized modes and workflows:

| Command | What It Does | When to Use It |
| :--- | :--- | :--- |
| **`/goal`** | Puts the agent into an extra-thorough, persistent execution mode where it keeps working until the stated objective is completely achieved and verified. | Long-running tasks (e.g., overnight migrations, full feature builds, multi-file refactors) where you do not want the agent to stop halfway. |
| **`/learn`** | Captures a correction, project convention, or complex setup you just solved and persists it as durable guidance for future sessions. | Right after you correct the agent's behavior, finish a tricky environment setup, or establish a pattern you never want to re-explain. |
| **`/plan`** | Forces structured, step-by-step architectural and implementation planning before any code is modified. | Complex tasks with multiple moving parts, database migrations, or cross-cutting changes where jumping straight into edits is risky. |
| **`/grill-me`** | Runs an interactive requirements and design interview, asking targeted questions to surface edge cases and resolve design decisions upfront. | When an idea is still fuzzy, or before building a new product/feature where alignment on trade-offs saves rework. |
| **`/boost`** | Activates deep reasoning, strategic planning, multiple perspectives, and rigorous verification. | High-stakes engineering problems, subtle concurrency/architecture bugs, or deep technical research. |
| **`/teamwork`** | Spawns and coordinates a team of autonomous agents working together on a large objective. | Large multi-module projects that benefit from parallel ownership (e.g., backend + frontend + tests). |
| **`/swarm`** | Runs multiple parallel agents collaborating on a shared message board with live status and overview tracking. | Work that cleanly shards into independent slices or needs a separate verifier/reviewer pass. |
| **`/schedule`** | Schedules a one-time reminder/timer or a recurring cron-based instruction. | Polling, periodic checks, or delayed follow-ups without manual babysitting. |
| **`/automation`** | Interactive builder for creating persistent background scheduled automations (e.g., daily summaries, weekly reports). | Standing recurring tasks you want Antigravity to run automatically on a schedule. |
| **`/browser`** | Engages browser automation for live web browsing, searching, and interacting with web apps. | Testing local UI, inspecting live reference sites, or verifying rendered behavior in a real browser. |
| **`/compact`** | Summarizes and compresses the current conversation history to free up context window space without losing key decisions. | Long sessions that are starting to accumulate tool logs and file reads, before moving to the next phase. |
| **`/plugin`** | Opens plugin management to install, enable, disable, or create namespaced bundles of skills, rules, and MCP servers. | Packaging or toggling a cohesive set of customizations as a single unit. |
| **`/help`** | Lists all available slash commands and shortcuts in the current CLI session. | Quick discovery of built-in and custom commands. |
| **`/exit`** / **`/quit`** | Cleanly exits the `agy` CLI session (or press `Ctrl+D` twice). | Ending a terminal session. |

### Recommended Command Combinations

- **New Feature from Scratch**: `/grill-me` (align on specs) -> `/plan` (lock the architecture) -> `/goal` (execute end-to-end) -> `/learn` (save new conventions).
- **Hard Production Bug**: `/boost` (deep root-cause analysis) -> fix & verify -> `/learn` (prevent recurrence).
- **Large Multi-File Initiative**: `/plan` -> `/teamwork` or `/swarm` -> `/compact` between milestones.
- **UI & Frontend Build**: `/browser` + `design-taste-frontend` / `21st-ui-build` -> visual inspection loop.

### Essential CLI Flags & Subcommands

Run `agy --help` for the full reference. The most high-leverage flags and subcommands in daily engineering work are:

#### Session & Execution Flags

```bash
# Continue your most recent conversation
agy -c

# Resume a specific conversation by ID
agy --resume <conversation-id>

# Run a single non-interactive prompt and print the result (great for scripts/CI)
agy -p "Summarize failing tests in ./logs" --output-format json

# Start with an initial prompt and stay in interactive mode
agy -i "Audit auth middleware for edge cases"

# Control agent autonomy mode (accept-edits | auto | plan)
agy --mode plan

# Set reasoning effort for the session (low | medium | high | xhigh | max)
agy --effort high

# Add extra workspace directories and isolate terminal commands in a sandbox
agy --add-dir ../shared-lib --sandbox
```

#### Useful Subcommands

| Subcommand | Purpose |
| :--- | :--- |
| **`agy mcp`** | Manage MCP servers (`add`, `remove`, `list`, `enable`, `disable`). |
| **`agy plugin`** | Manage plugins (`install`, `uninstall`, `list`, `enable`, `disable`). |
| **`agy conversations`** | List, clean, or compact saved local conversations. |
| **`agy models`** | List available models for `--model`. |
| **`agy usage`** | Check account quota usage. |
| **`agy remote-control`** | Start, inspect, or stop the remote-control background daemon. |
| **`agy update`** | Update the `agy` CLI to the latest release. |

### Configuration & Customization Precedence

- **CLI Settings**: Stored in `~/.gemini/antigravity-cli/settings.json`.
- **Discovery Priority (highest to lowest)**:
  1. **Workspace Project** (`.agents/`, `GEMINI.md`, `AGENTS.md` walking up from CWD to repo root)
  2. **Declared Workspace Configs** (`skills.json`, `plugins.json`)
  3. **Global Discovery** (`~/.gemini/config/`, `~/.gemini/skills/`)
  4. **Built-in Customizations** (bundled Antigravity skills)
  5. **Global Declared Configs**

---

## Installed Skills Reference

Below is a detailed reference of all skills installed in this AGY environment (user-installed skills and built-in Antigravity skills) so any agent or teammate knows exactly what each skill does and when to activate it.

### 1. Workflow & AGY Platform

| Skill | Description |
| :--- | :--- |
| **`allison-workflow`** | Core Antigravity operating workflow for solving technical issues, researching product/design/architecture ideas, and routing work to installed skills for maximum productivity. |
| **`agy-customizations`** | Comprehensive guide to the Antigravity Customization System: explains how skills, rules (`GEMINI.md`, `AGENTS.md`), plugins, hooks, and MCP servers are discovered, prioritized, and loaded. |
| **`antigravity_guide`** | Quick reference and sitemap for Google Antigravity (`agy` CLI, Antigravity IDE, Python SDK, slash commands, keybindings, and customizations). |
| **`run-workflow`** | Guide for writing and running dynamic Python workflow scripts via `run_workflow` that orchestrate many agents (`agent`, `parallel`, `pipeline`, `phase`) for fan-out/fan-in tasks. |
| **`native_swarm` (`swarm`)** | Coordinates multiple parallel agents collaborating on a shared message board when a task splits into independent workstreams or needs independent review. |
| **`swarm_pane`** | Coordinator-only helper for writing Overview metadata (`view.json` goals, work groups, and screenshot timeline) in an active `/swarm` session. |
| **`swarm_monitor`** | Monitor-worker-only helper that periodically checks whether an active swarm has stalled and nudges the member who can unstick it. |
| **`swarm_narrator`** | Narrator-worker-only helper that watches the swarm board and keeps the Overview facts current. |
| **`conversations`** | Programmatically manages local Antigravity conversations over HTTP+JSON (create, list, read state, rename, archive, pin, star, tag, group, or delete). |
| **`automation`** | Interactive guide to design and create scheduled background automations (`/automation`) using recurring cron schedules. |
| **`plugin`** | Manages and creates Antigravity plugins—namespaced bundles of skills, agents, rules, MCP servers, and hooks that install and toggle as a single unit. |
| **`mcp-app-development`** | Builds, packages, themes, and debugs MCP Apps for Antigravity whose tool results render as interactive UI in chat, the side pane, or full-page views. |
| **`generative_ui`** | Renders rich interactive HTML widgets inline in chat or as standalone artifacts for diagrams, data visualizations, interactive controls, and walkthroughs. |
| **`ui-plugin-navigation`** | Discovers running UI plugin panels relevant to the current task and surfaces a one-click pill in chat to toggle them in the side pane. |
| **`migrate-agent-settings`** | Migrates MCP servers, skills, slash commands, subagents, and instruction files from Claude Code, Codex, Cursor, or Gemini CLI into a reversible Antigravity plugin. |
| **`migrate-workflows`** | Scans and migrates legacy `.agents/workflows/*.md` files into modern `SKILL.md` skills and archives the old workflow files. |
| **`permissioned-github`** | Authoritative guidelines for using `gh` CLI and `git` in Antigravity and requesting user permissions when environment restrictions block an action. |

### 2. UI Exploration, Inspiration & Research

| Skill | Description |
| :--- | :--- |
| **`21st-ui-explore`** | Explores and compares multiple meaningfully different UI directions grounded in the current project's design system and 21st.dev inspiration before committing to one. |
| **`landbook`** | Pulls live, human-curated website design references from Landbook (`land-book.com`) as inspectable images for SaaS, portfolio, ecommerce, and section-level direction. |
| **`landdding`** | Curated inspiration from Landdding (`landdding.com`) covering SaaS/Webflow/Framer landing page layouts, templates, heroes, pricing, feature breakdowns, and footers. |
| **`godly-website`** | Curated award-winning website inspiration from Godly (`godly.website` / `recent.design`), focusing on bold typography, cinematic motion, dark-mode refinement, and editorial layouts. |
| **`recent-design`** | Pulls live curated web design inspiration, interaction recordings, and color palettes from `recent.design` and Godly to study how top sites solve layout and motion challenges. |
| **`premium-ui-gallery`** | Knowledge base and routing table across 10 curated galleries (`curated.design`, `landing.love`, `saaspo`, `navbar.gallery`, `cta.gallery`, `mobbin`, `rebrand.gallery`, `hugeicons`, `component.gallery`, `recent.design`) plus 2D/3D motion patterns. |
| **`mobbin-ui-research`** | Conducts structured UI/UX research via the Mobbin MCP server—screen references, product flows, competitive audits, onboarding/checkout patterns, and PRD-driven component research. |
| **`best-practices`** | Entry-point guide explaining what Mobbin can and cannot do and how the Mobbin skills (`mobbin-ui-research`, `search`, `redesign-screen`, `plain-writing`) work together. |
| **`search`** | Optimizes Mobbin MCP queries (`search_screens`, `search_flows`, `search_sections`) with effective query formulation, modes, and pagination. |
| **`redesign-screen`** | Redesigns an existing screen, screenshot, or component using real-world patterns from Mobbin while preserving the project's own design system, producing before/after visuals and a report. |

### 3. Frontend Engineering, Components & Styling

| Skill | Description |
| :--- | :--- |
| **`21st-ui-build`** | Builds or substantially updates production UI using the project's existing design context, components, and grounded 21st.dev inspiration. |
| **`21st-ui-review`** | Audits existing UI against the project's design context, accessibility expectations, responsive behavior, and interaction quality, fixing high-confidence visual defects. |
| **`21st-ai`** | Generates, previews, iterates on, and pulls UI drafts from the terminal using the `@21st-dev/cli` (`21st` CLI). |
| **`21st-cli-use`** | Searches, installs, and pulls React/shadcn components, themes, and templates from the 21st.dev catalog via the `21st` CLI (auto-relevant when `components.json` is present). |
| **`21st-design-sync`** | Reads the current project's shadcn/Tailwind CSS variables and color tokens and publishes them to 21st.dev as a shareable theme (`21st publish-theme`). |
| **`21st-registry`** | Publishes and manages reusable React components, CSS themes, templates, interactive demos, and public profile bento boards on 21st.dev. |
| **`anti-ai-frontend-ui`** | Enforces non-generic, human-crafted frontend UI across any stack—preserving exact brand tokens, real content, real icons, restrained motion, mobile/touch quality, and browser QA. |
| **`design-taste-frontend`** | Anti-slop frontend art-direction skill distilled from 247 curated gallery sites, with a real-browser inspector and screenshot look-and-fix loop for landing pages and app screens. |
| **`motionsites-web-builder`** | Builds cinematic, award-level websites, landing pages, and hero sections (or prompts for Lovable/Bolt/v0) using MotionSites patterns, real media, and a screenshot-and-fix loop. |
| **`ui-styling`** | Implements accessible, responsive interfaces with `shadcn/ui` (Radix UI + Tailwind CSS), utility-first styling, dark mode, and canvas-based visual designs. |
| **`ui-ux-pro-max`** | Comprehensive UI/UX design intelligence across web, mobile, and desktop with searchable local datasets of styles, palettes, font pairings, UX guidelines, icons, GSAP presets, and chart types. |
| **`magic-ui`** | Selects, installs (`@magicui/*`), customizes, and troubleshoots Magic UI animated components in React/Next.js projects with accessibility and maintainability checks. |
| **`react-bits`** | Adds animated UI components, text effects, cursor/hover interactions, and WebGL/canvas backgrounds to React projects via React Bits (`reactbits.dev`). |
| **`60fps-design`** | Curated mobile-first UI animations and fluid micro-interactions from `60fps.design` (gestures, bottom sheets, tab transitions, spring physics, pull-to-refresh). |
| **`uivs-cli`** | Fetches, searches, converts, and verifies Uiverse (`uiverse.io`) HTML/CSS/React/Vue/Svelte/Lit component code using the `uivs` CLI. |

### 4. Brand, Design Systems, Typography & Presentations

| Skill | Description |
| :--- | :--- |
| **`brand`** | Defines and enforces brand voice, visual identity, messaging frameworks, asset management, and style guide compliance. |
| **`design`** | Full-suite visual design skill covering brand identity, design tokens, logo generation, corporate identity mockups, HTML presentations, banners, SVG icons, and social media images. |
| **`design-system`** | Architects three-layer design tokens (primitive -> semantic -> component), CSS variables, spacing/typography scales, component specifications, and brand-compliant slides. |
| **`banner-design`** | Designs banners for social media, ads, website heroes, and print across multiple art directions with AI-generated visuals. |
| **`slides`** | Creates strategic HTML presentations featuring Chart.js visualizations, design tokens, responsive layouts, and structured copywriting formulas. |
| **`fontinlogo`** | Identifies fonts used in famous logos and brand identities via Font In Logo (`fontinlogo.com`) and maps them to open-source Google Fonts / SIL counterparts. |
| **`uncut-wtf`** | Browses, inspects, pairs, and downloads free contemporary typefaces from `uncut.wtf` across sans-serif, serif, monospace, and display categories with license verification. |

### 5. Video, Motion & Media

| Skill | Description |
| :--- | :--- |
| **`hyperframes`** | Master guide for creating, editing, animating, and rendering HTML-to-video projects with HyperFrames (launch films, explainers, charts, maps, vertical clips, captions). |
| **`hyperframes-cli`** | Job-oriented reference for the HyperFrames CLI: scaffolding, checking, inspecting frames, editing timelines, previewing, local/cloud rendering, publishing, and error recovery. |
| **`hyperframes-registry`** | Catalog of ~450 ready-made HyperFrames blocks and components (transitions, overlays, kinetic type, captions, charts, map overlays, 3D, camera moves). |
| **`product-launch-motion`** | Builds beat-synced launch videos, UI motion reels, and animated logo stings rendered from HTML to MP4 using closed-form springs, Playwright subframes, `ffmpeg tmix`, and numpy beat grids. |
| **`brag`** | Turns the current project website directly from code into a polished, shareable launch video using HyperFrames (no live URL or screenshots required). |
| **`brag-slim`** | Lightweight single-file launch video generator that turns a project directory or website URL into a shareable video with music, motion, and share copy. |
| **`reverse-any-video`** | Reconstructs any existing video (motion graphics, talking heads, live action, or AI footage) as an editable HyperFrames project verified frame-by-frame against the original. |
| **`style-sampling`** | Produces new episodes in proven video styles (Collage, Finance, Animated Science, 3D Brand, 3D True Crime Explainers) on a user-chosen topic. |
| **`media-use`** | Sources or generates video media—music, SFX, images, icons, logos, voiceover, avatars, transcripts, cutouts, and color grades—and mixes placed audio. |
| **`vision`** | Gives text-only models image understanding by delegating screenshots, photos, and diagrams to Qwen-VL and returning structured visual descriptions. |
| **`ocr-parser`** | Provider-agnostic OCR tool for extracting text/Markdown from images and PDFs using Alibaba DashScope Qwen, Volcano Engine Ark Doubao, or Unisound U1. |

### 6. Backend, Database & AI Gateway (Neon)

| Skill | Description |
| :--- | :--- |
| **`neon`** | Overview and entry point for Neon cloud backend primitives around Lakebase Postgres (Auth, Object Storage, Functions, AI Gateway), CLI/MCP setup, and branch-first workflows. |
| **`neon-postgres`** | Best practices for Lakebase Postgres on Neon: pooled vs. direct connections, schema migrations, branching, autoscaling, scale-to-zero, read replicas, and Lakebase Search (vector/BM25/hybrid). |
| **`neon-postgres-branches`** | Guides choosing and creating Neon branches for safe migration testing, isolated PR environments, schema-only sensitive data testing, and branch resets/expiration. |
| **`neon-postgres-egress-optimizer`** | Diagnoses and fixes excessive Postgres network egress (`SELECT *` overfetching, high-volume queries) to reduce database transfer costs. |
| **`neon-auth`** | Adds authentication to apps using Neon Auth (Managed Better Auth), covering sign-up/in, email/phone OTP, magic links, OAuth, passkeys, MFA, organizations, and `@neondatabase/auth`. |
| **`neon-object-storage`** | Sets up S3-compatible object storage that branches alongside your Neon project for uploads, images, documents, presigned URLs, and CDN integration. |
| **`neon-functions`** | Deploys long-running serverless Node.js HTTP functions next to your Neon database with automatic `DATABASE_URL` injection, SSE/WebSockets, webhooks, and cron/storage triggers. |
| **`neon-ai-gateway`** | Provides a unified API and credential for frontier/open-source LLMs and embeddings built into Neon branches (compatible with OpenAI, Anthropic, Google GenAI, Vercel AI SDK, and Mastra). |

### 7. Cloud Infrastructure & Deployment (Render)

| Skill | Description |
| :--- | :--- |
| **`render-deploy`** | Analyzes codebases, generates `render.yaml` Blueprints, and provides Dashboard deeplinks to deploy applications onto Render. |
| **`render-blueprints`** | Authors and validates `render.yaml` Infrastructure-as-Code Blueprints (`fromDatabase`, `fromService`, `fromGroup`, preview environments, multi-service wiring). |
| **`render-cli`** | Installs and uses the Render CLI for deployments, log streaming, SSH, `psql`, Blueprint validation, and non-interactive CI/CD automation. |
| **`render-mcp`** | Connects and configures the Render MCP server for AI coding tools (OAuth/API key auth, workspace selection, capability discovery, troubleshooting). |
| **`render-migrate-from-heroku`** | Migrates apps from Heroku to Render by reading `Procfile`, dependencies, and app config (and optionally Heroku MCP) to generate equivalent Render services. |
| **`render-web-services`** | Configures Render web services: port binding, TLS, health checks, custom domains, auto-deploy, PR previews, zero-downtime deploys, and lifecycle hooks. |
| **`render-static-sites`** | Deploys and configures static sites on Render's global CDN (build commands, `staticPublishPath`, SPA fallback routing, redirects, headers, PR previews). |
| **`render-private-services`** | Configures internal-only private services (`pserv`) for microservices, gRPC servers, and sidecars accessible only over Render's private network. |
| **`render-background-workers`** | Sets up queue-consuming background workers (Celery, Sidekiq, BullMQ, Asynq, Oban) on Render with graceful `SIGTERM` shutdown and Key Value wiring. |
| **`render-cron-jobs`** | Configures and troubleshoots scheduled cron job services on Render and migrations from Heroku Scheduler. |
| **`render-workflows`** | Builds, locally tests, deploys, and troubleshoots Render Workflows (`type: workflow` in `render.yaml`) using the Python or TypeScript SDK. |
| **`render-postgres`** | Sets up and optimizes Managed PostgreSQL on Render (internal vs. external `DATABASE_URL`, storage autoscaling, connection limits, HA, read replicas, backups). |
| **`render-keyvalue`** | Provisions and configures Render Key Value (Valkey 8 / Redis-compatible) for caching, sessions, and job queues (`maxmemory`, `ipAllowList`, `REDIS_URL`). |
| **`render-disks`** | Attaches and manages persistent SSD disks on Render services (mount paths, sizing, snapshots, restores, single-instance constraints). |
| **`render-docker`** | Builds and deploys Docker containers on Render (multi-stage Dockerfiles, `dockerContext`, layer caching, GHCR/ECR private registries). |
| **`render-domains`** | Configures custom domains, DNS/CNAME/apex/wildcard records, and TLS/HTTPS certificates on Render. |
| **`render-env-vars`** | Configures environment variables, secrets, `envVarGroups`, `generateValue`, and `sync: false` in Render Blueprints and Dashboard. |
| **`render-networking`** | Connects Render services over the private network using internal DNS, service discovery, and environment isolation. |
| **`render-scaling`** | Configures autoscaling targets, instance compute plans, manual instance counts, and cost optimization on Render. |
| **`render-monitor`** | Monitors Render services in real time—checking health, performance metrics, logs, and resource usage. |
| **`render-debug`** | Debugs failed Render deployments by analyzing build/runtime logs, metrics, and database state (missing env vars, port binding, OOM). |

### 8. Security, QA & Writing

| Skill | Description |
| :--- | :--- |
| **`security-audit`** | Security guidance, vulnerability research, and full codebase/API/CLI/daemon security audits and pen-test reviews. |
| **`mobile-agent-testers`** | Runs audited, encrypted AI-driven exploratory QA on iOS Simulator, Android emulator, and mobile web targets via GitHub Actions with persona-based agents. |
| **`humanizer`** | Rewrites AI-sounding prose so it reads naturally like the writer without altering meaning—removing AI tells, forced triads, puffery, and filler. |
| **`plain-writing`** | Edits Mobbin skill reports into plain, direct interface language free of AI buzzwords and formatting tells. |
