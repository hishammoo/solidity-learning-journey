# UUPS Proxy with OpenZeppelin

An upgradeable counter where the upgrade logic lives in the implementation.

Code: [`UUPSfromOZ.sol`](UUPSfromOZ.sol)

## How it works
- `CounterProxy` stores the data and calls `initialize` on deployment.
- `CounterV1` includes the upgrade function; `_authorizeUpgrade` limits it to the owner.
- Upgrading to `CounterV2` adds `decrease` and keeps `number`.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| UUPSUpgradeable | Smaller proxy with no `ProxyAdmin` | Transparent proxy with `ProxyAdmin` |
| ERC1967Proxy | Standard storage slot for the implementation | A hand-written proxy |
| OwnableUpgradeable | Set the owner through the proxy | An owner set in a constructor |
| Initializable | Set up proxy state only once | A constructor, which does not affect proxy storage |
| _disableInitializers | Lock the implementation contract itself | Leaving it open |

## Steps to run (Remix)
1. Deploy `CounterV1`.
2. Deploy `CounterProxy` with the `CounterV1` address. It calls `initialize` automatically.
3. Select `CounterV1`, paste the proxy address in `At Address` and click it.
4. Check `owner()`, call `increase()` and read `number()`.
5. Deploy `CounterV2`.
6. From the proxy instance, using the owner account, call `upgradeToAndCall(counterV2Address, "0x")`.
7. Select `CounterV2` and load it at the same proxy address.
8. Call `decrease()` and `increase()` and check that `number` was preserved.
