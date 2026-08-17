# Banking Concurrency & Distributed Database Checkpoint

This project answers the two parts of the banking-system checkpoint:

1. Transaction Management
2. Distributed Database Planning

## Project Structure

```text
banking_concurrency_distributed_db/
├── README.md
├── part1_transaction_management.md
├── part2_distributed_database.md
├── concurrency_schedule.md
└── sql/
    └── transfer_with_locking.sql
```

## Part 1 — Transaction Management

The project identifies the **lost update** problem and uses **pessimistic concurrency control with exclusive locks** to protect accounts during transfers.

The SQL example uses `SELECT ... FOR UPDATE` to lock account rows before changing balances.

## Part 2 — Distributed Database Planning

The project proposes:

- Horizontal fragmentation of Customers by branch: Tunis, Sousse, and Sfax.
- Vertical fragmentation of sensitive login information.
- Replication of important banking data across branches, with strong consistency for balances and transactions.
- Dynamic allocation for transaction history because transaction volume and access patterns can change.

## How to use the SQL example

The SQL file is written for MySQL 8+.

The transfer transaction:

1. Starts a transaction.
2. Locks the required account rows using `FOR UPDATE`.
3. Checks the balance.
4. Updates the source and destination balances.
5. Commits the transaction.

For production banking software, additional controls such as deadlock handling, idempotency, audit logging, and robust isolation levels would also be required.
