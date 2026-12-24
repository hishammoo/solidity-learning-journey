# Multi-level Inheritance

Normal, premium and VIP user tiers.

Code: [`MultiLevelInheritance.sol`](MultiLevelInheritance.sol)

## How it works
- `premiumUser` inherits `normalUser`.
- `vipUser` inherits `premiumUser`, so it has all the features.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `inheritance` | Reuse code from a parent contract | Copying the same code into each contract |
| `view / pure` | Mark functions that only read, or touch no state | Regular state-changing functions |
