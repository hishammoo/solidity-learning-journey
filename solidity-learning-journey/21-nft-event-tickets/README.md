# NFT Event Tickets

Events where each ticket is an NFT.

Code: [`EventTickets.sol`](EventTickets.sol)

## How it works
- Anyone can create an event and becomes its organizer.
- The organizer issues tickets before the start time, up to the maximum.
- During the event, `checkIn` marks a ticket once.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `ERC721 (OpenZeppelin)` | A standard for unique tokens (NFTs) | Mappings and ownership logic written by hand |
| `Contract deploying a contract` | The manager is the only one allowed to mint | Deploying separately and linking addresses by hand |
| `_safeMint` | Avoid sending NFTs to contracts that cannot handle them | `_mint`, with no receiver check |
| `struct` | Group related data | Several parallel mappings |
| `mapping` | Look up data by ID or address | Looping over arrays |
| `event` | Record actions for apps | Reading state repeatedly |
| `immutable` | Set once at deployment and save gas | A regular state variable |
