# Tests

Applies to unit, integration and end-to-end test files.

- [should] Test titles are present-tense statements of behaviour, without "should": `it("does not match a 400 reply")`, not `it("should not match a 400 reply")`.
- [should] One `describe` per unit under test. Use `it.each` or `test.each` for tables of inputs instead of copy-pasted tests.
- [should] Query the DOM by role or label (`getByRole`, `getByLabelText`), not by class name or test id, unless there is no accessible handle.
- [should] Tests don't depend on fixed timing. No arbitrary `cy.wait(ms)` or `setTimeout`; wait on a condition or a network alias.
- [should] Mocks are reset between tests, and only mock the boundary (network, storage, time), not the unit under test.
- [nit] Test constants and fixtures are named for what they represent.
