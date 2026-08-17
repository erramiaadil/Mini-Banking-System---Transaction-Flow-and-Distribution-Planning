# Part 1 — Transaction Management

## Scenario

Two users simultaneously initiate transfers involving the same account.

Assume Account A has a balance of $1,000.

- Transaction T1 transfers $200 from A to B.
- Transaction T2 transfers $300 from A to C.

## 1. Concurrency Problem

The main concurrency problem is a **lost update**.

Without concurrency control, both transactions can read the same balance:

```text
T1 reads A = $1,000
T2 reads A = $1,000

T1 calculates A = $800
T2 calculates A = $700

T1 writes $800
T2 writes $700
```

The final balance may be $700, meaning T1's update was overwritten.

The correct balance should be:

```text
$1,000 - $200 - $300 = $500
```

## 2. Locking Mechanism

Use an **exclusive lock (X-lock)** on the account rows being modified.

In MySQL:

```sql
SELECT account_id, balance
FROM accounts
WHERE account_id IN (1, 2)
FOR UPDATE;
```

The transaction locks the selected rows until it commits or rolls back.

## 3. Pessimistic or Optimistic?

Use **pessimistic locking**.

Bank transfers are critical financial operations. It is safer to assume that conflicts may occur and lock the affected accounts before modifying them.

Advantages:

- Prevents simultaneous modifications.
- Prevents lost updates.
- Provides predictable transaction behavior.
- Suitable for high-value financial operations.

## 4. Safe Schedule

Assume T1 transfers $200 from A and T2 transfers $300 from A.

| Step | T1 | T2 | Safe? |
|---|---|---|---|
| 1 | BEGIN | | Yes |
| 2 | X-lock Account A | | Yes |
| 3 | Read A = $1,000 | | Yes |
| 4 | Update A = $800 | | Yes |
| 5 | COMMIT / release lock | | Yes |
| 6 | | BEGIN | Yes |
| 7 | | X-lock Account A | Yes |
| 8 | | Read A = $800 | Yes |
| 9 | | Update A = $500 | Yes |
| 10 | | COMMIT / release lock | Yes |

Final balance:

```text
$500
```

The schedule is safe because T2 waits until T1 releases the exclusive lock.

## Unsafe Schedule Without Locking

```text
T1: Read A = $1,000
T2: Read A = $1,000
T1: Write A = $800
T2: Write A = $700
T1: Commit
T2: Commit
```

Final balance:

```text
$700
```

T1's update has been lost.
