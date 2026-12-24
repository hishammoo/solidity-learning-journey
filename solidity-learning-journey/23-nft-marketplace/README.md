# NFT Marketplace

Lists, buys and cancels NFT sales for ETH.

Code: [`NFTsMarketplace.sol`](NFTsMarketplace.sol)

## How it works
- Mint from `NFTCollection`, then approve the marketplace.
- `listItem` sets a price; `buyItem` transfers the NFT.
- Sellers collect ETH with `withdrawProceeds`.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `IERC721 + approvals` | Let a marketplace move an NFT with the owner’s permission | Sending the NFT to the contract first |
| `nested mapping` | Look up a listing by NFT address and token ID | A list to search through |
| `Pull payments` | Sellers withdraw their ETH themselves | Sending ETH during the sale, which can block it |
| `Custom nonReentrant` | Block re-entry and understand how the guard works | Relying only on update order |
| `event` | Record actions for apps | Reading state repeatedly |
| `Ownable` | Restrict functions to the owner | A manual `owner` variable and `require` |

## Known issues
- If a listed NFT is transferred elsewhere, the old listing stays until the old seller cancels it, so the new owner cannot list it.
