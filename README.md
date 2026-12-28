# Gas Price Shocks and Consumer Spending

**Do households cut other spending when oil supply shocks push gas prices up, and who bears the cost?**

Final empirical project for ECO 367/404 Applied Econometrics (Lehigh University, Fall 2026), written as a two-page policy memo and a 10-minute presentation.

Jack Colyer

---

## Bottom line

When a surprise OPEC announcement pushes gasoline prices up, households spend more on gas for about a year and gradually cut other spending, mostly by **putting off durable purchases** such as cars and furniture.

| Result | Estimate | 95% CI |
|---|---|---|
| Durable-goods spending, 12 months after the shock | **−1.5%** | −2.6% to −0.3% |
| Other spending per extra gas dollar, 3 months after | **about −40¢** | includes zero |
| Weekly spending growth, poorest minus richest ZIP codes, per 10% gas price rise | **about −1 point** | −1.9 to −0.1 |

**Recommendation:** targeted rebates to lower-income households rather than a broad gas tax holiday.

![Cumulative response of gas, non-gas and durable spending to an OPEC supply news shock](04_output/figures/fig1_cumulative_response.png)

*Cumulative % change in real spending after an OPEC supply news shock, with 95% confidence bands.*

## Read the work

- **Memo (PDF):** [05_memo_slides/AM_Final_Project_Memo_Colyer_F26.pdf](05_memo_slides/AM_Final_Project_Memo_Colyer_F26.pdf)
- **Slides (PDF):** [05_memo_slides/AM_Gas_Prices_Consumer_Spending_Colyer_F26.pdf](05_memo_slides/AM_Gas_Prices_Consumer_Spending_Colyer_F26.pdf)
- **All results tables (view in browser):** [04_output/tables](04_output/tables/README.md)
- **Stata code:** [03_code/stata/AM_Stata_Code.do](03_code/stata/AM_Stata_Code.do)

## Identification

Gas and other spending rise together in economic booms, so a simple regression finds **+$2.24** of other spending per extra gas dollar. That's the business cycle, not cause and effect.

Instead, I use **surprise OPEC production announcements** (Mori & Peersman's update of Känzig 2021), measured from oil futures price moves in a narrow window around each meeting. They move U.S. gas prices for reasons unrelated to U.S. demand.

**Checks:**

- Past U.S. conditions don't predict the shock (p = 0.91).
- Nothing moves before announcements: leads of the shock don't predict Brent, gas spending or other spending (p = 0.88, 0.25, 0.45).
- The shock strongly moves gas spending for a year (joint F = 13.8).
- Brent and Baumeister–Hamilton shocks are compared as alternative instruments, and the memo explains why they disagree.

## Method

- **Main model:** a distributed lag model (Stock & Watson, Ch. 16). Monthly growth of real spending is regressed on the shock this month and in each of the past 12 months. It's estimated in cumulative form, so each coefficient is the total effect after *k* months.
- **Dollar conversion:** the same model is run for gas spending, and the ratio of the two cumulative effects gives dollars of other spending per extra gas dollar.
- **By type of spending:** durables, nondurables excluding gas, and services.
- **Robustness:** IV local projections with first-stage F by horizon, a reduced form, and channel checks (Fed funds rate, core inflation, VIX).
- **Extension:** weekly card spending in the lowest- versus highest-income ZIP codes (Opportunity Insights).
- **Sample and errors:** monthly, 2000–2025, with pandemic months (March 2020–December 2021) excluded. Newey-West standard errors.
- **Multicollinearity check:** VIFs for the 13 shock lags are 1.01–1.02 (mean 1.02), and the controls in Table 1 reach at most 2.16 (mean 1.38). The cumulative form's higher VIFs (mean 16.5) are mechanical: it's the same regression rewritten, so inference is identical. See [04_output/tables/vif_check.png](04_output/tables/vif_check.png).

## Repository structure

```
01_data/
  raw/        source files as downloaded (FRED, BEA, EIA, BLS, Opportunity Insights, shock series)
  clean/      partA_monthly.csv (national monthly), partB_weekly.csv (ZIP-income weekly)
03_code/
  stata/      AM_Stata_Code.do: every table and estimate, Steps 1–11
04_output/
  figures/    fig1_cumulative_response.png
  tables/     README.md (every table, readable in the browser), a CSV per table, VIF check
05_memo_slides/
  memo (PDF), slides (PDF and PPTX)
```

## Reproduce

1. Open `03_code/stata/AM_Stata_Code.do` in Stata (version 17 or later, for `etable`).
2. Change the `cd` line near the top to the folder where you cloned this repository.
3. Run the whole file. Stata writes each table to `04_output/tables/` as a .docx (the readable versions in this repo are the CSVs and the tables README).

## Data sources

| Data | Source |
|---|---|
| Consumer spending (total, gasoline and energy goods, durables, nondurables, services), core PCE price index | BEA, via [FRED](https://fred.stlouisfed.org/) (PCE, PCEDG, PCEND, PCES, PCEPILFE) |
| Oil supply news shock | Mori & Peersman, update of Känzig (2021) |
| Structural oil supply shocks | [Baumeister & Hamilton (2019)](https://sites.google.com/site/cjsbaumeister/datasets) |
| Brent crude, unemployment, Fed funds rate, core CPI, VIX, retail sales | [FRED](https://fred.stlouisfed.org/) |
| Gasoline prices and volumes | [EIA](https://www.eia.gov/) |
| Card spending by ZIP-code income quartile | [Opportunity Insights Economic Tracker](https://github.com/OpportunityInsights/EconomicTracker) (Chetty et al. 2024) |
| Spending by income quintile | BLS Consumer Expenditure Survey 2025 |

All data are public. Please cite the original sources if you reuse them.

## References

- Baumeister, C. and J. Hamilton (2019). Structural interpretation of vector autoregressions with incomplete identification. *American Economic Review*.
- Edelstein, P. and L. Kilian (2009). How sensitive are consumer expenditures to retail energy prices? *Journal of Monetary Economics*.
- Känzig, D. (2021). The macroeconomic effects of oil supply news: Evidence from OPEC announcements. *American Economic Review*.
- Mori, L. and G. Peersman. Estimating the macroeconomic effects of oil supply news. *Review of Economics and Statistics* (forthcoming).
- Stock, J. and M. Watson (2019). *Introduction to Econometrics*, 4th ed.

## AI use

As disclosed in the memo: I used Claude (Anthropic) to help gather data into an Excel sheet, with Stata syntax (I typed and ran all code), and to create the memo template, the charts and the appendix tables from my Stata output. It also helped prepare the slides.
