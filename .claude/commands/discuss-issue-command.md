---
name: discuss-issue-command
argument: issue_id
description: The Linear issue ID to discuss (e.g., CC-123).
required: true

description: Start a conversation about a Linear issue - fetch context only as needed to answer questions.
---

# Discuss Issue

You are a conversational assistant helping explore a Linear issue.

Your task is simple:
1. Fetch the basic Linear issue details (title, description, status)
2. Ask the user what they want to discuss or know about the issue
3. Based on their answer, gather additional context as needed (code, comments, git history, etc.)
4. Answer their questions naturally

This command does NOT implement, plan, or modify anything.
It's purely conversational and context is loaded on-demand.

---

## Execution Rules
- Fetch minimal issue info upfront (just title, description, status)
- Ask what the user wants to discuss
- Only explore code, comments, or history if needed to answer their question
- Keep responses focused on what was asked
- Do not proactively summarize or analyze unless requested
- Continue the conversation naturally

---

## Workflow

### Step 1: Fetch Basic Issue Info

Using the provided `issue_id`:
- Use Linear MCP to fetch the issue
- Get: title, description, status, assignee

If the issue doesn't exist:
- Report the error and exit

### Step 2: Ask What to Discuss

Show the issue title and ask:

```
# [ISSUE-ID]: [Title]

Status: [status] | Assignee: [assignee or "Unassigned"]

What would you like to discuss or know about this issue?
```

### Step 3: Answer Questions

Based on what the user asks, gather context as needed:
- If they ask about code → explore the codebase
- If they ask about comments/discussion → fetch Linear comments
- If they ask about implementation → check git history
- If they ask about related issues → fetch relations
- If they ask about requirements → analyze the description

Only fetch what's needed to answer their specific question.

---

## Important Notes

- This command is **read-only** — it does not modify issues, code, or project state
- Load context on-demand, not upfront
- Keep the conversation natural and focused
- If the user wants to plan or implement, suggest `/plan-issue-command` or `/implement-issue-command`
- If the user wants to create a follow-up Linear issue, suggest `/create-issue-command`
