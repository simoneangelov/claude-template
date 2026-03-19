# Template Setup

This repository is a Claude Code template. It includes a complete autonomous development system in `.claude/` — agents, commands, and skills that power a Linear-driven workflow for planning, implementing, reviewing, and completing issues.

The template is project-agnostic. Follow the steps below to make it yours.

---

## Step 1: Add your product spec

Create a file at `.claude/skills/product-spec/SPEC.pdf` which contains your full product specification. This is the source of truth Claude will reference when planning and implementing features.

---

## Step 2: Run the setup prompt

Copy the prompt below, fill in the three placeholders, and paste it into Claude Code.

```
I'm setting up a new project using the Claude Code template.

Project name: [PROJECT_NAME]
One-line description: [ONE_SENTENCE_DESCRIPTION e.g. "a Next.js app that does X for Y"]
Local repo path: [ABSOLUTE_PATH e.g. /Users/yourname/Documents/my-project]

I've placed my product spec at .claude/skills/product-spec/SPEC.md

Please do the following:

1. Read my spec at .claude/skills/product-spec/SPEC.pdf
2. Rewrite .claude/CLAUDE.md — replace [PROJECT_NAME] and [PROJECT_DESCRIPTION] with my project's actual name and description. Keep all other instructions exactly as they are.
3. Rewrite .claude/skills/product-spec/SKILL.md — update the frontmatter name and description to reflect my project, then write a concise summary of the spec (key features, tech stack, V1 scope, future plans). The full spec stays in SPEC.md; this skill is a navigable summary.
4. Rewrite the "Critical Test Scenarios" section in .claude/skills/test-spec/SKILL.md — based on my spec, list the critical test scenarios for my project (3–6 areas, each with 3–5 bullet points). Keep all other sections in that file unchanged.
5. Update .claude/settings.local.json — remove any leftover absolute paths that don't match my repo, and add no new ones unless clearly needed.

Do not modify any other files.
```

---

## What the template includes

**Agents** — autonomous subagents that handle specific jobs:
- `linear-issue-analyzer` — extracts requirements from a Linear issue
- `repo-explorer` — maps existing code before implementation begins
- `solution-planner` — generates and evaluates implementation approaches
- `project-expert` — answers planning questions using spec, git history, and codebase
- `test-runner` — writes and runs tests, reports bugs back to the main agent
- `review-prep` — synthesizes completed work into a review-ready summary

**Commands** — slash commands that orchestrate the full development lifecycle:
- `/plan-issue` — analyze a Linear issue → propose implementation → post to Linear
- `/implement-issue` — implement the approved plan → commit incrementally → prepare for review
- `/complete-issue` — create PR → merge → mark issue Done
- `/create-issue` — guided issue creation with smart defaults
- `/discuss-issue` — explore a Linear issue conversationally
- `/revise-plan` — revise a planning proposal based on feedback → restart implementation

**Skills** — reference documents Claude loads on demand:
- `product-spec` — what the app is and how it works
- `test-spec` — testing patterns, naming conventions, coverage expectations
- `dev-workflow` — git conventions, Linear status flow, commit format
- `linear-comment-format` — standard format for planning comments posted to Linear
