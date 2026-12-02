# Myna Data Analyst Intern Technical Assignment

## Overview
This technical assignment was completed as part of the Data Analyst Intern selection process at Myna Mahila Foundation. The analysis is based on a synthetic dataset representing users, platform events, and chatbot interactions for the Myna Bolo digital platform.

## Dataset Information
- **Source**: Excel workbook with 4 sheets: `users`, `events`, `chatbot_interactions`, `data_dictionary`
- **Users**: 121 rows (120 unique users, 1 duplicate)
- **Events**: 1,381 rows (1,380 unique events, 1 duplicate, 1 unmatched user)
- **Chatbot Interactions**: 451 rows (450 unique interactions, 1 duplicate, 1 null topic)
- **Date range**: August 2026 - January 2027

## Data Quality Issues Identified and Resolved
1. **Duplicate user_id U0015** in users sheet - Two identical rows found; retained 1 record, flagged 1 as duplicate
2. **Duplicate event_id E00006** in events sheet - Two identical rows found; retained 1 record, flagged 1 as duplicate
3. **Unmatched user_id U9999** in events - User not present in users table; event flagged and excluded from user-facing analysis
4. **Negative message_count** (-1) in chatbot_interactions - Flagged as invalid data
5. **Null event_timestamp** in events - 1 row with missing timestamp; retained for ID matching but timestamp excluded from time-based analysis
6. **Null state** in users - 1 row missing state value; retained with NULL
7. **Null acquisition_channel** in users - 1 row missing acquisition channel; retained with NULL
8. **Null topic** in chatbot_interactions - 1 row missing topic; retained with NULL

## Tools Used
- Python (pandas, openpyxl) for data exploration and cleaning
- SQLite3 for SQL queries
- Metabase for dashboard visualization

## SQL Database Used
- SQLite3 (file: `assignment.db`)

## Assumptions
1. User IDs are the primary key connecting all three tables
2. Event timestamps in ISO format (YYYY-MM-DD HH:MM:SS) represent when the event occurred
3. Chatbot interaction timestamps represent when the interaction took place
4. The dataset is synthetic and contains intentional quality issues for assessment purposes
5. Users with unmatched IDs in events/chatbot interactions may represent data integration issues or test data

## Output Files
- `queries.sql` - All SQL queries with comments
- `cleaning_log.md` - Detailed data cleaning log
- `dashboard.pdf` - Metabase dashboard (PDF)
- `insights.md` - Insight note (1 page)
- `assignment.db` - SQLite database with cleaned tables