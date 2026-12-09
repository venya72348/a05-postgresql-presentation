# PostgreSQL, SQL and Persistence in Java

**Technical Presentation – Team Project IT (Vistula University, 2026Z)**
**Topic:** A05 – PostgreSQL, SQL and Persistence in Java
**Track:** Basic (assignment grade 3.0) – recorded presentation ≥ 40 minutes, theory, examples and diagrams

## Links

| Material | Link |
|---|---|
| YouTube recording (unlisted) | https://youtu.be/ZOCm540sC00 |
| PowerPoint presentation (.pptx) | [presentation/A05_PostgreSQL_Persistence_Java.pptx](presentation/A05_PostgreSQL_Persistence_Java.pptx) – https://github.com/venya72348/a05-postgresql-presentation/blob/main/presentation/A05_PostgreSQL_Persistence_Java.pptx |
| GitHub repository | https://github.com/venya72348/a05-postgresql-presentation |

## Authors

| Name | Student ID | Contribution |
|---|---|---|
| Veniamin Vyrovyi | 72348 | Relational model, PostgreSQL architecture, schema design (PK/FK, 1:N, N:M), SQL examples (CRUD, JOIN, aggregates), indexes and EXPLAIN, slide design, video production |
| Vladyslav Ryzhyk | 72920 | Transactions, ACID and isolation levels, concurrency (lost update, locking), Flyway migrations, Java persistence stack (JDBC, JPA/Hibernate, Spring Data), N+1 problem, JDBC vs ORM comparison, security and testing |

Both team members reviewed the full script, slides and speaker notes.

## Learning objectives

After watching the presentation the viewer should be able to:

1. Explain the relational model and why PostgreSQL is a common choice for Java backends.
2. Design a normalized schema with primary keys, foreign keys, 1:N and N:M relationships.
3. Write SQL for CRUD, JOINs, aggregate statistics and window functions.
4. Use constraints for data integrity and indexes for performance, and read an `EXPLAIN ANALYZE` plan.
5. Explain transactions, ACID, isolation levels, rollback and the lost-update problem.
6. Manage schema changes with Flyway migrations.
7. Compare plain JDBC with JPA/Hibernate and Spring Data JPA, and recognise and fix the N+1 problem.
8. Prevent SQL injection and test persistence code against a real PostgreSQL (Testcontainers).

## Outline (37 slides, ~47 min)

| # | Slide | # | Slide |
|---|---|---|---|
| 1 | Title (student IDs) | 20 | Transactions and ACID |
| 2 | Agenda | 21 | Transaction example: placing an order (rollback, error case) |
| 3 | Why persistence? | 22 | Isolation levels and anomalies |
| 4 | The relational model | 23 | Concurrency: lost update and how to prevent it |
| 5 | Why PostgreSQL? | 24 | Schema migrations with Flyway |
| 6 | PostgreSQL architecture (diagram) | 25 | Java persistence stack (diagram) |
| 7 | Running example: ER diagram | 26 | Plain JDBC: PreparedStatement |
| 8 | Keys: primary key and foreign key | 27 | JDBC transaction with rollback |
| 9 | DDL: creating the schema | 28 | JPA / Hibernate entity mapping |
| 10 | DDL: customers, orders, junction table | 29 | Entity lifecycle and persistence context (diagram) |
| 11 | Normalization in practice | 30 | Spring Data JPA repositories |
| 12 | Seed data and basic CRUD | 31 | The N+1 query problem |
| 13 | JOIN types (diagram) | 32 | JDBC vs JPA/Hibernate – tradeoffs |
| 14 | JOIN in practice | 33 | Security: SQL injection and least privilege |
| 15 | Aggregates and statistics | 34 | Testing persistence with Testcontainers |
| 16 | Constraints = integrity in the database | 35 | Best practices checklist |
| 17 | Indexes: B-tree lookup (diagram) | 36 | Summary |
| 18 | Creating indexes – and their cost | 37 | References |
| 19 | EXPLAIN ANALYZE | | |

## Repository structure

```
.
├── README.md
├── presentation/
│   ├── A05_PostgreSQL_Persistence_Java.pptx   # editable slides with full speaker notes
│   ├── A05_PostgreSQL_Persistence_Java.pdf    # PDF copy
│   └── speaker_notes.md                       # narration script (same text as the notes / video)
├── sql/
│   ├── schema.sql                             # DDL of the running example (online shop)
│   ├── seed.sql                               # sample data
│   └── queries.sql                            # JOIN, aggregate, index, EXPLAIN and transaction examples
└── diagrams/                                  # slide images of the diagrams
```

## Running the SQL examples (optional)

A working application is not required for the basic track, but all SQL examples can be run locally:

```bash
docker run --name a05-pg -e POSTGRES_PASSWORD=postgres -p 5432:5432 -d postgres:17
docker cp sql a05-pg:/sql
docker exec -it a05-pg psql -U postgres -f /sql/schema.sql -f /sql/seed.sql -f /sql/queries.sql
```

No secrets are stored in this repository; the password above is a local throwaway value for Docker only.

## Use of AI tools

As permitted by the course rules, AI tools were used to help prepare the slides, the narration script and the AI-generated narration voice (Piper TTS, voice `en_US-ryan-high`). The technical content was reviewed by the authors.

## References

1. PostgreSQL 17 Documentation – https://www.postgresql.org/docs/17/
2. Jakarta Persistence 3.1 Specification – https://jakarta.ee/specifications/persistence/3.1/
3. Hibernate ORM User Guide – https://hibernate.org/orm/documentation/
4. Spring Data JPA Reference – https://docs.spring.io/spring-data/jpa/reference/
5. Flyway Documentation – https://documentation.red-gate.com/flyway
6. Testcontainers for Java – https://java.testcontainers.org/
7. OWASP SQL Injection Prevention Cheat Sheet – https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html
8. E. F. Codd, "A Relational Model of Data for Large Shared Data Banks", Communications of the ACM, 13(6), 1970.
