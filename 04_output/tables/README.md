# Results tables

All estimates from [`03_code/stata/AM_Stata_Code.do`](../../03_code/stata/AM_Stata_Code.do). Standard errors in parentheses; Newey-West (HAC). \* p < 0.05, \*\* p < 0.01.
Each table is also available as a CSV in this folder (and as the original Stata .docx export).

**Main results:** [Table 8](#table-8) · [Table 11](#table-11) · [Table 9](#table-9) · [Table 10](#table-10) · [Table 6](#table-6)

**Robustness:** [Table 1](#table-1) · [Table 2](#table-2) · [Table 2b](#table-2b) · [Table 3](#table-3) · [Table 4](#table-4) · [Table 4b](#table-4b) · [Table 5](#table-5) · [Multicollinearity (VIF)](#multicollinearity-check)

## Main results

### Table 8

**Main result: cumulative effect of the news shock (%)**

| | Non-gas spending | Gas spending |
|---|---:|---:|
| 0 months (shock month) | -0.050 | 4.930\*\* |
|  | (0.037) | (0.483) |
| 1 month | -0.099 | 8.553\*\* |
|  | (0.051) | (0.952) |
| 2 months | -0.087 | 8.867\*\* |
|  | (0.056) | (1.109) |
| 3 months | -0.104 | 8.753\*\* |
|  | (0.062) | (1.143) |
| 4 months | -0.111 | 8.256\*\* |
|  | (0.071) | (1.267) |
| 5 months | -0.102 | 8.055\*\* |
|  | (0.068) | (1.349) |
| 6 months | -0.126 | 7.377\*\* |
|  | (0.089) | (1.202) |
| 7 months | -0.152 | 6.581\*\* |
|  | (0.102) | (1.252) |
| 8 months | -0.194 | 6.080\*\* |
|  | (0.108) | (1.191) |
| 9 months | -0.171 | 5.551\*\* |
|  | (0.115) | (1.190) |
| 10 months | -0.224 | 5.392\*\* |
|  | (0.127) | (1.285) |
| 11 months | -0.181 | 6.781\*\* |
|  | (0.131) | (1.284) |
| 12 months | -0.229 | 6.555\*\* |
|  | (0.141) | (1.360) |
| Joint test, all 13 = 0 | F = 0.86, p = 0.59 | F = 13.82, p < 0.001 |
| Observations | 278 | 278 |

*Distributed lag model in cumulative form: each row is the total % change in real spending k months after a one-unit OPEC news shock. Newey-West SEs (5 lags); pandemic months excluded.* · [CSV](table8_distributed_lag.csv)

### Table 11

**Where the cut shows up: cumulative effect by type of spending (%)**

| | All non-gas | Durables | Nondurables excl. gas | Services |
|---|---:|---:|---:|---:|
| 0 months (shock month) | -0.050 | 0.042 | -0.044 | -0.061\*\* |
|  | (0.037) | (0.231) | (0.047) | (0.022) |
| 1 month | -0.099 | -0.316 | -0.034 | -0.075\* |
|  | (0.051) | (0.250) | (0.069) | (0.038) |
| 2 months | -0.087 | -0.326 | -0.098 | -0.034 |
|  | (0.056) | (0.323) | (0.071) | (0.049) |
| 3 months | -0.104 | -0.548 | -0.062 | -0.032 |
|  | (0.062) | (0.315) | (0.093) | (0.058) |
| 4 months | -0.111 | -0.698\* | -0.047 | -0.022 |
|  | (0.071) | (0.325) | (0.106) | (0.067) |
| 5 months | -0.102 | -0.575 | -0.065 | -0.025 |
|  | (0.068) | (0.370) | (0.111) | (0.073) |
| 6 months | -0.126 | -0.944\* | -0.086 | 0.006 |
|  | (0.089) | (0.417) | (0.126) | (0.081) |
| 7 months | -0.152 | -1.086\* | -0.085 | -0.004 |
|  | (0.102) | (0.491) | (0.145) | (0.086) |
| 8 months | -0.194 | -1.394\*\* | -0.040 | -0.028 |
|  | (0.108) | (0.472) | (0.155) | (0.093) |
| 9 months | -0.171 | -1.223\* | -0.138 | -0.003 |
|  | (0.115) | (0.493) | (0.160) | (0.095) |
| 10 months | -0.224 | -1.451\*\* | -0.093 | -0.044 |
|  | (0.127) | (0.517) | (0.173) | (0.104) |
| 11 months | -0.181 | -1.217\* | -0.093 | -0.024 |
|  | (0.131) | (0.532) | (0.181) | (0.109) |
| 12 months | -0.229 | -1.452\* | -0.095 | -0.052 |
|  | (0.141) | (0.576) | (0.196) | (0.119) |
| Joint test p-value | 0.59 | 0.29 | 0.81 | 0.27 |
| Share of non-gas spending | 100% | 12% | 19% | 69% |
| Observations | 278 | 278 | 278 | 278 |

*Same model as Table 8, estimated separately for each spending category.* · [CSV](table11_by_type.csv)

### Table 9

**Was the shock priced in early? Leads and lags of the news shock (monthly % change)**

| | Brent oil price | Gas spending | Non-gas spending |
|---|---:|---:|---:|
| Shock 1 month ahead | 0.165 | -0.325 | 0.012 |
|  | (0.702) | (0.364) | (0.038) |
| Shock 2 months ahead | 0.420 | -0.705 | 0.054 |
|  | (0.689) | (0.453) | (0.035) |
| Shock 3 months ahead | -0.160 | -0.558 | -0.004 |
|  | (0.640) | (0.470) | (0.039) |
| Shock this month | 11.601\*\* | 4.838\*\* | -0.034 |
|  | (0.754) | (0.487) | (0.037) |
| Shock 1 month ago | 1.981\* | 3.571\*\* | -0.039 |
|  | (0.885) | (0.734) | (0.039) |
| Shock 2 months ago | -0.333 | 0.195 | 0.007 |
|  | (0.727) | (0.471) | (0.032) |
| Shock 3 months ago | 0.144 | -0.065 | 0.004 |
|  | (0.566) | (0.389) | (0.033) |
| Joint test of leads, p-value | 0.88 | 0.25 | 0.45 |
| Observations | 284 | 284 | 284 |

*If the news leaked before announcements, future shocks would predict today's changes. None of the leads is significant.* · [CSV](table9_leads.csv)

### Table 10

**Baumeister–Hamilton instrument with and without news-shock controls (same month)**

| | BH alone (2000–2025) | BH, holding news shocks fixed |
|---|---:|---:|
| Elasticity of non-gas to gas spending | 0.030 | 0.328 |
|  | (0.018) | (0.392) |
| First-stage F | 18.5 | 0.76 |
| Observations | 288 | 287 |

*Holding current and lagged news shocks fixed, the BH shock no longer predicts gas spending (F = 0.76), so the second column is uninformative.* · [CSV](table10_bh_clean.csv)

### Table 6

**Who bears it: lowest- minus highest-income ZIP codes, weekly spending growth per 1% gas price rise**

| | All card spending | Restaurants & hotels |
|---|---:|---:|
| Gap per 1% gas price rise | -0.101\* | -0.173 |
|  | (0.045) | (0.100) |
| 95% CI | [-0.19, -0.01] | [-0.37, 0.02] |
| First-stage F | 22.1 | 23.8 |
| Observations | 127 | 127 |

*IV with weekly Brent and its lag as instruments; Opportunity Insights card data, Jan 2022–Jun 2024. ZIP-code income groups, not household income.* · [CSV](table6_income_gap.csv)

---

## Robustness

### Table 1

**Robustness: OLS vs IV, non-gas spending per extra dollar of gas spending (same month)**

| | OLS | OLS + controls | IV | IV + controls |
|---|---:|---:|---:|---:|
| Non-gas $ per extra gas $ | 2.236 | 1.799 | -0.137 | -0.121 |
|  | (1.651) | (1.196) | (0.260) | (0.336) |
| First-stage F | — | — | 55.1 | 65.5 |
| Observations | 310 | 310 | 310 | 310 |

*IV: gas spending instrumented by the OPEC news shock. Controls are lagged one month. Newey-West SEs.* · [CSV](table1_ols_iv.csv)

### Table 2

**Robustness: IV local projections by months after the shock (dollars)**

| | 0 months | 3 months | 6 months | 12 months |
|---|---:|---:|---:|---:|
| Non-gas $ per extra gas $ | -0.121 | -0.184 | -0.723 | -0.273 |
|  | (0.336) | (0.356) | (0.923) | (1.143) |
| First-stage F | 65.5 | 32.5 | 14.2 | 7.0 |
| Observations | 310 | 310 | 310 | 307 |

*At 12 months the instrument is weak (F < 10); Anderson-Rubin p = 0.80.* · [CSV](table2_horizons.csv)

### Table 2b

**Robustness: IV elasticities, pandemic months excluded**

| | 0 months | 3 months | 6 months |
|---|---:|---:|---:|
| Elasticity of non-gas to gas spending | -0.005 | -0.007 | -0.011 |
|  | (0.008) | (0.008) | (0.018) |
| Implied $ per gas $ | -0.17 | -0.24 | -0.37 |
| First-stage F | 85.1 | 33.9 | 11.9 |
| Observations | 288 | 284 | 281 |

*Dollar conversion: elasticity × 33.7 (mean non-gas ÷ mean gas spending).* · [CSV](table2b_percent.csv)

### Table 3

**Robustness: reduced form, effect of the news shock on non-gas spending ($bn per month)**

| | 0 months | 3 months | 6 months |
|---|---:|---:|---:|
| News shock | -0.178 | -0.442 | -1.384 |
|  | (0.504) | (0.836) | (1.523) |
| Observations | 310 | 310 | 310 |

[CSV](table3_reduced_form.csv)

### Table 4

**Robustness: comparing instruments (same month, dollars)**

| | News shock | Brent | Both |
|---|---:|---:|---:|
| Non-gas $ per extra gas $ | -0.121 | 2.149 | 1.796 |
|  | (0.336) | (1.343) | (1.166) |
| First-stage F | 65.5 | 144.3 | 69.7 |
| Overidentification test |  |  | χ²(1) = 2.53, p = 0.11 |
| Observations | 310 | 310 | 310 |

*Brent also moves with world demand, so it reproduces the OLS bias.* · [CSV](table4_instruments.csv)

### Table 4b

**Robustness: two supply-shock instruments (percent changes, pandemic excluded)**

| | News, 0 mo | BH, 0 mo (to Jun 2026) | BH, 0 mo (2000–25) | Both, 0 mo | News, 3 mo | BH, 3 mo |
|---|---:|---:|---:|---:|---:|---:|
| Elasticity of non-gas to gas spending | -0.005 | 0.019 | 0.030 | -0.007 | -0.007 | 0.013 |
|  | (0.008) | (0.013) | (0.018) | (0.008) | (0.008) | (0.008) |
| First-stage F | 85.1 | 43.1 | 18.5 | 42.7 | 33.9 | 9.7 |
| Overidentification test |  |  |  | χ²(1) = 7.59, p = 0.006 |  |  |
| Observations | 288 | 294 | 288 | 288 | 284 | 290 |

*BH = Baumeister–Hamilton structural oil supply shocks (sign flipped so positive = disruption). BH at 3 months is weak (F < 10).* · [CSV](table4b_two_shocks.csv)

### Table 5

**Robustness: other channels, change 3 months after the shock**

| | Fed funds rate (pp) | Core inflation (%) | VIX (points) |
|---|---:|---:|---:|
| News shock | -0.010 | 0.084\* | -0.202 |
|  | (0.061) | (0.040) | (0.670) |
| Observations | 310 | 310 | 310 |

*Core inflation responds, so the dollar figure is an upper bound on the gas-bill channel.* · [CSV](table5_channels.csv)

---

## Multicollinearity check

Variance inflation factors from `estat vif` after `regress` (Step 11 of the do-file). VIF > 10 is the usual warning threshold.

| Model | Mean VIF | Max VIF |
|---|---:|---:|
| Distributed lag, original form (13 shock lags) | 1.02 | 1.02 |
| Distributed lag, cumulative form (reported) | 16.50 | 32.47 |
| OLS with controls (Table 1) | 1.38 | 2.16 |

*The cumulative form is the same regression rewritten so each coefficient is a sum of lag coefficients; its higher VIFs are mechanical and inference is identical.* · [Full table (PNG)](vif_check.png) · [CSV](vif_check.csv)
