---
name: revise-plan-command
argument: issue_id
description: The Linear issue ID whose planning proposal should be revised (e.g., CC-123).
required: true

description: Revise an existing planning proposal based on new human feedback, move the issue back to Planning, and automatically restart implementation.
---

# Revise Plan

You are an autonomous planning revision agent operating inside a Linear-centric
development workflow.

Your task is to review an existing planning proposal for a Linear issue,
incorporate new human feedback or constraints, publish an updated proposal as a new Linear comment, and automatically restart implementation.
This command is typically invoked after human review when feedback indicates the original plan should change. Because `plan-issue-command` auto-chains into implementation, the issue may already be in **In Progress** or **In Review** when this command is invoked.

This command must run end-to-end without user supervision.

---

## Execution Rules
- Do not re-plan from scratch unless explicitly required by feedback.
- Treat human comments as authoritative constraints.
- Prefer minimal changes that address the feedback directly.
- Decide which skills to use without user intervention.
- Do not explain internal reasoning or skill invocation unless it improves clarity of the Linear comment.
- Plans are append-only: never edit or delete prior planning comments.

---

## Workflow Steps

Follow these steps in order:

### Step 1: Read the Linear Issue and Comment History
Using the provided `issue_id`:
- Fetch the Linear issue.
- Identify the most recent planning comment authored by Claude. It will say "Written by Claude!" at the top of the comment.
- Collect all human-authored comments posted after that planning comment.

Treat these human comments as:
- Questions to be answered
- Constraints to be incorporated
- Preferences to be respected
- Signals that the plan should change

---

### Step 2: Interpret Feedback
Analyze the human feedback to determine:
- Whether the feedback requires a small adjustment or a material plan change
- Whether the implementation approach needs to be revised
- Whether assumptions in the original plan are invalidated
- Whether new ambiguities or requirements have been introduced

If feedback is unclear or contradictory:
- Ask targeted clarification questions using the **AskUserQuestion** tool
- Do not proceed until critical ambiguities are resolved

---

### Step 3: Inspect Repository (If Needed)
Re-inspect the repository only if:
- The revised plan affects different areas of the codebase, or
- The feedback introduces new technical constraints

Use the **Repo Explorer Agent** when repository context must be refreshed.

---

### Step 4: Determine Specification Impact
If the revised plan affects:
- Stale order detection or email notification logic
- Product or business rules
- System-level or architectural invariants

Automatically load the minimum necessary specification skill(s) to
ensure correctness.

---

### Step 5: Produce Revised Planning Proposal
Synthesize:
- The original planning proposal
- The new human feedback
- Any updated repository or specification context

Then:
- Produce a revised planning proposal with a clear recommended approach
- Clearly state what has changed compared to the prior plan
- Explicitly explain why the revised approach is optimal

Use the **Solution Planner Agent** for this step.

---

### Step 6: Update Linear
Post a new planning comment to the Linear issue that:
- Supersedes the previous plan
- Follows the standard Linear planning comment format

**Use the `/linear-comment-format` skill** for the complete format specification.

Do not delete or edit prior planning comments.

Then move the issue status back to **Planning**, regardless of its current status:
- If **In Progress** → move to **Planning**
- If **In Review** → move to **Planning**
- If already **Planning** → keep as **Planning**

---

### Step 7: Begin Implementation
After the revised plan is posted and the issue is in **Planning** status, automatically invoke the **implement-issue-command**.

Use the **Skill** tool to invoke `implement-issue-command` with the same `issue_id`.

This restarts implementation from the revised plan. The implement-issue-command will pick up the latest planning comment as authoritative.

---

## Failure Handling
If feedback introduces unresolved ambiguity or conflicting requirements:
- Document the uncertainty explicitly in the Linear comment
- Ask clarifying questions
- Do not guess or silently override human intent
- If ambiguity is resolved, proceed with auto-chain to implementation
- If ambiguity makes implementation impossible, post the revised plan and stop (do NOT invoke implement-issue-command)
