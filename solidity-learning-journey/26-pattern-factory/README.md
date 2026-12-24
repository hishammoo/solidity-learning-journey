# Pattern: Factory

One contract creates and manages many `Car` contracts.

Code: [`FactoryPattern.sol`](FactoryPattern.sol)

## How it works
- `CreateNewCar` deploys a new `Car` and stores it.
- `getModel` and `setModel` reach a car by its index.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `new` keyword | Deploy contracts from a contract | Deploying each one manually |
| Array of contracts | Keep track of created contracts | Saving addresses off-chain |
| require | Reject an invalid index | A generic out-of-bounds error |
