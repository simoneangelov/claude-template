# Test Specification

**Purpose**: Testing standards and patterns for [PROJECT_NAME]

---

## Testing Decision Matrix

| Feature Type | Unit Tests | Integration Tests | E2E Tests (Playwright) |
|--------------|------------|-------------------|------------------------|
| Utility function | ✓ Required | - | - |
| Form validation | ✓ Required | ✓ Recommended | ✓ Recommended |
| UI component | ✓ Required | - | ✓ If user-facing |
| API route | - | ✓ Required | ✓ Required |
| Email sending | - | ✓ Required (mocked) | ✓ Optional |
| Whop iframe | - | ✓ Required | ✓ Required |

---

## Test File Organization

### File Naming Conventions
- Unit/integration tests: `{filename}.test.ts` or `{filename}.spec.ts`
- Place test file next to the source file it tests
- E2E tests: `playwright/{feature}.spec.ts`

### Directory Structure
```
lib/
  utils/
    validate-image.ts
    validate-image.test.ts   ← Unit test next to source
app/
  api/
    orders/
      route.ts
      route.test.ts          ← Integration test for API
playwright/
  stale-orders.spec.ts       ← E2E test
```

---

## Testing Patterns by Feature Type

### 1. Utility Functions

**Pattern**: Test pure logic, edge cases, error handling

**Example**: Image validation utility
```typescript
describe('validateImage', () => {
  describe('Valid inputs', () => {
    it('should accept PNG files under 5MB', () => { ... })
    it('should accept JPEG files under 5MB', () => { ... })
  })

  describe('File size validation', () => {
    it('should reject files over 5MB', () => { ... })
    it('should include actual size in error message', () => { ... })
  })

  describe('MIME type validation', () => {
    it('should reject unsupported formats', () => { ... })
    it('should include allowed types in error', () => { ... })
  })

  describe('Edge cases', () => {
    it('should handle empty files', () => { ... })
    it('should prioritize checks correctly', () => { ... })
  })
})
```

**Key test cases**:
- ✓ Happy path (valid inputs)
- ✓ Boundary conditions (exactly at limit)
- ✓ Invalid inputs (over limit, wrong type)
- ✓ Error messages (user-friendly + dev-friendly)
- ✓ Edge cases (empty, null, unexpected types)

---

### 2. Form Components

**Pattern**: Test required fields, validation logic, error display, submission

**Example**: Connect/onboarding form component
```typescript
describe('ConnectForm', () => {
  it('should render all required fields', () => { ... })
  it('should show error for empty required fields', () => { ... })
  it('should validate field formats', () => { ... })
  it('should validate credentials', () => { ... })
  it('should submit form with valid data', () => { ... })
})
```

**Key test cases**:
- ✓ All required fields present
- ✓ Field-level validation (email, date, etc.)
- ✓ Error message display
- ✓ Form submission with valid data
- ✓ Form submission with invalid data
- ✓ Conditional field requirements (based on notification type)

---

### 3. UI Components (Non-form)

**Pattern**: Test rendering, user interactions, accessibility

**Example**: Button component
```typescript
describe('Button', () => {
  it('should render with label', () => { ... })
  it('should call onClick when clicked', () => { ... })
  it('should be disabled when disabled prop is true', () => { ... })
  it('should have accessible name', () => { ... })
})
```

**Key test cases**:
- ✓ Renders correctly
- ✓ User interactions work (click, hover, etc.)
- ✓ Props control behavior
- ✓ Accessibility (ARIA labels, keyboard navigation)

---

### 4. API Routes

**Pattern**: Test request/response handling, validation, error cases

**Example**: Core feature API route
```typescript
describe('POST /api/feature/action', () => {
  it('should return 200 with valid request', () => { ... })
  it('should return 400 for missing fields', () => { ... })
  it('should return 500 on service error', () => { ... })
  it('should validate authentication', () => { ... })
})
```

**Key test cases**:
- ✓ Valid request → success response
- ✓ Invalid request → 400 with error
- ✓ Server error → 500 with error
- ✓ Authentication/authorization
- ✓ Rate limiting (if applicable)

---

### 5. Email Sending

**Pattern**: Mock email provider, test error handling, retry logic

**Mocking pattern**:
```typescript
import { vi } from 'vitest'

// Mock the email client
vi.mock('@/lib/email-client', () => ({
  sendStatusEmail: vi.fn().mockResolvedValue({
    success: true,
    messageId: 'msg_123',
  }),
}))
```

**Key test cases**:
- ✓ Successful email send with mocked response
- ✓ API failure handling
- ✓ Rate limit handling
- ✓ Template rendering
- ✓ Retry logic (if implemented)

---

### 6. Whop Iframe Integration

**Pattern**: Test postMessage communication, auth flow, error handling

**Key test cases**:
- ✓ PostMessage sent to parent
- ✓ PostMessage received from parent
- ✓ Authentication flow
- ✓ User data retrieval
- ✓ Error handling for iframe context

---

## E2E Testing with Playwright

