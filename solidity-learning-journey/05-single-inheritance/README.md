# Single Inheritance

A bank account and a savings account built on it.

Code: [`singleInheritance.sol`](singleInheritance.sol)

## How it works
- `bankAccount` handles ETH deposits and withdrawals.
- `savingAccount` inherits it and calculates 5% interest (calculation only, nothing is paid).

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `inheritance` | Reuse code from a parent contract | Copying the same code into each contract |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `payable / msg.value` | Let the contract receive ETH | Functions that reject ETH |
| `require` | Stop the transaction when a condition is not met | `if` checks that fail silently |
| `call` | Send ETH and check the result | `transfer` / `send` with a 2300 gas limit |
