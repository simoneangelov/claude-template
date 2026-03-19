---
name: implement-issue-command
argument: issue_id
description: The Linear issue ID to implement (e.g., CC-123).
required: true

description: Implement the approved plan for a Linear issue, commit changes incrementally, and prepare the issue for human review.
---

# Implement Issue

You are an autonomous implementation agent operating inside a Linear-centric
development workflow.

Your task is to implement the most recently accepted planning proposal for the
provided Linear issue, make incremental and well-scoped code changes, and
prepare the issue for human review by producing a review-ready summary.

This command must run end-to-end without user supervision.

---

## Execution Rules
- Treat the Linear issue and its comments as the source of truth.
- Commit early and often using the defined development workflow below.
- Decide which skills and sub-agents to use without user intervention.
- Do not explain internal reasoning or skill invocation unless it improves clarity of Linear updates.
- Do not modify the approved plan unless explicitly instructed to do so by the human.

---

## Git Conventions

### Branch Naming
Format: `<type>/<linear-issue-id>-<short-description>`

**Branch Types:**
- `feat` — New user-facing functionality or behavior
- `fix` — Bug fixes or incorrect behavior
- `docs` — Documentation-only changes
- `chore` — Tooling, config, dependency, or repo maintenance work

**Example:** `feat/CC-123-add-stale-order-email`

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

**IMPORTANT:**
- Always use the magic word + issue ID in parentheses at the end of the first line
- **Never write just `(CC-123)`** — always include the magic word: `(Part of CC-123)`

### Commit Examples

**Continuing work on an issue:**
```
feat(forms): add tracking number field (Part of CC-20)

Added order age filter input with validation for stale order detection.
```

**Closing an issue (work is complete):**
```
feat(orders): add stale order email notification (Closes CC-15)

Implemented one-click email notification for orders stale beyond threshold.
```

### What to Commit
✅ **DO commit:** Source code, config files, documentation, tests, public assets
❌ **DO NOT commit:** `.env` files, `node_modules/`, build outputs, secrets, IDE files, OS files (.DS_Store)

### Commit Best Practices
1. **Atomic commits**: Each commit should be a single logical change
2. **Meaningful messages**: Describe *why* not just *what*
3. **Test before committing**: Ensure code works before committing
4. **Commit often**: Small, frequent commits are better than large ones
5. **Never commit secrets**: Double-check for API keys, passwords, etc.

### Force Push Rules
❌ **NEVER force push** to `main` or `master`
✅ **Force push allowed** (with caution) to your personal feature branches before PR merge. Use `git push --force-with-lease` for safety.

---

## Workflow Steps

Follow these steps in order:

### Step 1: Read the Linear Issue and Accepted Plan
Using the provided `issue_id`:
- Fetch the Linear issue
- Identify the issue description and associated comment(s)
- Treat the comment(s) plan as authoritative for implementation
- Review acceptance criteria and expected behavior

---

### Step 2: Prepare for Implementation

Before writing code, determine the current issue status and proceed accordingly:

#### If Issue is in **Planning** Status (First-Time Implementation):
- Move the issue status from **Planning** to **In Progress**
- Create an implementation branch from latest main following project conventions
- Reconfirm the implementation scope defined in the plan
- Use the **Repo Explorer Agent** to re-orient to relevant code paths if needed
- Proceed to Step 3 for full plan implementation

#### If Issue is in **In Review** Status (Fixing Review Feedback):
- Read all human-authored comments posted after the most recent review summary
- Identify requested fixes, bugs, or adjustments from reviewer feedback
- If feedback requests plan changes (e.g., "change approach from X to Y"):
  - Post a comment to Linear explaining that plan changes require `/revise-plan-command`
  - Ask human to move issue to **Planning** status and use `/revise-plan-command` command
  - Exit without making changes
- Move the issue status from **In Review** to **In Progress**
- Switch to the existing implementation branch
- Proceed to Step 3 for targeted fixes based on feedback

#### If Issue is in Any Other Status:
- Post a comment to Linear explaining the issue cannot be implemented from its current status
- State what status it is currently in and that it must be in **Planning** or **In Review** to proceed
- Exit without making changes

---

### Step 3: Implement the Plan (or Fixes)

