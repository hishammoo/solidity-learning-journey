# Todo List

Adds tasks and tracks which are done.

Code: [`TodoList.sol`](TodoList.sol)

## How it works
- `addTask` stores a new task.
- `markComplete` completes it once; `toggleTask` flips its status.
- `completedCount` and `getTasksCount` report totals.

## Concepts
| Concept | Why it is used | Alternative without it |
|---|---|---|
| `struct` | Group related data into one type | Several parallel variables or mappings |
| `array` | Keep an ordered list that can be counted and looped over | Separate variables for each item |
| `view / pure` | Mark functions that only read, or touch no state | Regular state-changing functions |
