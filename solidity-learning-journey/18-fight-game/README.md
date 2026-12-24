# Turn-based Fight Game

Two players pay tokens and fight; the winner takes the pot.

Code: [`fightGame.sol`](fightGame.sol)

## How it works
- Create a character, then challenge another player.
- The opponent accepts or rejects within 10 seconds.
- Players take turns: `attack`, `defense` or `heal`.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `enum` | Give states readable names | Numbers or several booleans |
| `struct` | Group related data into one type | Several parallel variables or mappings |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `modifier` | Reuse the same access check | Repeating `require` in every function |
| `event` | Record actions so apps can follow them | Reading state repeatedly to spot changes |
| `SafeERC20` | Handle token transfers that fail or return no value | Calling `transfer` and checking the result by hand |
| `ReentrancyGuard` | Block a function from being re-entered | Relying only on updating state before external calls |
| `immutable / constant` | Fix values permanently and save gas | Regular state variables |
