# Multiple Inheritance

A manager that is both an employee and has access rules.

Code: [`multipleInheritance.sol`](multipleInheritance.sol)

## How it works
- `Manager` inherits from `Employee` and `AccessControl`.
- It gets their functions and adds its own `role`.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `inheritance` | Reuse code from a parent contract | Copying the same code into each contract |
| `view / pure` | Mark functions that only read, or touch no state | Regular state-changing functions |

## Known issues
- The "permissions" messages are text only; no access is actually restricted.
