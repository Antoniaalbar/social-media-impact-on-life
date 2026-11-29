# Social Media Impact on Social Life
### Relational Database Design and Implementation with PostgreSQL

## Project Overview

This project focuses on the design and implementation of a relational database using PostgreSQL, based on the *Impact of Social Media on Life* dataset obtained from Kaggle.

The dataset contains information about students, their social media usage habits, sleep patterns, mental health indicators, stress levels, and academic performance.

The main goal was to transform the original dataset into a structured relational database, applying database design principles, normalization, data integrity constraints, auditing mechanisms, stored procedures, SQL queries, and access control.

## Project Objectives

- Analyze and prepare the original dataset.
- Design and implement a normalized relational database.
- Establish primary keys, foreign keys, and data integrity constraints.
- Implement triggers and auditing mechanisms.
- Develop stored procedures and functions.
- Create analytical SQL queries.
- Evaluate query performance using execution plans.
- Configure database roles and access permissions.

## Dataset Description

**Source:** [Impact of Social Media on Life – Kaggle](https://www.kaggle.com/datasets/harishyadav0506/impact-of-social-media-on-life)

| Characteristic | Description |
|---|---|
| Records | 4,500 |
| Original attributes | 16 |
| Missing values | 131 |
| Unique student IDs | 4,500 |

The dataset includes information about:

- Student demographics and academic levels.
- Social media platforms and usage hours.
- Devices and usage habits.
- Sleep duration and quality.
- Social comparison frequency.
- Perceived stress and mental health.
- Academic performance and overall impact.

Missing values were preserved as NULL rather than replaced with zero or removed.

## Technologies and Tools

- **PostgreSQL:** Relational database management system.
- **pgAdmin 4:** Database administration and SQL development.
- **SQL:** Database creation, data manipulation, analytical queries, and stored procedures.
- **JSONB:** Structured storage of audit information.

## Database Design

The relational model consists of seven main tables:

| Table | Description |
|---|---|
| estudiantes | Main student information and social media indicators. |
| generos | Gender categories. |
| niveles_academicos | Academic level categories. |
| plataformas | Social media platforms. |
| dispositivos | Device categories. |
| frecuencias_comparacion | Social comparison frequency categories. |
| impactos_generales | Overall impact categories. |

### Entity-Relationship Diagram

The following diagram illustrates the relational database structure, including the main student table, catalog tables, primary keys, foreign keys, and relationships.

![Entity-Relationship Diagram](03_MODELAMIENTO/01_DER.png)

The database also includes:

- `stg_social_media_original`: Staging table for importing the original dataset.
- `auditoria_estudiantes`: Audit table for recording changes to student records.

The model uses primary keys and foreign keys to establish one-to-many relationships between the student table and the six catalog tables.

## Implementation

### 1. Data Import and Transformation

- Created a staging table to receive the original CSV data.
- Imported 4,500 records containing 16 attributes.
- Transferred the information into the normalized relational model.
- Used JOIN operations to associate records with catalog tables.
- Converted values into their corresponding data types.
- Preserved missing values using NULLIF and TRIM.
- Used ON CONFLICT to prevent duplicate student identifiers.

### 2. Data Integrity and Validation

Implemented eight CHECK constraints to validate:

- Student age.
- Daily social media usage hours.
- Additional weekend usage hours.
- Sleep duration.
- Sleep quality.
- Perceived stress score.
- Mental health index.
- Academic performance GPA.

Additional validation rules were implemented in the student registration stored procedure.

### 3. Triggers and Auditing

Implemented an auditing mechanism consisting of:

- `auditoria_estudiantes`: Audit table.
- `registrar_auditoria_estudiantes()`: Audit function.
- `trg_auditoria_estudiantes`: Database trigger.

The trigger automatically records INSERT and UPDATE operations performed on the `estudiantes` table.

Audit information includes operation type, timestamp, database user, previous values, and new values using JSONB.

### 4. Functions and Stored Procedures

Implemented the following database routines:

- `consultar_estudiantes_plataforma()`: Retrieves students according to their primary social media platform.
- `estadisticas_por_plataforma()`: Generates statistics grouped by social media platform.
- `sp_registrar_estudiante`: Registers new students after validating input data and catalog references.

### 5. SQL Queries and Performance Analysis

Developed analytical queries to examine:

- Social media usage by gender.
- Social media usage by academic level.
- Social media usage and sleep duration.
- Overall impact distribution.
- Average perceived stress by platform.

Also compared two equivalent queries using IN and JOIN with OR conditions.

Both queries returned 830 records.

Performance was evaluated using:

`EXPLAIN (ANALYZE, BUFFERS)`

An initial execution-time comparison was performed:

| Query | Initial execution time |
|---|---:|
| Subquery using IN | 2.185 ms |
| JOIN with OR conditions | 1.070 ms |

A composite index was also evaluated on `platform_id` and `daily_usage_hours`. However, PostgreSQL did not use this index in the tested execution plans, so it was subsequently removed.

### 6. Security and Access Control

Created a PostgreSQL role named `rol_consulta_proyecto` with the NOLOGIN attribute.

The role was configured with:

- Database connection permissions.
- Schema access.
- SELECT permissions on existing tables.
- Default SELECT permissions for future tables.

The role was tested to verify that INSERT, UPDATE, and DELETE operations were restricted.

## Testing and Validation

Several tests were performed to verify the database implementation:

- Verification of the 4,500 imported records.
- Validation of unique student identifiers.
- Verification of foreign key relationships.
- Testing of CHECK constraints.
- Testing of stored procedures and functions.
- Verification of auditing triggers.
- Comparison of equivalent SQL queries.
- Testing of database access permissions.

Transactions and ROLLBACK operations were used during testing to avoid permanently storing test records.

## Limitations and Future Improvements

Some features remain open for further development:

- Extend auditing to include DELETE operations.
- Implement and validate database views with filtered information.
- Configure and test multiple users with different access levels.
- Further evaluate query performance and indexing strategies.

These improvements represent opportunities to extend the database security and administration capabilities.

## Author

**Antonia Albar**

Computer Engineering Student  
Pontificia Universidad Católica de Valparaíso (PUCV), Chile.

Academic Project – INF3541: Database Workshop.
