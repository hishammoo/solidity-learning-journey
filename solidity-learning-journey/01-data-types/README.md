# Data Types

Stores sample student records.

Code: [`datatypes.sol`](datatypes.sol)

## How it works
- Two students are prepared as `Student` structs.
- `allData` saves them under two wallet addresses.
- `StudentsData` returns the stored record.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `struct` | Group related data into one type | Several parallel variables or mappings |
| `enum` | Give states readable names | Numbers or several booleans |
| `array` | Keep an ordered list that can be counted and looped over | Separate variables for each item |
| `mapping` | Look up a value by key (usually an address) directly | Looping over an array to find it |
