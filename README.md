# pg_sandbox
Local Postgress db via docker with test tables for common interview questions.

A disposable, local Postgres instance pre-loaded with a small e-commerce/HR
style dataset (employees, departments, customers, products, orders, order
items) for practicing SQL interview questions — joins, aggregations,
self-joins, window functions, etc.

## Requirements

- [Docker](https://www.docker.com/) with Docker Compose (Docker Desktop includes both)

## Quick start (one command)

```bash
./start.sh
```

This starts the Postgres container, waits until it's ready, and prints the
connection details. The first time it runs, it also creates the schema and
seeds it with sample data automatically — nothing else to configure.

To stop it:

```bash
./stop.sh
```

Data persists across `./stop.sh` / `./start.sh` cycles (stored in a Docker
volume). To wipe the database back to a clean slate, run `docker compose down -v`
instead of `./stop.sh`, then `./start.sh` again.

## Connecting and running queries

**Connection details:**

| Field    | Value            |
|----------|------------------|
| Host     | `localhost`      |
| Port     | `5432`           |
| Database | `sandbox`        |
| User     | `sandbox`        |
| Password | `sandbox`        |

**Option A — psql inside the container (no local install needed):**

```bash
docker compose exec postgres psql -U sandbox -d sandbox
```

**Option B — psql installed on your machine:**

```bash
psql postgresql://sandbox:sandbox@localhost:5432/sandbox
```

**Option C — any GUI client** (TablePlus, DBeaver, pgAdmin, DataGrip, etc.):
point it at the connection details above.

Once connected, list the tables with `\dt`, or just start querying, e.g.:

```sql
SELECT name, salary FROM employees ORDER BY salary DESC LIMIT 5;
```

## Schema

| Table         | Columns                                                              |
|---------------|-----------------------------------------------------------------------|
| `departments` | `id`, `name`                                                          |
| `employees`   | `id`, `name`, `department_id`, `manager_id` (self-reference), `salary`, `hire_date` |
| `customers`   | `id`, `name`, `email`, `country`                                      |
| `products`    | `id`, `name`, `category`, `price`                                     |
| `orders`      | `id`, `customer_id`, `order_date`, `status`                           |
| `order_items` | `id`, `order_id`, `product_id`, `quantity`, `unit_price`              |

The schema and seed data live in [`init/`](init/) as plain `.sql` files,
run automatically by the official Postgres image on first startup.
