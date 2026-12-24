# Online Shop

An admin manages products that users buy with tokens.

Code: [`onlineShop.sol`](onlineShop.sol)

## How it works
- Admin adds, edits and deletes products.
- Users approve the shop, then `buy`.
- `productReturn` refunds within 3 days.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `modifier` | Reuse the same access check | Repeating `require` in every function |
| `struct` | Group related data into one type | Several parallel variables or mappings |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `event` | Record actions so apps can follow them | Reading state repeatedly to spot changes |
| `IERC20` | Talk to any ERC20 token by its address | Handling only ETH |
| `SafeERC20` | Handle token transfers that fail or return no value | Calling `transfer` and checking the result by hand |
| `ReentrancyGuard` | Block a function from being re-entered | Relying only on updating state before external calls |
| `block.timestamp` | Set deadlines and time locks | Closing things manually |

## Known issues
- There is no function for the admin to withdraw sales.