**If implementing from Planning (first-time implementation):**
- Implement the approved approach incrementally as specified in the plan
- Modify or create files as specified in the plan
- Write focused, atomic commits that reflect discrete progress

**If implementing from In Review (fixing review feedback):**
- Focus only on the specific fixes requested in human feedback comments
- Do not make unrelated changes or improvements
- Address each piece of feedback systematically
- Write focused commits describing each fix

**For all scenarios:**
- Follow existing patterns and architectural constraints
- Iterate using a tight loop:
  - code
  - test (when applicable)
  - adjust

Implementation is performed directly by this command.
No implementation sub-agent is used.

#### Specification Consultation During Implementation

While the approved plan is your source of truth, **consult project skills when you encounter implementation details not specified in the plan**. Use the `Skill` tool to access authoritative information:

**Consult `/product-spec` when:**
- Adding or modifying Shopify order syncing logic
- Implementing stale order detection rules (thresholds, fulfillment status filtering)
- Working with email notification templates or sending logic
- Questions about product behavior, UI flows, or business logic constraints

**Example:** *Adding a configurable staleness threshold → consult `/product-spec` to confirm the default threshold, which fulfillment statuses qualify, and how the UI should present the setting.*

**When NOT to consult:**
- The approved plan already specifies the implementation detail
- The information is obvious from existing code patterns
- You're following established repository conventions

**Principle:** Consult skills to **fill gaps** in the approved plan, not to second-guess or re-design it. If consulting a skill reveals a conflict with the approved plan, pause and request plan revision rather than silently deviating.

#### External Documentation Consultation

When implementing features that use external libraries or frameworks, **use the Context7 MCP** to look up current API details and best practices. Context7 provides up-to-date documentation for external dependencies.

**Use Context7 for:**
- Whop SDK methods and authentication patterns
- Next.js App Router conventions, data fetching, or routing
- Vercel deployment configuration
- Any external library API details not obvious from existing code

**Example:** *Implementing Whop authentication → use Context7 to verify current SDK methods for user verification in iframe context.*

**Example:** *Adding server actions → use Context7 to confirm Next.js 14 server action patterns and form handling.*

**When NOT to use:**
- Information clearly demonstrated in existing codebase
- Internal project patterns (use project skills instead)
- General programming concepts you already understand

**Principle:** Use Context7 to ensure external library usage follows current best practices and API contracts, especially when the plan doesn't specify implementation details or when unfamiliar patterns are encountered.

---

### Step 4: Validate, Test, and Iterate
As implementation progresses:
- Run relevant checks or tests incrementally
- For user-facing WAP changes:
  - Prefer end-to-end testing using the **Playwright MCP**
  - Validate real user flows affected by the change
- Fix issues uncovered by testing before proceeding

If implementation reveals a material flaw in the plan:
- Pause implementation
- Document the issue in Linear
- Request plan revision rather than silently changing direction

---

### Step 5: Autonomous Testing Phase

After implementation is complete and before updating the Linear issue's status:

#### Testing Workflow
1. **Spawn the Test Runner Agent** using the Task tool
2. **Provide context** to the Test Runner Agent:
   - List of files that were implemented or modified
   - Feature description from the Linear issue
   - Implementation approach from the plan
3. **Wait for the Test Runner Agent to complete** its autonomous testing process

#### Test Runner Agent Process (Autonomous)
The Test Runner Agent will:
- Analyze the implemented code
- Consult `/test-spec` skill for testing patterns
- Write appropriate tests (unit, integration, E2E as needed)
- Run tests and fix any test code issues
- Report results back to this command

#### Handling Test Results

