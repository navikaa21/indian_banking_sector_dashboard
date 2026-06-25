-- ============================================================
-- Indian Private Banking Sector — SQL Analysis
-- Author: Navika Chawla
-- Data Source: Screener.in
-- Database: SQLite (DB Browser for SQLite)
-- Banks: HDFC Bank, ICICI Bank, Kotak Bank, Axis Bank, SBI
-- Period: FY2019 to FY2025
-- ============================================================


-- ------------------------------------------------------------
-- QUERY 1: Average ROE Ranking (FY2019–FY2025)
-- Question: Which bank generated the most consistent returns
--           for shareholders over 7 years?
-- ------------------------------------------------------------
SELECT Bank,
       ROUND(AVG(CAST(REPLACE("ROE %", '%', '') AS REAL)), 1) AS avg_roe
FROM fact_ratios
GROUP BY Bank
ORDER BY avg_roe DESC;

-- Finding: HDFC Bank leads with 16.3% avg ROE — most consistent performer.
-- Axis Bank lowest at 9.9% but improving rapidly.


-- ------------------------------------------------------------
-- QUERY 2: Peak ROE Year per Bank
-- Question: When did each bank hit its best profitability?
-- ------------------------------------------------------------
SELECT Bank,
       "Fiscal Year",
       CAST(REPLACE("ROE %", '%', '') AS REAL) AS peak_roe
FROM fact_ratios
GROUP BY Bank
HAVING peak_roe = MAX(CAST(REPLACE("ROE %", '%', '') AS REAL))
ORDER BY peak_roe DESC;

-- Finding: SBI and ICICI both peaked in FY2024 — recent momentum.
-- HDFC peaked in FY2019 — suggesting some maturity slowdown.


-- ------------------------------------------------------------
-- QUERY 3: NIM Trend (FY2019–FY2025)
-- Question: Is each bank's core lending margin improving
--           or declining over time?
-- ------------------------------------------------------------
SELECT Bank,
       "Fiscal Year",
       CAST(REPLACE("NIM %", '%', '') AS REAL) AS nim
FROM fact_ratios
ORDER BY Bank, "Fiscal Year";

-- Finding: ICICI Bank shows strongest NIM improvement (3.2% → 4.6%).
-- Kotak consistently highest NIM (5%+) — premium retail lending focus.


-- ------------------------------------------------------------
-- QUERY 4: Safest Bank Per Year (Lowest GNPA)
-- Question: Which bank had the cleanest loan book each year?
-- ------------------------------------------------------------
SELECT f1.Bank,
       f1."Fiscal Year",
       CAST(REPLACE(f1."GNPA %", '%', '') AS REAL) AS gnpa
FROM fact_ratios f1
WHERE CAST(REPLACE(f1."GNPA %", '%', '') AS REAL) = (
    SELECT MIN(CAST(REPLACE(f2."GNPA %", '%', '') AS REAL))
    FROM fact_ratios f2
    WHERE f2."Fiscal Year" = f1."Fiscal Year")
ORDER BY f1."Fiscal Year";

-- Finding: HDFC Bank dominated as safest bank for most years.
-- Post FY2023, Axis Bank closed the gap significantly.


-- ------------------------------------------------------------
-- QUERY 5: GNPA Improvement FY2019 → FY2025
-- Question: Which bank cleaned up its bad loans the most?
-- ------------------------------------------------------------
SELECT Bank,
       MAX(CASE WHEN "Fiscal Year"='FY2019'
           THEN CAST(REPLACE("GNPA %",'%','') AS REAL) END) AS gnpa_2019,
       MAX(CASE WHEN "Fiscal Year"='FY2025'
           THEN CAST(REPLACE("GNPA %",'%','') AS REAL) END) AS gnpa_2025,
       ROUND(MAX(CASE WHEN "Fiscal Year"='FY2019'
           THEN CAST(REPLACE("GNPA %",'%','') AS REAL) END) -
       MAX(CASE WHEN "Fiscal Year"='FY2025'
           THEN CAST(REPLACE("GNPA %",'%','') AS REAL) END), 1) AS improvement
FROM fact_ratios
GROUP BY Bank
ORDER BY improvement DESC;

-- Finding: SBI improved most (7.5% → 2.0% = 5.5pp reduction).
-- ICICI Bank close second (6.7% → 1.9% = 4.8pp reduction).
-- Both represent massive NPA cleanup stories post 2019 crisis.


-- ------------------------------------------------------------
-- QUERY 6: Valuation Ranking by P/B Ratio per Year
-- Question: Which bank is cheapest vs most expensive
--           relative to book value each year?
-- ------------------------------------------------------------
SELECT Bank,
       "Fiscal Year",
       "P/B Ratio",
       RANK() OVER (
           PARTITION BY "Fiscal Year"
           ORDER BY CAST("P/B Ratio" AS REAL) ASC
       ) AS value_rank
FROM fact_ratios
ORDER BY "Fiscal Year", value_rank;

-- Finding: SBI consistently cheapest (P/B ~1x) but low ROE explains it.
-- Kotak consistently most expensive (P/B 3.5x+) — quality premium.
-- ICICI best risk-reward: improving ROE at moderate P/B.


-- ------------------------------------------------------------
-- QUERY 7: Efficiency Ranking (Lowest Cost-to-Income)
-- Question: Which bank spends the least to earn ₹100 of revenue?
-- ------------------------------------------------------------
SELECT Bank,
       ROUND(AVG(CAST(REPLACE("Cost-Income %",'%','') AS REAL)),1) AS avg_cost_income
FROM fact_ratios
GROUP BY Bank
ORDER BY avg_cost_income ASC;

-- Finding: HDFC Bank most efficient at ~41% avg cost-to-income.
-- SBI least efficient at ~54% — large public sector workforce drag.
-- Every 1% improvement in cost-income = significant profit uplift.


-- ------------------------------------------------------------
-- QUERY 8: COVID Impact Analysis (FY2020 vs FY2021)
-- Question: Which bank was most resilient during the pandemic?
-- ------------------------------------------------------------
SELECT Bank,
       "Fiscal Year",
       CAST(REPLACE("ROE %",'%','') AS REAL) AS roe,
       CAST(REPLACE("GNPA %",'%','') AS REAL) AS gnpa,
       CAST(REPLACE("NIM %",'%','') AS REAL) AS nim
FROM fact_ratios
WHERE "Fiscal Year" IN ('FY2020','FY2021')
ORDER BY Bank, "Fiscal Year";

-- Finding: HDFC Bank showed minimal ROE deterioration during COVID
-- (16% → 16%) — strongest pandemic resilience among private banks.
-- ICICI and Axis saw NPA spikes in FY2021 but recovered quickly.

-- =========================END===================================

