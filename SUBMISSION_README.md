# Instructions for Running and Reviewing the Myna Data Analyst Intern Assignment

## 📂 Deliverables Inventory

1. **SQL File**: `queries.sql`
   - Contains all 7 SQL queries required for Task C, fully commented and formatted for SQLite3 / relational databases.
   - Includes queries for unique users by state, event mix, chatbot interaction percentage, monthly active users (MAU), user-level summary, state ranking with window functions (`DENSE_RANK()`), and month-1 cohort retention analysis.

2. **Cleaned Dataset & Cleaning Log**: `dataset.xlsx`, `assignment.db`, `cleaning_log.md`
   - `cleaning_log.md`: Detailed documentation of all 8 identified data quality issues (duplicates, unmatched user IDs, negative message counts, nulls) and the exact actions taken.
   - `assignment.db`: SQLite3 database containing the cleaned tables (`users`, `events`, `chatbot_interactions`).

3. **Dashboard & Visualization**: `dashboard.html`
   - A fully responsive, theme-aware interactive dashboard built with Chart.js and Tailwind CSS.
   - Visualizes:
     - Monthly Active Users (MAU) & Signup Trends
     - Geographic Distribution of Users by State (Maharashtra, Andhra Pradesh, Karnataka, Haryana)
     - Chatbot Interactions by Topic and Resolution Status (Answered, Escalated, Unanswered)
     - User Journey Funnel & Month-1 Retention Drop-off

4. **Insight Note (1 Page)**: `insights.md`
   - Highlights 3 core findings (77.8% post-signup churn, 25.5% chatbot non-resolution rate, and geographic/channel concentration).
   - Recommends 2 practical actions for the Product & Programme teams.
   - Explains dataset limitations and additional data requests.

5. **README & Tasks A & F**: `README.md`, `tasks_a_and_f.md`
   - `README.md`: Overview of the submission, tools used, assumptions, and output structure.
   - `tasks_a_and_f.md`: Complete answers to **Task A** (table descriptions, primary keys, relationships, duplication prevention, pre-join checks) and **Task F** (learning agility report on advanced SQLite window functions and data cleaning workflows).

---

## 🚀 How to Reproduce or Inspect

1. **Inspect SQL Queries**:
   ```sql
   cat /Users/prathmesh/myna_assignment/queries.sql
   ```

2. **Query the SQLite Database**:
   ```bash
   sqlite3 /Users/prathmesh/myna_assignment/assignment.db
   -- Example: SELECT state, COUNT(*) FROM users GROUP BY state;
   ```

3. **View the Interactive Dashboard**:
   - Open `/Users/prathmesh/myna_assignment/dashboard.html` in any web browser.

4. **Read Insight Note**:
   ```bash
   cat /Users/prathmesh/myna_assignment/insights.md
   ```
