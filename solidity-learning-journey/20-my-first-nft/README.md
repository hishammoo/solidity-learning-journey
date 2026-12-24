# My First NFT

Mints NFTs with their own metadata.

Code: [`MyNFT.sol`](MyNFT.sol)

## How it works
- The owner calls `mint` with a metadata link.
- The token is minted to the owner and linked to that URI.
- `MyNFT.json` is a sample metadata file.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `ERC721 (OpenZeppelin)` | A standard for unique tokens (NFTs) | Mappings and ownership logic written by hand |
| `ERC721URIStorage` | Give each token its own metadata link | One shared base link or no metadata |
| `Metadata JSON + IPFS` | Describe the NFT (name, image, attributes) off-chain | Storing all data on-chain, which is expensive |
| `_safeMint` | Avoid sending NFTs to contracts that cannot handle them | `_mint`, with no receiver check |
| `Ownable` | Restrict functions to the owner | A manual `owner` variable and `require` |
