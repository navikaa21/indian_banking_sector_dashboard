# 🏦 Indian Banking Sector — Research Dashboard

> **A data analytics portfolio project analysing 5 major Indian banks across FY2019–FY2025 using Excel, SQL, and Tableau.**

---

## 📊 Live Dashboard
👉 [View on Tableau Public](https://public.tableau.com/views/IndianBankingSectorResearchDashboard/Dashboard1)

---

## 🎯 Project Objective

To conduct a structured financial performance analysis of India's top 5 listed banks — the way a wealth management analyst would — using publicly available data. The goal was to identify which bank offers the best risk-reward profile for a long-term investment portfolio.

**Banks analysed:**
| Bank | NSE Ticker | Type |
|---|---|---|
| HDFC Bank | HDFCBANK | Private |
| ICICI Bank | ICICIBANK | Private |
| Kotak Mahindra Bank | KOTAKBANK | Private |
| Axis Bank | AXISBANK | Private |
| State Bank of India | SBIN | Public |

---

## 🛠️ Tools & Methodology

```
Screener.in → Excel → SQLite (SQL) → Tableau Public
```

| Tool | Purpose |
|---|---|
| Screener.in | Source of financial data (P&L, Balance Sheet, Ratios) |
| Microsoft Excel | Data cleaning, master table, star schema modelling |
| SQLite / DB Browser | 8 analytical SQL queries for insights |
| Tableau Public | 5-view interactive dashboard |

---

## 📐 Key Metrics Analysed

| Metric | What it measures |
|---|---|
| ROE % | Profitability — return generated on shareholders' equity |
| NIM % | Net Interest Margin — core lending profitability |
| GNPA % | Asset quality — % of bad loans in the book |
| P/B Ratio | Valuation — market price vs book value |
| Cost-Income % | Operational efficiency |
| PAT Growth % | Year-on-year profit growth |

---

## 🔍 Dashboard Views

1. **ROE Comparison** — Side-by-side bar chart across all banks and years
2. **NIM Trend** — Line chart showing margin trajectory vs industry average
3. **ROE vs P/B Scatter** — Valuation map with quadrant analysis
4. **GNPA Heatmap** — Asset quality trend (red = risky, green = safe)
5. **Cost-Income Efficiency** — Horizontal bar ranking with benchmark line

---

## 💡 Key Findings

### 1. ICICI Bank — The Turnaround Story
ICICI Bank is the most compelling story in Indian private banking. ROE recovered from **5% in FY2019 to 18% in FY2025** — the strongest improvement among all peers. GNPA cleaned up from **6.7% to 1.9%** over the same period. Despite this, the stock trades at a **P/B of 3.1x vs HDFC Bank's 3.9x** — suggesting the market has not fully priced in the quality improvement.

### 2. HDFC Bank — The Consistent Compounder
HDFC Bank delivered the most consistent performance — **16.3% average ROE** over 7 years, lowest GNPA (1.1–1.4%), and best-in-class cost-income ratio of ~41%. The premium valuation is justified by operational excellence. A core holding for any long-term wealth management portfolio.

### 3. SBI — Improving but Discounted
SBI showed the highest ROE spike (20% in FY2024) and largest absolute NPA cleanup (7.5% → 2.0%). However, persistent inefficiency (54% cost-income) and public sector constraints keep valuation suppressed at **P/B of 1.8x** — a value play with execution risk.

### 4. Kotak Bank — Premium NIM, Premium Price
Kotak consistently maintains the highest NIM (5%+) due to its focus on high-yield retail and SME lending. However, at **P/B of 3.5x** with ROE of 15%, the valuation leaves limited margin of safety.

### 5. Axis Bank — The Dark Horse
Axis Bank had the lowest 7-year average ROE (9.9%) but has shown sharp improvement — reaching 17% by FY2025. Trading at **P/B of 2.2x**, it offers an attractive entry point for investors who believe the improvement is sustainable.

---

## 📌 Investment Conclusion

> **ICICI Bank presents the most attractive risk-reward for a long-term wealth management portfolio.**
>
> With ROE now matching HDFC Bank (18% vs 17%) but trading at a meaningful P/B discount (3.1x vs 3.9x), ICICI Bank offers quality at a reasonable price. The NPA cleanup is largely complete, cost-income is trending down, and NIM is industry-leading at 4.5%+. For a 3–5 year horizon, ICICI Bank warrants an overweight position relative to peers.

---

## 📁 Repository Structure

```
finance-analytics-portfolio/
├── README.md                          ← This file
├── Indian_Banking_Sector_Master.xlsx  ← Master data file (fact_ratios + fact_financials)
├── banking_analysis.sql               ← All 8 SQL queries with comments
└── dashboard_screenshot.png           ← Final Tableau dashboard
```

---

## 📊 SQL Analysis Highlights

8 queries were run on SQLite to extract insights:

```sql
-- Average ROE Ranking (7-year avg)
SELECT Bank,
       ROUND(AVG(CAST(REPLACE("ROE %", '%', '') AS REAL)), 1) AS avg_roe
FROM fact_ratios
GROUP BY Bank
ORDER BY avg_roe DESC;
-- Result: HDFC Bank 16.3% > Kotak 14.0% > ICICI 12.4% > SBI 11.7% > Axis 9.9%
```

Full query file: [`banking_analysis.sql`](./banking_analysis.sql)

---

## 🎓 Learning Outcomes

- Built a **star schema data model** in Excel (fact + dimension tables)
- Applied **6 key banking ratios** used by real equity research analysts
- Used **SQL window functions** (RANK OVER PARTITION BY) for peer comparison
- Designed a **5-view Tableau dashboard** with quadrant analysis and heatmaps
- Developed a structured **investment thesis** backed by 7 years of data

---

## 📬 Connect

Built by **Navika Chawla** as part of a finance data analytics portfolio.

*Data source: Screener.in | Period: FY2019–FY2025 | All figures in ₹ Crores*
