# Event Tickets

Sells 10 tickets for 0.1 ETH within 3 days.

Code: [`eventTickts.sol`](eventTickts.sol)

## How it works
- `reservation` sells one ticket for the exact price.
- `reservationCancle` refunds it before the deadline, updating state before sending ETH.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `payable / msg.value` | Let the contract receive ETH | Functions that reject ETH |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `block.timestamp` | Set deadlines and time locks | Closing things manually |
| `require` | Stop the transaction when a condition is not met | `if` checks that fail silently |
| `call` | Send ETH and check the result | `transfer` / `send` with a 2300 gas limit |

## Known issues
- There is no function to withdraw ticket sales.
