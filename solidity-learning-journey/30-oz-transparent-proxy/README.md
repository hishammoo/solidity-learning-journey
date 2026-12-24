# Transparent Proxy with OpenZeppelin

An upgradeable counter using OpenZeppelin.

Code: [`OZtransparentProxy.sol`](OZtransparentProxy.sol)

## How it works
- `counterProxy` points to `counterV1` and calls `initialize`.
- The created `ProxyAdmin` upgrades it to `counterV2`.
- `number` is preserved. Full steps are at the end of the file.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| TransparentUpgradeableProxy | A tested proxy implementation | Writing the proxy by hand |
| Initializable | Set up state through the proxy, only once | A constructor, which does not affect proxy storage |
| _disableInitializers | Stop anyone initializing the logic contract directly | Leaving it open |
