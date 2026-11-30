# SQL Query Performance & Index Optimization

## Overview

This project explores SQL query performance and index optimization using PostgreSQL 16 and Docker.

The goal is to understand how database indexes affect query execution time, disk usage, and write performance, and how to analyse query execution plans using `EXPLAIN ANALYZE`.

## Technologies

- PostgreSQL 16
- Docker and Docker Compose
- SQL
- WSL 2 (Ubuntu)

## Project Structure

```text
sql-query-performance/
├── .env.example
├── .gitignore
├── docker-compose.yml
├── README.md
└── sql/
    └── setup.sql
```

## Environment Setup

### Prerequisites

- Docker Desktop
- WSL 2 with Ubuntu
- Docker Compose

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/sql-query-performance.git
cd sql-query-performance
```

### 2. Configure environment variables

```bash
cp .env.example .env
```

Update `.env` with your local database credentials.

### 3. Start PostgreSQL

```bash
docker compose up -d
```

### 4. Connect to the database

```bash
docker exec -it performance-postgres psql -U sre_user -d performance_lab
```

## Lab Experiments

The following experiments were performed:

1. Compare query execution plans with and without indexes.
2. Measure the impact of single-column indexes on SELECT queries.
3. Compare INSERT performance with and without additional indexes.
4. Test composite indexes and understand the leftmost prefix rule.
5. Analyse queries filtering by date.
6. Investigate sorting with `ORDER BY` and index scans.
7. Inspect PostgreSQL index and table statistics.
8. Measure index storage consumption.
9. Validate data integrity.

## Key Findings

- Indexes significantly improved SELECT performance for selective queries.
- Composite indexes were effective when queries filtered by the leading index column and an additional column.
- A separate date index improved date-only filtering in the tested workload.
- Additional indexes introduce write overhead and consume disk space.
- PostgreSQL can use backward index scans to support descending order and `LIMIT`.
- `EXPLAIN (ANALYZE, BUFFERS)` helps identify how PostgreSQL executes queries and accesses data.

## Example Results

In this lab, a query filtering by `customer_id` and `sale_date` improved from approximately 16.6 ms to 0.19 ms after creating a suitable composite index.

A date-only query improved from approximately 9.7 ms to 5.9 ms after creating a dedicated date index.

These measurements are specific to this test environment and dataset. Results may vary depending on hardware, cache state, data distribution, and PostgreSQL configuration.

## Skills Practised

- SQL query analysis
- PostgreSQL indexing
- Composite indexes
- Query execution plans
- Database performance troubleshooting
- PostgreSQL statistics
- Docker-based database labs

## Cleanup

To stop and remove the container and its volume:

```bash
docker compose down -v
```

**Warning:** This command permanently deletes the lab database data.

## Disclaimer

This project uses synthetic data and is intended for educational purposes only.
