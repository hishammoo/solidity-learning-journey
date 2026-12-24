# Transparent Upgradeable Proxy

A transparent proxy built by hand.

Code: [`TransparentProxy.sol`](TransparentProxy.sol)

## How it works
- `BuggyProxy` shows the naive approach: its variables collide with the logic contract’s slots.
- `Proxy` keeps admin and implementation in EIP-1967 slots.
- The admin gets the admin functions; everyone else is forwarded.
- `ProxyAdmin` manages upgrades.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| EIP-1967 slots | Avoid storage collisions | Normal state variables in slots 0 and 1 |
| `ifAdmin` modifier | Separate admin calls from user calls to avoid selector clashes | One shared function space |
| ProxyAdmin | Let one account manage upgrades and still use the logic | The admin being unable to reach the logic |
| StorageSlot library | Read and write a chosen slot | Repeating assembly |
