# Task A: Data Understanding and Database Concepts

## 1. Table Descriptions
The Myna Bolo dataset consists of three primary tables representing user registrations, platform event tracking, and chatbot conversational data:

### a. `users` Table
- **Description**: Stores user profile details registered on the Myna Bolo platform. Each row represents a unique registered user.
- **Attributes**: `user_id`, `signup_date`, `state`, `age_group`, `acquisition_channel`, `platform`.

### b. `events` Table
- **Description**: Logs granular clickstream and platform usage events performed by users across web, Android, and WhatsApp interfaces.
- **Attributes**: `event_id`, `user_id`, `event_name`, `event_timestamp`, `platform`, `session_id`.

### c. `chatbot_interactions` Table
- **Description**: Records individual conversational exchanges between users and the automated Myna Bolo chatbot.
- **Attributes**: `interaction_id`, `user_id`, `interaction_timestamp`, `topic`, `response_status`, `message_count`.

---

## 2. Primary Keys and Table Relationships

### Primary Keys
- **`users` table**: `user_id` (Unique identifier for each registered user)
- **`events` table**: `event_id` (Unique identifier for each event occurrence)
- **`chatbot_interactions` table**: `interaction_id` (Unique identifier for each chatbot session/interaction)

### Relationships
- **`users` → `events`**: **One-to-Many (1:N)**. One registered user can perform multiple platform events over time. Foreign key: `events.user_id` → `users.user_id`.
- **`users` → `chatbot_interactions`**: **One-to-Many (1:N)**. One registered user can initiate multiple chatbot conversations across different health topics. Foreign key: `chatbot_interactions.user_id` → `users.user_id`.
- **`events` ↔ `chatbot_interactions`**: **Implicit Relational Link**. Connected via `user_id` and timestamps. For instance, a `chatbot_start` or `chatbot_message_sent` event in the `events` table corresponds chronologically to an entry in `chatbot_interactions`.

---

## 3. Preventing Duplicate Records in Production Database

To prevent duplicate records across users, events, and chatbot interactions in a production system:

1. **Database Constraints (Primary & Unique Keys)**:
   - Define strict `PRIMARY KEY` and `UNIQUE` constraints on entity IDs (`user_id`, `event_id`, `interaction_id`).
   - Implement `UNIQUE` composite constraints where applicable (e.g., `(user_id, event_timestamp, event_name)` in events to prevent double-logging from network retries).

2. **Idempotency Keys / Event Deduplication at Ingestion**:
   - Assign UUIDs or client-generated idempotency tokens to event tracking calls before pushing to API endpoints or message queues (Kafka/RabbitMQ).
   - Use database `UPSERT` commands (`INSERT ... ON CONFLICT DO NOTHING` or `INSERT IGNORE`) to safely drop duplicate network retries.

3. **Schema Integrity & Foreign Key Enforcement**:
   - Enforce `FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE` to reject orphan event/chatbot records.

4. **Data Pipeline Validation Rules**:
   - Run daily automated data validation pipelines (e.g., Great Expectations or dbt test assertions) to flag and quarantine unexpected duplicate records before loading into data warehouses.

---

## 4. Pre-Join Integrity Checks

Before joining `users`, `events`, and `chatbot_interactions` tables, perform the following essential checks:

1. **Primary Key Uniqueness Check**:
   - Verify that primary key columns (`user_id` in users, `event_id` in events, `interaction_id` in chatbot_interactions) contain zero duplicate values.
   - *SQL Check*: `SELECT user_id, COUNT(*) FROM users GROUP BY user_id HAVING COUNT(*) > 1;`

2. **Referential Integrity / Foreign Key Orphan Check**:
   - Verify that all `user_id` values in `events` and `chatbot_interactions` exist in the `users` table to prevent data loss or silent drops during `INNER JOIN`s.
   - *SQL Check*: `SELECT COUNT(*) FROM events WHERE user_id NOT IN (SELECT user_id FROM users);`

3. **Data Type & Format Alignment**:
   - Ensure timestamp columns (`signup_date`, `event_timestamp`, `interaction_timestamp`) are properly formatted as standard ISO Datetime types (`YYYY-MM-DD HH:MM:SS`) to enable accurate temporal joins.

4. **Null / Missing Value Assessment**:
   - Check for NULLs in join keys (`user_id`) across all tables, as NULL join keys evaluate to FALSE in standard joins.

---

# Task F: Learning Agility

## 1. Tool / Feature Explored
During this assignment, I explored **Advanced Window Functions in SQLite (specifically `DENSE_RANK()` and multi-CTE temporal aggregation for monthly retention)** as well as **Metabase Dashboard setup and KPI card formatting**.

## 2. What I Learned
- **Window Functions in SQLite**: I learned how to use `DENSE_RANK() OVER (ORDER BY COUNT(DISTINCT user_id) DESC)` to dynamically rank states by user counts without losing missing categories or creating duplicate ordinal skips.
- **Cohort Retention Logic in SQL**: I deepened my understanding of constructing complex multi-stage CTEs (`WITH` clauses) to cleanly separate signup-month cohorts from follow-up month activity flags without relying on vendor-specific date functions.
- **Data Quality Logging Framework**: I structured a formal Data Cleaning Log differentiating between hard deletions (duplicates, invalid FKs) and analytical flag/imputation decisions (NULL handling).

## 3. Resources Used
- **SQLite Documentation**: Official documentation on Date & Time functions (`strftime`, `DATE`) and Window Functions syntax.
- **Metabase / Open Source Visualization Guides**: Best practices for setting up funnel visuals, metric KPI tiles, and color palette accessibility.
- **PostgreSQL / SQL Standard Documentation**: Referential integrity and constraint enforcement guidelines.

## 4. What I Would Try Next
If given more time or access to live data:
- Build an automated **dbt (data build tool)** project to modularize cleaning, testing, and transformations.
- Implement **Cohort Heatmaps** showing retention decay across Week 1 to Week 12.
- Configure an **automated alerts pipeline** in Python/SQL that notifies team members whenever unanswered chatbot queries exceed 10% in a given 24-hour window.