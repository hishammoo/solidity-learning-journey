# Token Vault with Time Lock

Deposits, locks and internal transfers of a token.

Code: [`TokensMarketplace.sol`](TokensMarketplace.sol)

## How it works
- Approve the contract, then `deposit`.
- `lockAccount` locks your balance for up to 90 days and can only extend the lock.
- After unlocking you can `withdraw` or `tokenTransfer` to another internal balance.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `IERC20` | Talk to any ERC20 token by its address | Handling only ETH |
| `SafeERC20` | Handle token transfers that fail or return no value | Calling `transfer` and checking the result by hand |
| `ReentrancyGuard` | Block a function from being re-entered | Relying only on updating state before external calls |
| `struct` | Group related data into one type | Several parallel variables or mappings |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `event` | Record actions so apps can follow them | Reading state repeatedly to spot changes |
| `block.timestamp` | Set deadlines and time locks | Closing things manually |

## Known issues
- Despite the name, there is no buying or selling.
