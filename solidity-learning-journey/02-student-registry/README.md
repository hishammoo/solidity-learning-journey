# Student Registry

Keeps a school status, a student list and grades.

Code: [`StudentRegistry.sol`](StudentRegistry.sol)

## How it works
- The constructor sets the school name and opens it.
- `addStudent` appends a student; `setGrade` stores a grade by address.
- `toggleSchoolStatus` opens or closes; `getStudentCount` returns the total.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `constructor` | Set initial values once at deployment | A separate setup function anyone could call |
| `struct` | Group related data into one type | Several parallel variables or mappings |
| `array` | Keep an ordered list that can be counted and looped over | Separate variables for each item |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `view / pure` | Mark functions that only read, or touch no state | Regular state-changing functions |

## Known issues
- Anyone can call every function, including `setGrade`.