### When to Write E2E Tests
- Critical user journeys (Shopify connect → stale order review → send email)
- Cross-page workflows
- Iframe integration testing
- Visual verification of UI

### E2E Test Pattern
```typescript
test.describe('Stale Order Notification Flow', () => {
  test('should display stale orders and allow email send', async ({ page }) => {
    await page.goto('/orders')

    // Verify stale orders are listed
    const staleOrders = page.locator('[data-testid="stale-order-row"]')
    await expect(staleOrders.first()).toBeVisible()

    // Click send email button
    await page.locator('[data-testid="send-email-btn"]').first().click()

    // Verify success confirmation
    await expect(page.locator('text=/Email sent/i')).toBeVisible()
  })

  test('should show error when email fails to send', async ({ page }) => {
    await page.goto('/orders')

    // Trigger a failed email send
    await page.locator('[data-testid="send-email-btn"]').first().click()

    // Verify error message
    await expect(page.locator('text=/Failed to send/i')).toBeVisible()
  })
})
```

### Playwright Best Practices
- Use `data-testid` attributes for stable selectors
- Wait for network idle before assertions: `await page.waitForLoadState('networkidle')`
- Use visual verification with Playwright MCP when needed
- Test both success and error paths
- Verify console errors: capture console messages and assert no errors

---

## Mocking Patterns

### External APIs
```typescript
import { vi } from 'vitest'

// Mock fetch
global.fetch = vi.fn().mockResolvedValue({
  ok: true,
  json: async () => ({ data: 'mocked' }),
})
```

### Third-party SDK
```typescript
vi.mock('third-party-sdk', () => ({
  Client: vi.fn().mockImplementation(() => ({
    getData: vi.fn().mockResolvedValue({
      id: 'id123',
      email: 'test@example.com',
    }),
  })),
}))
```

### File objects (for upload testing)
```typescript
const createMockFile = (
  size: number,
  type: string,
  name = 'test.png'
): File => {
  const blob = new Blob(['x'.repeat(size)], { type })
  return new File([blob], name, { type })
}
```

---

## Code Coverage Expectations

### Target Coverage
- Overall: 80%+
- Critical paths (validation, API routes): 90%+
- Utility functions: 95%+
- UI components: 70%+ (focus on logic, not rendering)

### What NOT to test
- Third-party libraries
- Next.js framework code
- Simple type definitions
- Auto-generated files

---

## Test Naming Conventions

### Structure
```
describe('{Component/Function name}', () => {
  describe('{Feature/Behavior}', () => {
    it('should {expected behavior}', () => { ... })
  })
})
```

### Good examples
- ✓ `should accept PNG files under 5MB`
- ✓ `should return 400 for missing required fields`
- ✓ `should show error message when file is too large`

### Bad examples
- ✗ `test validation` (too vague)
- ✗ `works correctly` (not descriptive)
- ✗ `edge case 1` (not specific)

---

## Assertion Patterns

### Use descriptive matchers
```typescript
// Good
expect(result.valid).toBe(true)
expect(result.error.code).toBe('FILE_TOO_LARGE')
expect(page.locator('text=/error/i')).toBeVisible()

// Bad
expect(result).toBeTruthy()  // What is truthy?
expect(result.error).toBeDefined()  // What should it be?
```

### Test both success and failure
```typescript
// Test success
const validResult = validateImage(validFile)
expect(validResult.valid).toBe(true)

// Test failure
const invalidResult = validateImage(invalidFile)
expect(invalidResult.valid).toBe(false)
expect(invalidResult.error.code).toBe('FILE_TOO_LARGE')
```

---

## Critical Test Scenarios

> This section has not been set up yet. Run the setup prompt from `SETUP.md` to populate it with critical test scenarios specific to your project.

---

## Running Tests

### Commands
```bash
# Unit/integration tests
pnpm test              # Watch mode
pnpm vitest run        # Run once
pnpm test:coverage     # With coverage report

# E2E tests
pnpm test:e2e          # Headless
pnpm test:e2e:ui       # With UI
```

### Test runner workflow
1. Write tests based on this spec
2. Run unit tests first (`pnpm vitest run`)
3. Fix any test code issues
4. If tests fail due to implementation → report back to main agent
5. Run E2E tests if applicable (`pnpm test:e2e`)
6. Use Playwright MCP for visual verification if needed

---

## Notes for the Test Runner Agent

When writing tests:
1. **Read this spec first** to understand patterns
2. **Analyze the feature** being tested
3. **Choose appropriate test type** (unit, integration, E2E)
4. **Follow naming conventions** for test files and test cases
5. **Test both success and failure paths**
6. **Include edge cases**
7. **Use descriptive assertions**
8. **Mock external dependencies** (APIs, Whop SDK, email provider, Shopify)
9. **Only fix test code** - never modify implementation
10. **Report implementation bugs** to main agent with file:line

When tests fail:
- If test code is wrong → fix it
- If implementation is wrong → report back with:
  - File path and line number
  - Expected behavior
  - Actual behavior
  - Specific test case that failed
