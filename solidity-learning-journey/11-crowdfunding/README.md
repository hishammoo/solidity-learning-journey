# Crowdfunding

Collects ETH toward a 10 ETH goal in 5 days.

Code: [`Crowdfunding.sol`](Crowdfunding.sol)

## How it works
- `deposit` records each contribution before the deadline.
- `withdarw` is meant to send the funds to the owner if the goal is reached.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `payable / msg.value` | Let the contract receive ETH | Functions that reject ETH |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `block.timestamp` | Set deadlines and time locks | Closing things manually |
| `constructor` | Set initial values once at deployment | A separate setup function anyone could call |
| `require` | Stop the transaction when a condition is not met | `if` checks that fail silently |
| `call` | Send ETH and check the result | `transfer` / `send` with a 2300 gas limit |

## Known issues
- There are no refunds for contributors.
