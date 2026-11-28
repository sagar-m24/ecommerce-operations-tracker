# E-Commerce Delivery & Returns Tracker

![Dashboard Preview](dashboard_preview.png)

**Live Dashboard:** https://datastudio.google.com/reporting/0e7ec8c1-4a25-4bb2-8708-f6bf0a92555e

### Why I Built This
I wanted to simulate a weekly reporting task for an e-commerce operations team. The goal was to take two messy raw exports (orders and courier logs), clean them up, check why orders were getting returned, and build a simple dashboard a manager can filter without touching spreadsheets.

### What I Did Step-by-Step
1. **Cleaned & Merged Data (Google Sheets):** 
   - Removed 2 duplicate order IDs from the raw export.
   - Standardized messy city names (fixed extra spaces, lowercase text, and converted `BBSR` to `Bhubaneswar`).
   - Used `XLOOKUP` to bring courier partners and delivery dates into the master sheet.
   - Added `Delay_Days` and `SLA_Status` columns, making sure early deliveries (`-1` day) counted as `0` days delayed so averages wouldn't get skewed.
2. **Audited the Numbers (SQLite):** 
   - Ran SQL queries to double-check my spreadsheet totals, calculate return rates by city and category, and pull a list of high-value returned orders (`>= ₹5,000`).
3. **Built the Tracker (Looker Studio):** 
   - Connected the cleaned Google Sheet to Looker Studio with KPI scorecards, a city-wise order breakdown, a courier delay table, and dropdown filters for category and courier.

### What the Data Showed
- **XpressBees caused all major delays:** Every order assigned to XpressBees arrived 3 to 4 days late (averaging **3.64 days** delayed), while BlueDart had **0** delays.
- **Late deliveries drove returns:** Out of 37 non-cancelled orders, 11 were returned (**29.73% return rate**)—and every single order delayed by 3+ days ended up being returned.
- **Electronics took the biggest hit:** High-value Electronics orders shipped via XpressBees accounted for most of the returned order value.

### Files in This Repo
- `Orders_Raw.csv` – Untouched raw order data
- `Master_MIS_Data.csv` – Cleaned and merged master table
- `analysis_queries.sql` – SQL queries used to audit the numbers
- `dashboard_preview.png` – Screenshot of the Looker Studio report

