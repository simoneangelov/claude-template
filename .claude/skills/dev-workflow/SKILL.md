---
name: dev-workflow
description: Development workflow including git practices, commit conventions, Linear issue management, and PR creation. Use this skill when making commits, creating PRs, managing Linear issues, or when questions arise about branch naming, commit messages, or development workflow.
---

# Dev Workflow

## Overview

This skill defines the development workflow for HeadsUp, including git practices, commit conventions, Linear issue management, and pull request creation. Use this skill whenever performing development tasks that involve version control or project management.

## When to Use This Skill

- Creating commits or pull requests
- Managing Linear issues
- Starting work on new features
- Questions about branch naming, commit messages, or PR workflow
- Understanding the definition of "done" for a task
- Understanding the command-based workflow

## Core Development Principles

1. **Issue-driven development**: All work begins with a Linear issue ID
2. **Small, atomic commits**: Prefer focused commits over large batch changes
3. **Branch discipline**: Create feature branches with descriptive names
4. **Command-based workflow**: Use `/plan-issue-command`, `/implement-issue-command`, and `/complete-issue-command` commands for autonomous development

## Quick Reference

### Git Conventions
Git conventions (commit format, branch naming, PR guidelines) are inlined directly into the commands that use them:
- **Commit conventions**: See `/implement-issue-command` (Git Conventions section)
- **PR conventions**: See `/complete-issue-command` (Pull Request Conventions section)

---

## Command-Based Workflow

The project uses a Linear-centric command workflow for autonomous development:

### 1. Planning Phase
**Command**: `/plan-issue-command CC-123`
- Analyzes the Linear issue
- Explores relevant codebase
- Creates implementation proposal
- Posts planning comment to Linear
- Moves issue to **Planning** status
- Waits for human approval

### 2. Implementation Phase
**Command**: `/implement-issue-command CC-123`
- Creates feature branch: `feat/CC-123-short-desc`
- Implements the approved plan
- Makes incremental commits (format defined in command)
- Pushes branch to remote
- Posts completion comment to Linear
- Moves issue to **In Review** status
- Automatically generates review summary

### 3. Review Phase
**Human reviews**:
- Reviews Linear comments and review summary
- Optionally reviews code on remote branch
- Either approves or requests changes

### 4. Completion Phase
**Command**: `/complete-issue-command CC-123`
- Creates pull request from feature branch to main
- Merges PR using GitHub CLI
- Posts completion comment to Linear (noting PR was merged)
- Moves issue to **Done** status

---

## Linear Status Flow

These are the statuses in Linear that an issue can be assigned:

| Status | Meaning | Command that sets it |
|--------|---------|---------------------|
| **To Do** | Issue created but not yet planned | Created manually by human in Linear or `/create-issue-command` |
| **Planning** | Plan is being created or awaiting approval | `/plan-issue-command` |
| **In Progress** | Implementation is actively happening | `/implement-issue-command` |
| **In Review** | Implementation complete, awaiting human review | `/implement-issue-command` |
| **Done** | PR merged, work complete | `/complete-issue-command` |

---

## Linear MCP Tools

The workflow uses Linear MCP for all Linear issue operations:

### Reading Linear Issues
```
mcp__linear__get_issue(id: "CC-123")
```
Returns full issue context including description, comments, status, labels, assignee.

### Creating Comments
```
mcp__linear__create_comment(
  issueId: "CC-123",
  body: "Markdown content here"
)
```
Used by all commands to post planning proposals, completion updates, and review summaries.

### Updating Status
```
mcp__linear__update_issue(
  id: "CC-123",
  state: "In Progress"  // or "In Review", "Done", etc.
)
```

### Reading Comments
```
mcp__linear__list_comments(issueId: "CC-123")
```
Used to find planning comments, review summaries, and human feedback.

---

## Definition of Done

A Linear issue is considered **DONE** when all of these are true:

- ✅ Plan created and approved (status was in Planning)
- ✅ Code implemented on feature branch
- ✅ Tests added/updated and passing (Playwright where relevant)
- ✅ Commits follow conventional commit format
- ✅ Branch pushed to remote
- ✅ Review summary posted to Linear
- ✅ Human approval received
- ✅ Pull request created and merged to main
- ✅ Linear issue status = **Done**

**Critical Rule**: Code written but not committed/pushed = TASK INCOMPLETE

---

## Requirements for Creating a Linear Issue

Every Linear issue should include:

### Minimum Required
- **Title** - Clear, descriptive (not just "Fix bug")
- **Description** - What needs to be done and why
- **Acceptance Criteria** - How to know when it's done

### Recommended
- **Type label** - Bug, Feature, Improvement, etc.
- **Priority** - 1 (Urgent) through 4 (Low)
- **Project** - Link to relevant project (if not already linked)
- **Feature area** - If relevant (order syncing, email notifications, Shopify integration, etc.)

### Optional but Helpful
- **Related issues** - Links to blocking/blocked-by/duplicate issues
- **Attachments** - Screenshots, mockups, error logs
- **Due date** - If time-sensitive
- **Assignee** - Can be set during planning phase
