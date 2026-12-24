# Proxy: Simple Version

A first upgradeable proxy using `delegatecall`.

Code: [`SimpleProxy.sol`](SimpleProxy.sol)

## How it works
- The proxy stores the data; the logic lives in `TheOld` / `TheNew`.
- `fallback` forwards calls with `delegatecall`.
- The admin calls `UpgradeContract` to switch the logic.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| delegatecall | Run another contract’s code on the proxy’s storage | Deploying a new contract and losing the old data |
| fallback | Catch any function call and forward it | Writing each function in the proxy |
| Matching storage layout | Keep variables in the same slots across versions | Data being overwritten |
