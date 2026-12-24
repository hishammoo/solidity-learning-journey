# Pattern: Role-Based Access Control

An agency where each action needs a specific role.

Code: [`AccessControl.sol`](AccessControl.sol)

## How it works
- Roles are `bytes32` hashes such as `SELLER` and `EDITOR`.
- The deployer is admin and can call `grantRole` / `revokeRole`.
- `onlyRole` blocks callers without the role.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| AccessControl (OpenZeppelin) | Give different permissions to different accounts | A single `onlyOwner` |
| keccak256 role IDs | Create a unique ID for each role | Hand-written enums and mappings |
| modifier `onlyRole` | Check the role in one place | Repeating `require` |
