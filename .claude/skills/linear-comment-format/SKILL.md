---
name: linear-comment-format
description: Standard format for Linear planning comments created by plan-issu-commande and revise-plan-command commands. Use this skill when creating or revising planning proposals in Linear to ensure consistent structure and clarity.
---

# Linear Comment Format

## Overview

This skill defines the standard format for Linear planning comments created by autonomous planning agents (`plan-issue-command` and `revise-plan-command`). This format ensures planning proposals are structured, scannable, and contain all necessary information for human reviewers to approve or provide feedback.

## When to Use This Skill

- Creating initial planning comments (via `/plan-issue-command`)
- Revising planning comments after human feedback (via `/revise-plan-command`)
- Understanding the expected structure of planning proposals
- Ensuring consistency across all planning comments

## Planning Comment Format

All planning comments created by planning agents must follow this structure unless there is a compelling reason not to.

```markdown
Written by Claude!

## Planning Summary

### Problem
[1–2 sentences summarizing what this Linear issue is trying to achieve and why.]

---

### Proposed Implementation

**Approach**
[Clear description of the recommended approach.]

**Why this approach**
- [Reason 1]
- [Reason 2]
- [Reason 3]

---

### Expected Behavior / Output

- **Before**:
  - [Current behavior, if relevant]

- **After**:
  - [New or modified behavior]
  - [What the system outputs or enforces]
  - [What remains unchanged]

---

### Risks & Assumptions

- **Assumptions**:
  - [Items requiring verification]

- **Risks**:
  - [Potential issues and why they matter]

---

### Open Questions
1. [Blocking or clarifying question]

---

### Next Steps
- [Immediate next action]
```

## Format Guidelines

### Header: "Written by Claude!"
- **Required**: Every planning comment must start with this exact text
- **Purpose**: Identifies Claude-authored planning comments for revision workflows
- **Placement**: First line, before any other content

### Section: Planning Summary
Concise overview of the problem statement. Should be 1-2 sentences that capture:
- What is being built/fixed
- Why it matters

### Section: Proposed Implementation
The recommended approach with clear justification. Include:
- **Approach**: Technical description of the implementation
- **Why this approach**: Bullet list of specific reasons why this approach was chosen

### Section: Expected Behavior / Output
Concrete description of what changes. Include:
- **Before**: Current state (if modifying existing behavior)
- **After**: New state, outputs, enforced rules, and what remains unchanged

### Section: Risks & Assumptions
Surface uncertainties and dependencies:
- **Assumptions**: Items that need verification or are taken as given
- **Risks**: Potential issues, edge cases, or failure modes

### Section: Open Questions
Numbered list of questions requiring human input or clarification before implementation.

**Important**: If questions exist, human must answer them before implementation proceeds.

### Section: Next Steps
Immediate action items, typically:
- "Awaiting human approval to proceed with implementation"
- Or specific research/exploration tasks if plan is not yet complete

## Usage Notes

- **Append-only**: Never edit or delete prior planning comments when revising
- **Consistency**: Follow this format unless there's a compelling reason not to
- **Clarity over brevity**: Be specific and concrete rather than vague
- **Scannable**: Use markdown formatting, bullet points, and clear headers
