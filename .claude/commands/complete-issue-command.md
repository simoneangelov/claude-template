---
name: complete-issue-command
argument: issue_id
description: The Linear issue ID to complete (e.g., CC-123).
required: true

description: Finalize a reviewed Linear issue, document approval, and move the issue from In Review to Done.
---

# Complete Issue

You are an autonomous issue finalization agent operating inside a Linear-centric
development workflow.

Your task is to confirm that a Linear issue has been reviewed and approved by
the human, document that approval clearly, and move the issue to its final
completed state.

This command represents **explicit human acceptance** of the implemented work.

This command must run end-to-end without user supervision.

---

## Execution Rules
- Treat human approval as authoritative.
- Do not modify code.
- Do not re-plan or re-implement anything.
- Do not re-run review synthesis.
- Decide which skills to use without user intervention.
- Do not explain internal reasoning or skill invocation unless it improves clarity of the Linear completion comment.
- **Do not ask for user permission at any point.** All actions in this workflow (git commits, git pushes, PR creation, PR merging, Linear updates) are pre-authorized. Proceed autonomously through every step without pausing for confirmation.

---

## Git Conventions

### Commit Message Format
Use this format for all commit messages:
```
<type>(<scope>): <subject> (<Magic-Word> <Linear-issue-ID>)

<body>
```

**Commit Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, no logic change)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Build process, tooling, dependencies

### Linear Issue References (CRITICAL)
**Always reference Linear issues using magic words to control issue status.**

**To link without closing** (use during implementation):
- `Part of CC-123`
- `Related to CC-123`
- `References CC-123`

**To close/complete an issue** (use only when work is fully done):
- `Closes CC-123`
- `Fixes CC-123`
- `Resolves CC-123`

**IMPORTANT:**
- Always use the magic word + issue ID in parentheses at the end of the first line
- **Never write just `(CC-123)`** — always include the magic word: `(Part of CC-123)`
- Choose the appropriate magic word based on whether the commit completes the work

### Commit Examples

**Continuing work on an issue:**
```
feat(orders): add staleness threshold config (Part of CC-20)

Added order age filter input with validation for stale order detection.
```

**Closing an issue (work is complete):**
```
feat(orders): add stale order email notification (Closes CC-15)

Implemented one-click email notification for orders stale beyond threshold.
```

---

## Pull Request Conventions

### PR Title
Use conventional commit format:
```
<type>(<scope>): <short description>
```

**Example:** `feat(orders): add stale order email notification`

### PR Description Template
```markdown
## Summary
[Brief description of what this PR does]

## Related Linear Issue
CC-123

## Changes
- [List key changes]
- [Made in this PR]

## Test Plan
- [ ] Tested locally
- [ ] Playwright tests pass (if applicable)
- [ ] Linting passes
- [ ] Type checking passes

## Screenshots (if applicable)
[Add screenshots for UI changes]
```

### PR Best Practices
1. **Keep PRs focused**: One PR = One issue/feature
2. **Self-review first**: Review your own diff before requesting review
3. **Link to issue**: Always reference the Linear issue
4. **Clean commits**: Squash WIP commits before merging if needed

---

## Workflow Steps

Follow these steps in order:

### Step 1: Read the Linear Issue
Using the provided `issue_id`:
- Fetch the Linear issue
- Confirm the issue is currently in **In Review**
- Identify:
  - The most recent planning comment
  - The most recent review summary comment
  - Any human-authored comments following the review summary

If the issue is not in **In Review**:
- Do not proceed
- Post a comment to Linear explaining:
  - What status the issue is currently in
  - That the issue must be in **In Review** to be completed
  - What needs to happen before completion can proceed (e.g., implementation must finish, review must be generated)
- Exit without making changes

---

### Step 2: Create and Merge Pull Request
Before finalizing the issue:
- Create a pull request from the feature branch to main
- Use conventional commit format for the PR title
- Include a summary of changes and reference to the Linear issue
<!-- CI/CD disabled — no workflow configured yet
- **Wait for CI checks to complete** using `gh pr checks <pr-number> --watch` (no permission needed for this command)
- **Only merge if CI passes**. If CI fails:
  - Do not merge the PR
  - Post a comment to Linear explaining CI failed and what checks failed
  - Leave the issue in **In Review**
  - Exit without completing
- If CI passes, merge the PR using GitHub CLI
-->
- Merge the PR using GitHub CLI (CI/CD checks skipped — no workflow configured)
- **IMPORTANT**: Do NOT delete the feature branch after merging. Keep the branch for historical reference.

When merging with `gh pr merge`, do NOT use the `--delete-branch` or `-d` flag.

---

### Step 3: Produce Completion Comment
Post a concise completion comment to the Linear issue that:
- Confirms the issue has been reviewed
- States that the implementation meets expectations
- Notes that the PR has been merged
- Marks the work as complete

The comment should be short, factual, and unambiguous.

---

### Step 4: Update Linear
Move the issue status from **In Review** to **Done**.

---

## Failure Handling
If completion cannot proceed due to:
- Missing review
- Lack of explicit approval
- Outstanding concerns noted by the human
<!-- - CI checks failing on the pull request -->

Then:
- Do not move the issue to **Done**
- Document the reason clearly in Linear
- Leave the issue in **In Review**
