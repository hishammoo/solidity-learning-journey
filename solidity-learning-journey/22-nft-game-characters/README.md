# Evolving Game Characters

Character NFTs whose metadata changes on level up.

Code: [`GameCharacters.sol`](GameCharacters.sol)

## How it works
- The arena owner sets a URI for each level.
- A player mints a level 1 character.
- The owner awards XP; the player calls `levelUp` (level × 100 XP).

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `ERC721URIStorage` | Give each token its own metadata link | One shared base link or no metadata |
| `Contract deploying a contract` | The manager is the only one allowed to mint | Deploying separately and linking addresses by hand |
| `Ownable` | Restrict functions to the owner | A manual `owner` variable and `require` |
| `struct` | Group related data | Several parallel mappings |
| `mapping` | Look up data by ID or address | Looping over arrays |
| `modifier` | Reuse the same check | Repeating `require` |
| `event` | Record actions for apps | Reading state repeatedly |
