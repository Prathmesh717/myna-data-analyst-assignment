# Insight Note: Myna Bolo Platform Analysis & Recommendations

**Prepared by:** Prathmesh Aghor
**Target Audience:** Product & Programme Teams, Myna Mahila Foundation  
**Dataset Period:** August 2026 – January 2027 (Synthetic Data)  

---

## Summary
An analysis of user behavior, event logs, and chatbot interactions on the Myna Bolo platform reveals strong initial engagement across key women's health topics, but highlights critical drop-off points in monthly retention and escalating chatbot queries that require operational intervention.

---

## Key Findings

### 1. Significant Drop in User Retention Post-Signup Month (77.8% Churn)
- **Data Trend:** Out of 117 users who were active in their signup month, **only 26 users (22.2%) returned** to record an event in the following calendar month. 91 users (77.8%) dropped off entirely after month 1.
- **Monthly Active Users (MAU) Trend:** MAU peaked in October 2026 at **102 unique users**, but steadily declined to 87 in November, 52 in December, and only 13 in January 2027.
- **Root Cause & Impact:** Initial user acquisition (via partner organizations and community outreach) drives initial signups, but the platform lacks sustained re-engagement triggers (e.g., automated health reminders, follow-up notifications, or recurring content updates).

### 2. High Chatbot Escalation & Unanswered Rate (25.5% Non-Resolution)
- **Data Trend:** Out of 451 chatbot interactions, **336 (74.5%) were answered automatically**, but **60 (13.3%) were escalated** to human operators and **55 (12.2%) remained unanswered**.
- **Topic Distribution:** The top requested topics were **Menstrual Health (19.1%)**, **General Health (18.2%)**, and **Nearby Services (17.1%)**.
- **Root Cause & Impact:** Nearly 1 in 4 users seeking help through the chatbot do not get an immediate automated resolution. Unanswered queries (12.2%) cause immediate user frustration, while high escalations (13.3%) indicate gaps in the bot's knowledge base for localized service inquiries and complex health questions.

### 3. Geographic Concentration & Channel Performance Imbalance
- **Data Trend:** **Maharashtra accounts for 47.1% of all registered users (56 users)**, followed by Andhra Pradesh (25.2%), Karnataka (18.5%), and Haryana (9.2%).
- **Acquisition Channels:** Referral (26.9%) and Partner Organizations (26.9%) drive the highest quality signups, whereas Social Media signups show lower average engagement per user.
- **Root Cause & Impact:** The platform relies heavily on Maharashtra for growth. Regional languages and localized health service databases for states like Haryana and Karnataka may be underdeveloped.

---

## Strategic Recommendations

### Action 1: Implement Automated Re-Engagement Triggers & Content Nudges
- **Strategy:** Introduce weekly automated push notifications / WhatsApp health tips tailored to the user's selected health interest (e.g., monthly cycle tracking reminders, nutrition tips).
- **Target Metric:** Increase 30-day user retention from 22.2% to >40% within 3 months.

### Action 2: Enhance Chatbot Knowledge Base & SLA for Escalated/Unanswered Queries
- **Strategy:** 
  1. Review the 55 unanswered queries to expand intent training for "Nearby Services" and "Reproductive Health".
  2. Establish a 24-hour response SLA with field health workers for escalated queries.
- **Target Metric:** Reduce unanswered queries to <3% and lower escalation rate from 13.3% to <8%.

---

## Limitations & Data Requests

### Dataset Limitations
1. **Short Observation Window:** Data spans only ~5.5 months, limiting long-term cohort/seasonality analysis.
2. **Missing Session Metadata:** Detailed drop-off event flows within a single session cannot be fully mapped without duration/screen time metrics.
3. **Synthetic Anomalies:** Presence of unmatched user IDs and duplicate entries required cleaning assumptions.

### Additional Data Requests for Future Analysis
- **User Demographics & Literacy Levels:** Language preference, rural vs. urban tag to evaluate regional drop-offs.
- **Full Chatbot Transcripts (Anonymized):** Exact text of unanswered/escalated queries to refine bot Intent Classification.
- **Field Worker Interaction Logs:** Outcome data on escalated tickets to measure end-to-end resolution rate.