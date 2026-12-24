# Online Academy

A sketch of courses, students, certificates and ratings.

Code: [`OnlineAcademy.sol`](OnlineAcademy.sol)

## How it works
- Students sign up with `StudentSignUp`.
- `enrollCourse` checks availability and price.
- Certificate contracts override one abstract function; `StarsRating` implements an interface.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `struct` | Group related data into one type | Several parallel variables or mappings |
| `array` | Keep an ordered list that can be counted and looped over | Separate variables for each item |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
| `inheritance` | Reuse code from a parent contract | Copying the same code into each contract |
| `abstract` | Define a shared template that children must complete | Unrelated contracts with repeated code |
| `virtual / override` | Let a child provide its own version of a function | Differently named functions per case |
| `interface` | Define which functions a contract must expose | Informal agreement on function names |
| `modifier` | Reuse the same access check | Repeating `require` in every function |
| `event` | Record actions so apps can follow them | Reading state repeatedly to spot changes |

## Known issues
- `addCourse` and `addInstructor` are never callable from outside, so no course can be added and `enrollCourse` fails.
- Course prices are never saved in `Itprice`.
- Certificate functions are `internal`, so users cannot call them.
- Name loops start at 1 and skip the first item.
