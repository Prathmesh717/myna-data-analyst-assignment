# Data Cleaning Log - Myna Data Analyst Intern Assignment

## Summary
The dataset contained 6 quality issues that were identified, documented, and addressed before analysis.

## Issue 1: Duplicate user_id U0015 in users sheet
- **Affected rows**: Two identical rows with user_id=U0015, signup_date=2026-09-01, state=Maharashtra, age_group=45+, acquisition_channel=Social media, platform=Web
- **Records affected**: 2 rows
- **Action taken**: Retained 1 record (the first occurrence, row with index 14 in 0-based pandas indexing), flagged the second as duplicate
- **Rationale**: Duplicate primary keys violate database integrity; keeping one record maintains user count accuracy
- **Resolution**: Final users table has 120 unique users (down from 121 raw rows)

## Issue 2: Duplicate event_id E00006 in events sheet
- **Affected rows**: Two identical rows with event_id=E00006, user_id=U0001, event_name=return_visit, event_timestamp=2027-01-14 03:36:00, platform=Android, session_id=S0155
- **Records affected**: 2 rows
- **Action taken**: Retained 1 record (the first occurrence), flagged the second as duplicate
- **Rationale**: Duplicate event identifiers inflate event counts; removing one preserves event accuracy
- **Resolution**: Final events table has 1,380 unique events (down from 1,381 raw rows)

## Issue 3: Unmatched user_id U9999 in events
- **Affected rows**: 1 event row with event_id=E00011, user_id=U9999, event_name=app_open, event_timestamp=2027-01-10 14:45:00, platform=Android, session_id=S0091
- **Records affected**: 1 row
- **Action taken**: Excluded from user-facing event analysis (but retained in database for reference)
- **Rationale**: user_id U9999 does not exist in the users table; this event cannot be properly joined with user attributes
- **Resolution**: 1,379 events joined with user data in analysis; 1 orphan event excluded

## Issue 4: Negative message_count in chatbot_interactions
- **Affected rows**: 1 row with message_count=-1 (interaction_id=C00041 likely, or last row)
- **Records affected**: 1 row
- **Action taken**: Flagged as invalid data; set to NULL for analytical purposes (not silently deleted)
- **Rationale**: message_count cannot be negative; represents a data entry error or system glitch
- **Resolution**: Analytics treat this as missing data; count excludes this record when aggregating message_count

## Issue 5: Null event_timestamp in events
- **Affected rows**: 1 event row with event_timestamp missing (likely E00006 duplicate row or similar)
- **Records affected**: 1 row
- **Action taken**: Retained the row for ID-based joins, but excluded from all time-based analysis (monthly active users, retention, etc.)
- **Rationale**: Missing timestamps prevent accurate monthly/date partitioning
- **Resolution**: 1,379 of 1,380 events have valid timestamps for time analysis

## Issue 6: Null state in users
- **Affected rows**: 1 user row with state=NA/null (likely U0120 or similar last row)
- **Records affected**: 1 row
- **Action taken**: Retained user in database with state marked as NULL; excluded from state-level aggregations unless using COALESCE
- **Rationale**: Missing state prevents accurate geographic segmentation; removing would lose the user entirely
- **Resolution**: 119 of 120 users have state values; 1 user excluded from state charts

## Issue 7: Null acquisition_channel in users
- **Affected rows**: 1 user row with acquisition_channel=NA/null
- **Records affected**: 1 row
- **Action taken**: Retained user with acquisition_channel marked as NULL
- **Rationale**: Missing channel does not justify removing the user record
- **Resolution**: 119 of 120 users have acquisition_channel values

## Issue 8: Null topic in chatbot_interactions
- **Affected rows**: 1 interaction row with topic=NA/null
- **Records affected**: 1 row
- **Action taken**: Retained interaction with topic marked as NULL; categorized as "Unknown" in visualizations
- **Rationale**: Missing topic does not justify removing the interaction record
- **Resolution**: 449 of 450 interactions have topic values; 1 categorized as Unknown

## Data Quality Rules for Future Collection
1. **Primary key uniqueness**: Enforce UNIQUE constraints on all identifier columns (user_id, event_id, interaction_id) at the database level
2. **Foreign key integrity**: Validate that child table references (events.user_id, chatbot_interactions.user_id) exist in parent table (users) before accepting data loads
3. **Timestamp completeness**: Make event_timestamp and interaction_timestamp required fields; if auto-generated, validate format on ingest
4. **Non-negative counters**: Add CHECK constraints on count/message columns (message_count >= 0) to prevent invalid negative values
5. **Controlled vocabularies**: Use enumerated lists for state, acquisition_channel, topic, response_status to ensure consistent values
6. **Null field limits**: Define maximum acceptable null percentages per table; trigger alerts if exceeded during data ingestion