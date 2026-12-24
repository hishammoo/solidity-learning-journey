# Abstract Contract: Shipments

Three shipment types from one template.

Code: [`abstractontract.sol`](abstractontract.sol)

## How it works
- `Theshipment` stores the type and declares `typeOfShipment`.
- Each child passes its name to the constructor and returns its own cost.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `abstract` | Define a shared template that children must complete | Unrelated contracts with repeated code |
| `virtual / override` | Let a child provide its own version of a function | Differently named functions per case |
| `constructor` | Set initial values once at deployment | A separate setup function anyone could call |
| `inheritance` | Reuse code from a parent contract | Copying the same code into each contract |
