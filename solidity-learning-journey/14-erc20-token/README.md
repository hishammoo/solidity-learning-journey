# My ERC20 Token

A token with custom name and symbol.

Code: [`Mytoken.sol`](Mytoken.sol)

## How it works
- Mints 10,000 tokens to the deployer.
- The owner can mint; holders can burn their own.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `ERC20 (OpenZeppelin)` | A standard, tested token | Writing balances and transfers by hand |
| `Ownable` | Restrict functions to the owner | A manual `owner` variable and `require` |
| `inheritance` | Reuse code from a parent contract | Copying the same code into each contract |
| `constructor` | Set initial values once at deployment | A separate setup function anyone could call |
