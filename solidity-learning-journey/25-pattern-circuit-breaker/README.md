# Pattern: Circuit Breaker

Switches from a deposit phase to a withdraw phase after 30 days.

Code: [`CircuitBreaker.sol`](CircuitBreaker.sol)

## How it works
- Users deposit ETH while the status is `AllowDeposit`.
- `WithdrawCert` is meant to switch the status after 30 days and pay the user.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| enum status | Control which actions are allowed | Several booleans |
| block.timestamp | Switch phases by time | An admin switching manually |
| Update before `call` | Prevent re-entrancy | Sending ETH before updating the balance |

## Note
A classic circuit breaker is an emergency stop that pauses the contract, like an electrical breaker. This contract instead moves between phases based on time, which is closer to a State Machine.
