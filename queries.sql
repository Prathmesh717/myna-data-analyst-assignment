-- =============================================================================
-- Myna Data Analyst Intern Assignment - SQL Queries
-- Database: SQLite3
-- Dataset: users, events, chatbot_interactions (with data_dictionary)
-- =============================================================================

-- =============================================================================
-- Step 1: Create and populate the database from cleaned CSV imports
-- =============================================================================

-- Create the users table
CREATE TABLE users (
    user_id TEXT PRIMARY KEY,
    signup_date TEXT,
    state TEXT,
    age_group TEXT,
    acquisition_channel TEXT,
    platform TEXT
);

-- Create the events table
CREATE TABLE events (
    event_id TEXT PRIMARY KEY,
    user_id TEXT,
    event_name TEXT,
    event_timestamp TEXT,
    platform TEXT,
    session_id TEXT,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Create the chatbot_interactions table
CREATE TABLE chatbot_interactions (
    interaction_id TEXT PRIMARY KEY,
    user_id TEXT,
    interaction_timestamp TEXT,
    topic TEXT,
    response_status TEXT,
    message_count INTEGER,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- =============================================================================
-- Task C1: Total number of unique registered users, overall and by state
-- =============================================================================

-- Overall unique registered users
SELECT COUNT(DISTINCT user_id) AS total_unique_users
FROM users;

-- Unique registered users by state
SELECT state, COUNT(DISTINCT user_id) AS users_by_state
FROM users
GROUP BY state
ORDER BY users_by_state DESC;

-- =============================================================================
-- Task C2: Total events by event_name and platform
-- =============================================================================

SELECT e.event_name, ev.platform,
       COUNT(*) AS total_events
FROM events ev
JOIN users u ON ev.user_id = u.user_id
GROUP BY e.event_name, ev.platform
ORDER BY total_events DESC;

-- =============================================================================
-- Task C3: Number of users who started a chatbot interaction,
--           and the percentage of registered users this represents
-- =============================================================================

-- Users who started a chatbot interaction
SELECT COUNT(DISTINCT user_id) AS users_with_chatbot_interactions
FROM chatbot_interactions;

-- Percentage of registered users
WITH total_users AS (
    SELECT COUNT(DISTINCT user_id) AS n FROM users
)
SELECT
    (SELECT COUNT(DISTINCT user_id) FROM chatbot_interactions) * 100.0 / n AS pct_users
FROM total_users;

-- =============================================================================
-- Task C4: Monthly active users (unique users with at least one event
--           in each calendar month)
-- =============================================================================

SELECT
    strftime('%Y-%m', event_timestamp) AS month,
    COUNT(DISTINCT user_id) AS monthly_active_users
FROM events
WHERE event_timestamp IS NOT NULL
GROUP BY month
ORDER BY month;

-- =============================================================================
-- Task C5: User-level summary showing signup date, total events,
--           total chatbot interactions and most recent activity date
-- =============================================================================

SELECT
    u.user_id,
    u.signup_date,
    COUNT(DISTINCT e.event_id) AS total_events,
    COUNT(DISTINCT ci.interaction_id) AS total_chatbot_interactions,
    MAX(COALESCE(e.event_timestamp, ci.interaction_timestamp)) AS most_recent_activity
FROM users u
LEFT JOIN events e ON u.user_id = e.user_id
LEFT JOIN chatbot_interactions ci ON u.user_id = ci.user_id
GROUP BY u.user_id, u.signup_date
ORDER BY u.user_id;

-- =============================================================================
-- Task C6: Rank states by number of registered users using a window function
-- =============================================================================

SELECT
    state,
    COUNT(DISTINCT user_id) AS total_users,
    DENSE_RANK() OVER (ORDER BY COUNT(DISTINCT user_id) DESC) AS state_rank
FROM users
GROUP BY state
ORDER BY state_rank;

-- =============================================================================
-- Task C7: Identify users who were active in their signup month
--           but did not record any event in the following calendar month
-- =============================================================================

-- Definition: A user is "retained in signup month" if they have at least one event
-- in the calendar month they signed up. "Churned next month" if they have no events
-- in the immediately following calendar month.

WITH signup_month AS (
    SELECT
        user_id,
        signup_date,
        strftime('%Y-%m', signup_date) AS signup_month
    FROM users
),
user_events_signup AS (
    SELECT
        e.user_id,
        strftime('%Y-%m', e.event_timestamp) AS event_month
    FROM events e
    WHERE e.event_timestamp IS NOT NULL
),
user_events_next_month AS (
    SELECT
        user_id,
        strftime('%Y-%m', e.event_timestamp) AS event_month
    FROM events e
    WHERE e.event_timestamp IS NOT NULL
)
SELECT
    sm.user_id,
    sm.signup_date,
    sm.signup_month,
    -- Users active in signup month
    CASE WHEN se_signup.event_month = sm.signup_month THEN 1 ELSE 0 END AS active_signup_month,
    -- Users active in following month
    CASE WHEN se_next.event_month = DATE(sm.signup_month || '-01', '+1 month') THEN 1 ELSE 0 END AS active_next_month
FROM signup_month sm
LEFT JOIN (SELECT user_id, strftime('%Y-%m', event_timestamp) AS event_month FROM events WHERE event_timestamp IS NOT NULL) se_signup
    ON sm.user_id = se_signup.user_id
LEFT JOIN (SELECT user_id, strftime('%Y-%m', event_timestamp) AS event_month FROM events WHERE event_timestamp IS NOT NULL) se_next
    ON sm.user_id = se_next.user_id
WHERE se_signup.event_month = sm.signup_month  -- Only users active in signup month
  AND (se_next.event_month IS NULL
       OR se_next.event_month != DATE(sm.signup_month || '-01', '+1 month'))  -- Not active in next month
ORDER BY sm.user_id;

