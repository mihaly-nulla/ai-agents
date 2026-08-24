---
name: qa_validation
description: >-
  Guides the QA/Tester agent on comprehensive test design, boundary analysis, test execution,
  failure triage, and structured reporting. Provides framework-specific testing conventions
  and the Arrange-Act-Assert methodology. Activate when writing or running tests.
---

# QA Validation Skill

This skill is the QA/Tester agent's testing playbook. It provides structured processes for designing test cases, executing test suites, triaging failures, and producing reports that the Orchestrator and Developer can act on immediately.

---

## 🎯 When to Activate

Use this skill when:
- Writing unit, integration, or end-to-end tests for new or modified code.
- Running existing test suites and analyzing the output.
- Triaging test failures to determine if the bug is in the code or the test.
- Producing pass/fail reports for the Orchestrator.

---

## 🧪 Test Design Methodology

### The Arrange-Act-Assert (AAA) Pattern
Every test function follows this three-part structure:

```
Arrange  →  Set up the test data, mocks, and environment.
Act      →  Call the function/method under test.
Assert   →  Verify the result matches expectations.
```

**Rules**:
- Each test has **one Act** and **one logical assertion** (multiple `assert` calls are fine if they verify one behavior).
- The **Arrange** section should be explicit — no hidden setup in base classes or global fixtures that the reader can't see.
- If **Arrange** is complex (> 10 lines), extract a factory/builder helper.

### Test Naming Convention
Tests must be readable as specifications. Use this format:
```
test_[unit]_[scenario]_[expected_result]
```

**Examples**:
- `test_calculate_discount_when_order_exceeds_100_returns_15_percent`
- `test_login_with_invalid_password_returns_401_unauthorized`
- `test_parse_csv_with_empty_file_returns_empty_list`

---

## 🎯 Systematic Test Case Generation

### Category-Based Test Matrix
For every function/endpoint under test, systematically generate cases from these categories:

| Category | Description | Example Cases |
| :--- | :--- | :--- |
| **Happy Path** | Normal, expected inputs and flows | Valid user creation, successful payment |
| **Boundary Values** | Inputs at the edges of valid ranges | Min length password, max page size, exactly 0 |
| **Empty / Null** | Absent or blank inputs | `null`, `""`, `[]`, `{}`, `undefined` |
| **Invalid Types** | Wrong data types or formats | String where int expected, malformed email |
| **Negative / Inverse** | Opposite of the happy path | Unauthorized user, expired token, insufficient funds |
| **Duplicate / Idempotent** | Repeated operations | Creating same user twice, double-submitting a form |
| **Concurrent / Race** | Parallel operations on shared state | Two users purchasing the last item simultaneously |
| **Large Scale** | Inputs at volume | 10,000 items in a list, 1MB request body |
| **Error Recovery** | System behavior after failures | Retry after timeout, state after rollback |

### Input Domain Analysis
For each parameter of a function, identify:
1. **Valid equivalence classes**: Groups of inputs that should produce the same behavior.
2. **Invalid equivalence classes**: Groups of inputs that should trigger error handling.
3. **Boundary points**: The exact values where behavior transitions (e.g., `age=17` vs `age=18`).

---

## 🔧 Framework-Specific Conventions

### Python (pytest)
```python
# File naming: test_<module>.py
# Test naming: test_<function>_<scenario>_<expected>
# Fixtures for shared setup
# parametrize for data-driven tests

import pytest
from unittest.mock import Mock, patch

@pytest.fixture
def user_repository():
    return Mock(spec=UserRepository)

@pytest.mark.parametrize("amount,expected_discount", [
    (50.0, 0.0),
    (100.0, 0.0),
    (100.01, 15.0),
])
def test_calculate_discount_threshold_boundary(amount, expected_discount):
    result = calculate_discount(amount)
    assert result == expected_discount
```

