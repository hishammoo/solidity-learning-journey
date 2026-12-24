# Token Bank

Deposit and withdraw an ERC20 token.

Code: [`bankTokens.sol`](bankTokens.sol)

## How it works
- Deploy `HeshToken`, then `BankTokens` with its address.
- Approve the bank, then `deposit`; `withdraw` returns tokens.
- Amounts are in the smallest token unit.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `IERC20` | Talk to any ERC20 token by its address | Handling only ETH |
| `SafeERC20` | Handle token transfers that fail or return no value | Calling `transfer` and checking the result by hand |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `event` | Record actions so apps can follow them | Reading state repeatedly to spot changes |
| `immutable / constant` | Fix values permanently and save gas | Regular state variables |
| `Ownable` | Restrict functions to the owner | A manual `owner` variable and `require` |
