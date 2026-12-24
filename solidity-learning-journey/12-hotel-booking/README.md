# Hotel Booking

Books and cancels rooms paid in ETH.

Code: [`HotelBooking.sol`](HotelBooking.sol)

## How it works
- `booking` takes the exact room price; `bookingCancle` refunds it.
- `Endbooking` frees a room after the end time.
- The owner can change the price and withdraw.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `modifier` | Reuse the same access check | Repeating `require` in every function |
| `event` | Record actions so apps can follow them | Reading state repeatedly to spot changes |
| `payable / msg.value` | Let the contract receive ETH | Functions that reject ETH |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `block.timestamp` | Set deadlines and time locks | Closing things manually |
| `call` | Send ETH and check the result | `transfer` / `send` with a 2300 gas limit |

## Known issues
- Refunds use the current price, not the price paid.
- The owner can withdraw money needed for refunds.
- One end time applies to all bookings.
