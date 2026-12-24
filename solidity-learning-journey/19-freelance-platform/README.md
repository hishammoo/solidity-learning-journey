# Freelance Escrow Platform

Holds a client’s payment until the work is approved.

Code: [`freeLancePlatForm.sol`](freeLancePlatForm.sol)

## How it works
- Client funds a job with `createJop`.
- Freelancer calls `SubmitJop`; client calls `approveJop`, or the freelancer claims after 7 days.
- A 3% fee is taken; missed deadlines can be refunded.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `enum` | Give states readable names | Numbers or several booleans |
| `struct` | Group related data into one type | Several parallel variables or mappings |
| `IERC20` | Talk to any ERC20 token by its address | Handling only ETH |
| `SafeERC20` | Handle token transfers that fail or return no value | Calling `transfer` and checking the result by hand |
| `ReentrancyGuard` | Block a function from being re-entered | Relying only on updating state before external calls |
| `Math.mulDiv` | Calculate percentages precisely without intermediate overflow | Manual `a * b / c` |
| `immutable / constant` | Fix values permanently and save gas | Regular state variables |
| `event` | Record actions so apps can follow them | Reading state repeatedly to spot changes |

## Known issues
- Refunded jobs are marked `Completed`, not `Refunded`.
