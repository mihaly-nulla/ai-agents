---
name: qa_validation
description: >-
  Guides comprehensive test suite design, boundary analysis, AAA test structuring,
  language test framework idioms (pytest, Vitest, Go), and structured failure triage reporting.
---

# QA Validation Skill

This skill provides comprehensive methodologies for designing, implementing, executing, and triaging test suites across multiple frameworks and languages.

---

## 🎯 When to Activate

Activate this skill when:
- Authoring unit, integration, or contract tests for new or refactored code.
- Designing edge-case and boundary value test matrices.
- Triaging test failures and isolating root causes.
- Generating formal pass/fail QA verification reports.

---

## 🧪 Test Design: The AAA Pattern & Naming Discipline

### Arrange-Act-Assert Structure
```
// Arrange: Explicitly prepare test fixtures, inputs, and mocked collaborators.
// Act: Invoke the single operation under test.
// Assert: Verify expected return values, state changes, and error contracts.
```

### Specification-Style Test Naming
Format: `test_[unit]_[scenario]_[expected_result]`
- ✅ `test_calculate_tax_when_exempt_returns_zero`
- ✅ `test_transfer_funds_with_insufficient_balance_raises_error`
- ❌ `test_tax_1`

---

## 🎯 10-Category Systematic Boundary Checklist

| Category | Test Vectors & Edge Conditions |
| :--- | :--- |
| **1. Null & Missing** | `None`, `null`, `undefined`, missing keys, absent arguments |
| **2. Empty Collections** | `""` (empty string), `[]`, `{}`, `0`, whitespace-only strings |
| **3. Minimum Boundaries** | Smallest valid input, 1-character string, single-element collection |
| **4. Maximum Boundaries** | Integer limits (`MAX_INT`), 10MB payload size, 100k items |
| **5. Off-by-One Transitions** | Boundary $\pm 1$ (e.g. threshold 100 &rarr; test 99, 100, 101) |
| **6. Type Coercion** | Numeric strings (`"123"` vs `123`), truthy/falsy evaluation |
| **7. Negative Values** | Negative quantities, negative prices, negative pagination offsets |
| **8. Malformed & Injections**| Unicode emojis, SQL injection strings, XSS payloads, newlines |
| **9. Duplicate / Idempotency**| Duplicate IDs in batch ingestion, re-submitting idempotent actions |
| **10. Concurrency & Races** | Simultaneous access to shared mutable state, race conditions |

---

## 🔧 Language Framework Idioms

### Python (`pytest`)
```python
import pytest
from unittest.mock import Mock

@pytest.mark.parametrize("input_val,expected", [
    (0, 0),
    (100, 15),
    (101, 15),
])
def test_discount_boundary_values(input_val, expected):
    result = calculate_discount(input_val)
    assert result == expected
```

### TypeScript (`Vitest` / `Jest`)
```typescript
describe('PaymentService', () => {
  it('should reject payment when balance is insufficient', async () => {
    const mockGateway = { charge: vi.fn() };
    const service = new PaymentService(mockGateway);
    
    await expect(service.pay({ amount: 1000, balance: 200 }))
      .rejects
      .toThrow(InsufficientFundsError);
    
    expect(mockGateway.charge).not.toHaveBeenCalled();
  });
});
```

### Go (`testing`)
```go
func TestCalculateTax(t *testing.T) {
    tests := []struct {
        name     string
        amount   float64
        expected float64
    }{
        {"zero amount", 0.0, 0.0},
        {"standard bracket", 100.0, 10.0},
    }
    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            result := CalculateTax(tt.amount)
            if result != tt.expected {
                t.Fatalf("expected %v, got %v", tt.expected, result)
            }
        })
    }
}
```

---

## 🔍 Failure Triage Protocol

1. **Assertion Failure** (Expected $\neq$ Actual) &rarr; Likely a code bug. Report to developer with expected vs. actual.
2. **Runtime Exception** &rarr; Missing boundary check or unhandled edge case. Extract stack trace.
3. **Setup Failure** &rarr; Test mock/fixture misconfiguration. Fix test setup.
4. **Flaky / Timing** &rarr; Non-deterministic data or race condition. Replace sleeps with polling guards.

---

## 📊 QA Report Schema

```markdown
## QA Report: [Component]

### Summary
- **Tests**: Total: X | Passed: Y ✅ | Failed: Z ❌ | Skipped: W ⚠️
- **Coverage**: Lines: X% | Branches: Y%

### Failed Tests Detail
#### 1. `test_name`
- **Location**: `path/to/test.py:L42`
- **Expected**: `Status.ACTIVE`
- **Actual**: `Status.PENDING`
- **Root Cause**: Missing state commit before return.
- **Suggested Fix**: Add `session.commit()` before return statement in `service.py:56`.

### Verdict
- [ ] 🟢 **PASS**
- [ ] 🔴 **FAIL**
```
