# Concurrency Schedule

## Unsafe Schedule — Lost Update

Initial balance: $1,000

| Step | Transaction T1 | Transaction T2 |
|---|---|---|
| 1 | Read A = $1,000 | |
| 2 | | Read A = $1,000 |
| 3 | Calculate A = $800 | |
| 4 | | Calculate A = $700 |
| 5 | Write A = $800 | |
| 6 | | Write A = $700 |
| 7 | Commit | |
| 8 | | Commit |

Result: `$700`

Problem: T1's update was overwritten.

## Safe Schedule — Exclusive Lock

Initial balance: $1,000

| Step | Transaction T1 | Transaction T2 |
|---|---|---|
| 1 | BEGIN | |
| 2 | X-lock A | |
| 3 | Read A = $1,000 | |
| 4 | Update A = $800 | |
| 5 | COMMIT | |
| 6 | Release lock | |
| 7 | | BEGIN |
| 8 | | X-lock A |
| 9 | | Read A = $800 |
| 10 | | Update A = $500 |
| 11 | | COMMIT |
| 12 | | Release lock |

Result: `$500`

The schedule is safe.