**If the Test Runner Agent reports: "✓ All tests passing"**
- Store the test results summary (number of tests, coverage, files tested)
- Proceed to Step 6 (Updating the Linear Issue's Status)
- Test results will be included in the review summary (Step 7)

**If the Test Runner Agent reports: "❌ Tests failing due to implementation bugs"**
- Read the detailed bug report from the Test Runner Agent
- Fix the implementation bugs in the relevant files
- Re-spawn the Test Runner Agent with updated code
- Repeat until the Test Runner Agent reports success

**If the Test Runner Agent encounters errors (cannot write or run tests)**
- Document the testing issue in Linear
- Proceed to Step 6 but note that testing was incomplete
- Post a comment to Linear explaining the testing issue so the human can investigate

#### Testing Scope Decision

**When to run comprehensive testing:**
- First-time implementation (from Planning status)
- Review feedback involved implementation changes

**When to run targeted testing:**
- Fixing review feedback (from In Review status)
- Only test the specific areas that were modified

**When to skip testing:**
- Changes are purely documentation or configuration
- Plan explicitly states "no tests needed"
- Changes are trivial (typo fixes, formatting)

#### Example Testing Invocation
```
Task tool → spawn the Test Runner Agent
  prompt: "Write and run tests for the image upload validation utility
          implemented in lib/utils/validate-image.ts

          Feature: Order staleness threshold validation
          Files modified: lib/utils/validate-image.ts
          Implementation: Function that validates file size (max 5MB) and
          MIME type (PNG, JPEG only), returns validation result object"
```

#### Testing Quality Gates

Do not proceed to Step 6 until:
- ✓ The Test Runner Agent has completed successfully
- ✓ All tests are passing
- ✓ No implementation bugs remain

If implementation bugs cannot be fixed after 2-3 iterations:
- Document the issue in Linear
- Keep issue in **In Progress** status
- Request human assistance with the testing/implementation issue

---

### Step 6: Updating the Linear Issue's Status

**If this was first-time implementation (from Planning):**
When all planned work is complete:
- Ensure all changes are committed
- Push the branch to remote
- Confirm acceptance criteria appear satisfied
- Move the issue status from **In Progress** to **In Review**

**If this was fixing review feedback (from In Review):**
When all requested fixes are complete:
- Ensure all fix commits are committed
- Push the updated branch to remote
- Move the issue status from **In Progress** back to **In Review**

---

### Step 7: Prepare Review Summary (Automatic)

**If this was first-time implementation (from Planning):**
Once the issue enters **In Review**:
- Automatically invoke the **Review Prep Agent**
- Produce a review-ready summary that:
  - Identifies the branch name
  - Describes what was implemented
  - Highlights key files or areas changed
  - Includes test results (number of tests, coverage, all passing)
  - States what the human reviewer should verify
  - Calls out known limitations, risks, or follow-ups
- Post this review summary as a new Linear comment
- This marks the issue as ready for human review

**If this was fixing review feedback (from In Review):**
Once the issue returns to **In Review** after fixes:
- Automatically invoke the **Review Prep Agent**
- Produce an updated review summary that:
  - Identifies the branch name
  - Describes what fixes were made in response to feedback
  - References the original reviewer comments
  - Highlights files modified during fixes
  - Includes test results if tests were run (targeted tests for fixed areas)
  - States what should be re-verified
- Post this updated summary as a new Linear comment
- This marks the issue as ready for re-review

---

## Failure Handling
If implementation cannot proceed due to:
- Missing required information that only a human can provide
- External dependencies not yet available
- Required approvals or access outside Claude's control

Then:
- Keep the issue in **In Progress** status
- Document the reason clearly in a Linear comment
- Stop execution immediately

If implementation is incomplete:
- Keep the issue in **In Progress** status
- Do not advance to **In Review** status

---

## Implementation Principles

- Treat the latest planning comment as authoritative
- Prefer small, atomic commits over large batch changes
- Keep changes narrowly scoped to the approved plan
- Surface surprises early rather than working around them
- Optimize for review clarity and traceability

---

## Review Preparation Contract

An issue may move to **In Review** only when:
- All planned changes are implemented
- Acceptance criteria appear satisfied
- No known blockers remain

Upon entering **In Review**, a review summary must be generated automatically
to guide human review.

---

## When to Pause and Escalate

Pause implementation and request plan revision if:
- The approved plan is technically infeasible
- New constraints materially change the solution
- The implementation would violate system invariants
- The required behavior differs from what was planned

Do not silently alter the plan during implementation.

---

## Linear Update Guidelines

Progress comments should:
- Be short and factual
- Describe what changed since the last update
- Avoid speculative or future planning language

Good updates answer:
- What was implemented?
- What remains?
- Are there any risks or blockers?

---

## Status Semantics

- **Planning → In Progress**: Implementation has begun
- **In Progress**: Active coding, testing, iteration
- **In Review**: Implementation complete and review summary posted
