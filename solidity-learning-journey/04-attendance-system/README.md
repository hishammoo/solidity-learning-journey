# Attendance System

Records which addresses attended.

Code: [`AttendanceSystem.sol`](AttendanceSystem.sol)

## How it works
- `markAttendance` registers the caller once.
- `numOfAttend` returns the count.
- `resetAttendance` loops over attendees and clears them.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `array` | Keep an ordered list that can be counted and looped over | Separate variables for each item |
| `msg.sender` | Know who is calling | Trusting an address passed as input |
| `view / pure` | Mark functions that only read, or touch no state | Regular state-changing functions |

## Known issues
- `checkattend` overwrites its `user` input with `msg.sender`, so it only checks the caller.
- Anyone can reset the list.