### TypeScript / JavaScript (Jest / Vitest)
```typescript
// File naming: <module>.test.ts or <module>.spec.ts
// describe blocks for grouping, it/test for individual cases
// jest.mock() for module mocking

describe('UserService', () => {
  describe('createUser', () => {
    it('should hash the password before saving', async () => {
      const mockRepo = { save: jest.fn() };
      const service = new UserService(mockRepo);
      
      await service.createUser({ email: 'test@test.com', password: 'secret' });
      
      expect(mockRepo.save).toHaveBeenCalledWith(
        expect.objectContaining({
          password: expect.not.stringContaining('secret'),
        })
      );
    });
  });
});
```

### Go (testing)
```go
// File naming: <module>_test.go (same package)
// Table-driven tests are idiomatic
// Use testify/assert for readable assertions

func TestCalculateDiscount(t *testing.T) {
    tests := []struct {
        name     string
        amount   float64
        expected float64
    }{
        {"below threshold", 50.0, 0.0},
        {"at threshold", 100.0, 0.0},
        {"above threshold", 100.01, 15.0},
    }
    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            result := CalculateDiscount(tt.amount)
            assert.Equal(t, tt.expected, result)
        })
    }
}
```

---

## 🔍 Failure Triage Protocol

When tests fail, follow this triage sequence:

### Step 1: Classify the Failure
| Failure Type | Symptoms | Action |
| :--- | :--- | :--- |
| **Assertion Failure** | Expected X, got Y | Likely a code bug. Report to Developer. |
| **Runtime Error** | Exception/panic during Act phase | Missing null check, type error, or unhandled edge case in code. |
| **Setup Failure** | Error during Arrange phase | Test infrastructure issue (mock misconfigured, fixture broken). Fix the test. |
| **Timeout** | Test hangs or exceeds time limit | Deadlock, infinite loop, or missing mock for network call. Investigate. |
| **Flaky** | Passes sometimes, fails other times | Race condition, time-dependent logic, or non-deterministic data. Flag explicitly. |

### Step 2: Determine Responsibility
- **Code is wrong, test is right**: Report to the Developer with exact failure details and a suggested fix.
- **Test is wrong, code is right**: Fix the test yourself. Note what was incorrect in the test.
- **Both are wrong**: Report both issues separately with clear labels.
- **Unclear**: Reproduce the failure, add diagnostic logging, and investigate further before reporting.

### Step 3: Document the Failure
Every failure report must include these five elements:
1. **Test Name**: Full qualified name (e.g., `tests/test_auth.py::test_login_expired_token_returns_401`).
2. **Expected Result**: What the test asserted should happen.
3. **Actual Result**: What actually happened (with exact values).
4. **Stack Trace**: The full error output, formatted in a code block.
5. **Root Cause Hypothesis**: Your best assessment of why it failed.

---

## 📊 Report Structure

### Pass Report
```markdown
## QA Report: [Component]

### Summary
✅ **ALL TESTS PASSED**
- Total: X | Passed: X | Failed: 0 | Skipped: 0
- Duration: Xs

### Coverage Highlights
- [Module A]: 95% line coverage
- [Module B]: 88% line coverage

### Edge Cases Validated
- Null input handling ✅
- Boundary values (min/max) ✅
- Error propagation ✅
```

### Fail Report
```markdown
## QA Report: [Component]

### Summary
🔴 **X TESTS FAILED** — Blocking issues found.
- Total: X | Passed: Y | Failed: Z | Skipped: W

### Failed Tests

#### 1. `test_create_user_duplicate_email_returns_conflict`
- **Expected**: HTTP 409 Conflict
- **Actual**: HTTP 500 Internal Server Error
- **Stack Trace**:
  ```
  sqlalchemy.exc.IntegrityError: (psycopg2.errors.UniqueViolation)
  duplicate key value violates unique constraint "users_email_key"
  ```
- **Root Cause**: `UserService.create()` does not catch `IntegrityError` — it propagates as an unhandled 500.
- **Suggested Fix**: Add a try/except for `IntegrityError` in `user_service.py:create()` and raise a domain `DuplicateEmailError`.

### Verdict
🔴 FAIL — 1 critical issue requires Developer fix before merge.
```
