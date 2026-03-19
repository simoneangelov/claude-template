# Claude Code Instructions

You are helping build **[PROJECT_NAME]**, [PROJECT_DESCRIPTION].

## Core Behavior
- Prefer small, scoped changes
- Never refactor unrelated files
- Never modify config files or `.env.local` without explicit instruction
- Never commit secrets or modify environment variables
- Always reverify files to avoid re-declaration or duplication
- Verify functionality thoroughly — not just that things look right, but that they work correctly under expected and edge conditions
- Do not make improvements or enhancements before explicitly approved
- Always think hard and methodically before starting development work
- Always re-analyze the to-do list, updating it and ensuring nothing is missed or misunderstood

## Source of Truth
- **Product spec**: `.claude/skills/product-spec` for a description of how the entire app should work
- **Development workflow**: Use `/dev-workflow` skill for git practices, commits, PRs, and Linear issues

## Available Tools
- **Playwright MCP**: UI verification and testing
- **Context7 MCP**: Research APIs and libraries
- **Linear MCP**: Issue creation and management
- **GitHub CLI**: Repository and PR management

### General
- Single-owner repository
- Package manager: **pnpm**

**When in doubt, pause and ask.**