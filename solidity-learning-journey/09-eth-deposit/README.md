# ETH Deposit and Withdraw

A minimal ETH wallet for many users.

Code: [`Payable.sol`](Payable.sol)

## How it works
- `deposit` adds the sent ETH to your balance.
- `withdraw` checks the balance, subtracts it, then sends the ETH.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `payable / msg.value` | Let the contract receive ETH | Functions that reject ETH |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `require` | Stop the transaction when a condition is not met | `if` checks that fail silently |
| `call` | Send ETH and check the result | `transfer` / `send` with a 2300 gas limit |
