# Part 2 — Distributed Database Planning

Assume the bank has three branches:

- Tunis
- Sousse
- Sfax

## 1. Horizontal Fragmentation

The Customers table can be horizontally fragmented based on the branch.

Example:

```sql
CREATE VIEW Customers_Tunis AS
SELECT *
FROM Customers
WHERE branch = 'Tunis';

CREATE VIEW Customers_Sousse AS
SELECT *
FROM Customers
WHERE branch = 'Sousse';

CREATE VIEW Customers_Sfax AS
SELECT *
FROM Customers
WHERE branch = 'Sfax';
```

Conceptually:

```text
Customers
   |
   +-- Customers_Tunis
   |
   +-- Customers_Sousse
   |
   +-- Customers_Sfax
```

This is horizontal fragmentation because each fragment contains different **rows**.

## 2. Vertical Fragmentation

Sensitive login information can be separated into another table.

Main customer table:

```text
Customers
-------------------------
customer_id
name
branch
```

Login table:

```text
Customer_Login
-------------------------
customer_id
email
password_hash
last_login
```

The `customer_id` appears in both tables so the data can be reconstructed using a join.

This is vertical fragmentation because the original table is divided by **columns**.

## 3. Replication Strategy

| Data | Recommended Replication | Reason |
|---|---|---|
| Customer information | Replicate across branches | Customers may be served by different branches |
| Account balances | Replicate/synchronize strongly | Branches need accurate current balances |
| Transaction history | Replicate across branches | Important for auditing, recovery, and access |

For account balances and transaction history, strong consistency is especially important. A branch should not make a financial decision using an outdated balance.

## 4. Static or Dynamic Allocation?

Use **dynamic allocation** for transaction history.

Transaction volume can change over time. For example, one branch may suddenly process significantly more transactions than another.

Dynamic allocation allows the system to adjust storage and replication according to:

- Transaction volume
- Access frequency
- Storage requirements
- Branch workload
- Future growth

Therefore:

```text
Transaction history → Dynamic allocation
```
