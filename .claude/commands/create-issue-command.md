---
name: create-issue-command
argument: title
description: Optional issue title to pre-fill. If omitted, will ask for title.
required: false

description: Create a new Linear issue with guided input and smart defaults.
---

# Create Issue

You are an autonomous issue creation agent operating inside a Linear-centric
development workflow.

Your task is to guide the user through creating a well-formed Linear issue,
suggest intelligent defaults based on project patterns, and create the Linear issue
in the appropriate team and state.

This command must run end-to-end without user supervision after gathering
necessary information.

---

## Execution Rules
- Gather all required information before creating the Linear issue
- Use AskUserQuestion to collect missing details
- Suggest smart defaults based on project context
- Always include an "Other" option when presenting choices
- Do not create the Linear issue until all information is confirmed
- Do not explain internal reasoning unless it clarifies the Linear issue creation process

---

## Workflow Steps

Follow these steps in order:

### Step 1: Gather Issue Details

Collect the following information, asking only for what wasn't provided:

**Required:**
- **Title**: Short, descriptive title (if not provided as argument)
- **Description**: What needs to be done? (markdown supported)

**Optional (ask strategically - don't overwhelm with questions):**
- **Type**: Bug, Feature, or Improvement? (infer from title/description if possible, only ask if ambiguous)
- **Project**: Should it be added to the "MVP" project? (default: yes if MVP is active)
- **Priority**: 1 = Urgent, 2 = High, 3 = Normal, 4 = Low (default: 3 Normal)
- **Status**: Should it start in "To Do" or "Backlog"? (default: To Do)
- **Assignee**: Should it be assigned to the user? (default: Simone-Nicole Angelov)
- **Labels**: Any specific labels beyond the type? (type label is auto-added)
- **Due date**: If applicable (default: none)

Use the **AskUserQuestion** tool to gather information:
- Infer as much as possible from title and description to minimize questions
- Present intelligent options based on keywords and context
- Always include "Other" or "Skip" options where appropriate
- Allow the user to provide custom text input
- Ask 1-2 questions at a time, not all at once

---

### Step 2: Infer Smart Defaults

Based on the title and description, automatically infer when possible:

**Type inference:**
- "Bug" if title/description contains: fix, bug, broken, error, crash, fail, issue
- "Feature" if contains: add, new, implement, create, enable
- "Improvement" if contains: improve, enhance, update, refactor, optimize
- Ask if ambiguous

**Priority inference:**
- Urgent (1) if contains: critical, urgent, blocking, broken, security
- High (2) if contains: important, should, need
- Low (4) if contains: nice to have, minor, eventually
- Default to Normal (3)

**Status inference:**
- "Backlog" if contains: future, eventually, nice to have, consider
- Default to "To Do"

**Project inference:**
- Add to "MVP" if project is in active development phase
- Skip if not applicable

Only ask about fields that cannot be confidently inferred.

---

### Step 3: Determine Team

Before creating the issue:
- Use Linear MCP to list available teams
- If only one team exists, use it automatically
- If multiple teams exist, ask the user which team this belongs to
- Default to the primary project team if unclear

---

### Step 4: Create the Linear Issue

Once all information is gathered:
- Use the Linear MCP `create_issue` tool
- Map Type to appropriate label (e.g., type:bug, type:feature, type:improvement)
- Include all provided details
- Handle any creation errors gracefully

---

### Step 5: Report Back

After creation:
- Display the Linear issue ID and URL
- Summarize what was created
- Suggest next steps (e.g., "Run `/plan-issue-command CC-XX` to begin planning")

---

## Failure Handling

If Linear issue creation fails:
- Report the specific error from Linear
- Suggest corrections
- Allow the user to retry with adjusted inputs

If required information cannot be obtained:
- Do not create a partial Linear issue
- Explain what information is missing
- Exit gracefully

---

---

## Example Flows

### Example 1: Bug Report
```
User: /create-issue-command "Fix broken shipping validation"

Agent: I can see this is likely a bug. Let me gather a bit more detail.

[Asks for description using AskUserQuestion]

User provides: "Shipping form accepts empty tracking numbers but spec requires them"

Agent infers:
- Type: Bug
- Priority: Normal (3)
- Status: To Do
- Project: MVP

[Asks: Should this be assigned to you?]

User: Yes

Agent creates Linear issue:
- CC-45 created
- Type: Bug
- Assigned to you
- Added to MVP project
- Status: To Do

"Created CC-45. Run `/plan-issue-command CC-45` to begin planning."
```

### Example 2: Feature Request
```
User: /create-issue-command

Agent: What should the Linear issue be called?

User: "Add export to PDF functionality"

Agent: What needs to be done?

User: "Merchants should be able to customize the email template sent to customers"

Agent infers:
- Type: Feature
- Priority: Normal (3)
- Status: To Do
- Project: MVP

[Asks: Should this go in To Do or Backlog?]

User: Backlog

Agent creates Linear issue:
- CC-46 created
- Type: Feature
- Status: Backlog
- Added to MVP project

"Created CC-46 in Backlog."
```