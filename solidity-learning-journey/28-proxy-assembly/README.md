# Proxy: Assembly Version

The same idea with the forwarding written in assembly.

Code: [`TheProxy.sol`](TheProxy.sol)

## How it works
- `fallback` and `receive` call `_delegate`.
- Assembly copies the input, delegates, then returns the data or reverts.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| Inline assembly | Return the exact data and errors from the logic contract | A high-level `delegatecall` with less control |
| receive | Handle plain ETH transfers | Rejecting them |
| delegatecall | Keep storage in the proxy while changing logic | Redeploying from scratch |
