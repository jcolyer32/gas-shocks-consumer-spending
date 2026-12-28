* Gas Prices and Non Gasoline Consumer Spending Final Project - Jack Colyer
clear all
set more off
* Set this to the folder where you cloned the repository:
cd "path/to/gas-shocks-consumer-spending"

*Step 1: load data and build variables
import delimited "01_data/clean/partA_monthly.csv", clear
gen month = mofd(date(date, "YMD"))
format month %tm
tsset month

* October 2025 CPI and unemployment were never published (federal shutdown)
* fill the one missing month by linear interpolation
ipolate core_cpi month, gen(core_cpi_i)
replace core_cpi = core_cpi_i if missing(core_cpi)
ipolate unrate month, gen(unrate_i)
replace unrate = unrate_i if missing(unrate)
drop core_cpi_i unrate_i
gen gas = (pce_gas / 12) / (pce_core_price / 100)
gen nongas = ((pce - pce_gas) / 12) / (pce_core_price / 100)
summarize gas nongas news_shock brent unrate fedfunds vix
tsline gas, title("Real Gasoline and Energy Spending")

*Step 1b: controls measured month before
gen d_gas = D.gas
gen d_nongas = D.nongas
gen ln_cpi = ln(core_cpi)
gen infl = 100 * D.ln_cpi
gen covid = inrange(month, tm(2020m3), tm(2020m12))
global controls "L.d_nongas L.unrate L.fedfunds L.infl L.vix covid"
regress news_shock $controls, robust

* Step 2: OLS vs IV, effect in the same month* 
* keep the same sample in every column so they are comparable
gen sample = !missing(d_nongas, d_gas, news_shock, L.d_nongas, L.unrate, L.fedfunds, L.infl, L.vix)

* (1) OLS, no controls
newey d_nongas d_gas if sample, lag(5)
estimates store ols1

* (2) OLS, with controls
newey d_nongas d_gas $controls if sample, lag(5)
estimates store ols2

* (3) IV, no controls
ivregress 2sls d_nongas (d_gas = news_shock) if sample, vce(hac nwest 5)
estat firststage
estimates store iv1

* (4) IV, with controls
ivregress 2sls d_nongas $controls (d_gas = news_shock) if sample, vce(hac nwest 5)
estat firststage
estimates store iv2

* side by side table
etable, estimates(ols1 ols2 iv1 iv2) keep(d_gas) mstat(N) column(estimates) showstars showstarsnote

* Step 3: effect over time (local projections)
* change from the month before the shock (t-1) to h months after (t+h)
gen dy = .
gen dx = .

* h = 0 (same month)
replace dy = d_nongas
replace dx = d_gas
ivregress 2sls dy $controls (dx = news_shock) if sample, vce(hac nwest 5)
estat firststage
estimates store h0

* h = 3
replace dy = F3.nongas - L.nongas
replace dx = F3.gas - L.gas
ivregress 2sls dy $controls (dx = news_shock) if sample, vce(hac nwest 5)
estat firststage
estimates store h3

* h = 6
replace dy = F6.nongas - L.nongas
replace dx = F6.gas - L.gas 
ivregress 2sls dy $controls (dx = news_shock) if sample, vce(hac nwest 8)
estat firststage
estimates store h6

* h = 12
replace dy = F12.nongas - L.nongas
replace dx = F12.gas - L.gas
ivregress 2sls dy $controls (dx = news_shock) if sample, vce(hac nwest 14)
estat firststage
estat weakrobust
estimates store h12

etable, estimates(h0 h3 h6 h12) keep(dx) mstat(N) column(estimates) showstars showstarsnote

* Step 4: two instruments and the overidentification (J) test
* Brent also moves with demand booms, so it should fail the test
gen d_brent = D.brent
replace dy = d_nongas
replace dx = d_gas

* Brent alone
ivregress 2sls dy $controls (dx = d_brent) if sample, vce(hac nwest 5)
estat firststage
estimates store brent

* news shock and Brent together, then the J-test
ivregress 2sls dy $controls (dx = news_shock d_brent) if sample, vce(hac nwest 5)
estat firststage
estat overid
estimates store both

etable, estimates(h0 brent both) keep(dx) mstat(N) column(estimates) showstars showstarsnote

* Step 5a: reduced form - effect of the shock itself on non-gas spending
replace dy = d_nongas
newey dy news_shock $controls if sample, lag(5)
estimates store rf0
replace dy = F3.nongas - L.nongas
newey dy news_shock $controls if sample, lag(5)
estimates store rf3
replace dy = F6.nongas - L.nongas
newey dy news_shock $controls if sample, lag(8)
estimates store rf6
etable, estimates(rf0 rf3 rf6) keep(news_shock) mstat(N) column(estimates) showstars showstarsnote

* Step 5b: other channels - does the shock move rates, inflation, volatility? (3 months)
gen ch_ff   = F3.fedfunds - L.fedfunds
gen ch_infl = 100 * (F3.ln_cpi - L.ln_cpi)
gen ch_vix  = F3.vix - L.vix
newey ch_ff news_shock $controls if sample, lag(5)
estimates store fedfunds
newey ch_infl news_shock $controls if sample, lag(5)
estimates store inflation
newey ch_vix news_shock $controls if sample, lag(5)
estimates store vix
etable, estimates(fedfunds inflation vix) keep(news_shock) mstat(N) column(estimates) showstars showstarsnote

* Step 6: who bears it - lowest vs highest income ZIP codes (weekly card spending)
preserve
import delimited "01_data/clean/partB_weekly.csv", clear
gen week = date(date, "YMD")
format week %td
tsset week, delta(7)

gen ln_gas   = ln(gas_price_w)
gen ln_brent = ln(brent_w)
gen d_gasp   = 100 * D.ln_gas
gen d_brent  = 100 * D.ln_brent

* card spending is measured relative to January 2020, so use ln(1 + value)
gen ln_all1  = ln(1 + spend_q1)
gen ln_all4  = ln(1 + spend_q4)
gen ln_rest1 = ln(1 + spend_acf_q1)
gen ln_rest4 = ln(1 + spend_acf_q4)

* gap = weekly spending growth in lowest-income minus highest-income areas
gen gap_all  = 100 * (D.ln_all1 - D.ln_all4)
gen gap_rest = 100 * (D.ln_rest1 - D.ln_rest4)

ivregress 2sls gap_all L.gap_all (d_gasp = d_brent L.d_brent), vce(hac nwest 4)
estat firststage
estimates store gap_all

ivregress 2sls gap_rest L.gap_rest (d_gasp = d_brent L.d_brent), vce(hac nwest 4)
estat firststage
estimates store gap_rest

etable, estimates(gap_all gap_rest) keep(d_gasp) mstat(N) column(estimates) showstars showstarsnote
restore

* Step 7: export tables for the appendix
etable, estimates(ols1 ols2 iv1 iv2) keep(d_gas) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 1. OLS vs IV: non-gas spending per extra dollar of gas spending") ///
    export("04_output/tables/table1_ols_iv.docx", replace)

etable, estimates(h0 h3 h6 h12) keep(dx) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 2. IV estimates by months after the shock") ///
    export("04_output/tables/table2_horizons.docx", replace)

etable, estimates(rf0 rf3 rf6) keep(news_shock) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 3. Reduced form: effect of the news shock on non-gas spending") ///
    export("04_output/tables/table3_reduced_form.docx", replace)

etable, estimates(h0 brent both) keep(dx) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 4. Comparing instruments") ///
    export("04_output/tables/table4_instruments.docx", replace)

etable, estimates(fedfunds inflation vix) keep(news_shock) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 5. Other channels: response 3 months after the shock") ///
    export("04_output/tables/table5_channels.docx", replace)

etable, estimates(gap_all gap_rest) keep(d_gasp) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 6. Lowest- minus highest-income areas (weekly)") ///
    export("04_output/tables/table6_income_gap.docx", replace)

* Step 8: precision - drop pandemic months and use percent changes
* (chosen because 2020-21 swings and growing dollar scale inflate the noise)
gen ln_gas    = ln(gas)
gen ln_nongas = ln(nongas)
global controls_nc "L.unrate L.fedfunds L.infl L.vix"

* h = 0: percent changes, pandemic months dropped
gen py = 100 * D.ln_nongas
gen px = 100 * D.ln_gas
ivregress 2sls py L.py $controls_nc (px = news_shock) ///
    if sample & !inrange(month, tm(2020m3), tm(2021m12)), vce(hac nwest 5)
estat firststage
estimates store p0

* h = 3
replace py = 100 * (F3.ln_nongas - L.ln_nongas)
replace px = 100 * (F3.ln_gas - L.ln_gas)
ivregress 2sls py L.d_nongas $controls_nc (px = news_shock) ///
    if sample & !(month - 1 <= tm(2021m12) & month + 3 >= tm(2020m3)), vce(hac nwest 5)
estat firststage
estimates store p3

* h = 6
replace py = 100 * (F6.ln_nongas - L.ln_nongas)
replace px = 100 * (F6.ln_gas - L.ln_gas)
ivregress 2sls py L.d_nongas $controls_nc (px = news_shock) ///
    if sample & !(month - 1 <= tm(2021m12) & month + 6 >= tm(2020m3)), vce(hac nwest 8)
estat firststage
estimates store p6

etable, estimates(p0 p3 p6) keep(px) mstat(N) column(estimates) showstars showstarsnote
summarize gas nongas if sample & !inrange(month, tm(2020m3), tm(2021m12))

etable, estimates(p0 p3 p6) keep(px) mstat(N) column(estimates) showstars showstarsnote ///
       title("Table 2b. IV elasticities, pandemic months excluded (percent changes)") ///
       export("04_output/tables/table2b_percent.docx", replace)
	  
* Step 9: Baumeister-Hamilton supply shocks as a second instrument (through June 2026)
gen nopand = !inrange(month, tm(2020m3), tm(2021m12))

* (a) BH shock alone, same month - sample runs into 2026 (start of Hormuz)
replace py = 100 * D.ln_nongas
replace px = 100 * D.ln_gas
ivregress 2sls py L.py $controls_nc (px = bh_shock) if nopand, vce(hac nwest 5)
estat firststage
estimates store bh0

* (b) both supply shocks together, plus the overidentification test (2000-2025)
ivregress 2sls py L.py $controls_nc (px = news_shock bh_shock) if nopand, vce(hac nwest 5)
estat firststage
estat overid
estimates store sup0

* (c) BH shock alone, 3 months
replace py = 100 * (F3.ln_nongas - L.ln_nongas)
replace px = 100 * (F3.ln_gas - L.ln_gas)
ivregress 2sls py L.d_nongas $controls_nc (px = bh_shock) ///
    if !(month - 1 <= tm(2021m12) & month + 3 >= tm(2020m3)), vce(hac nwest 5)
estat firststage
estimates store bh3

* Step 9b: same months as the news shock (2000-2025), to see if 2026 drives the BH result
replace py = 100 * D.ln_nongas
replace px = 100 * D.ln_gas
ivregress 2sls py L.py $controls_nc (px = bh_shock) if nopand & !missing(news_shock), vce(hac nwest 5)
estat firststage
estimates store bh0s

* Step 9c: same instrument check as Step 1b, applied to the BH shock
regress bh_shock $controls, robust

etable, estimates(p0 bh0 bh0s sup0 p3 bh3) keep(px) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 4b. Two supply-shock instruments (percent changes, pandemic excluded)") ///
    export("04_output/tables/table4b_two_shocks.docx", replace)
	
* ============================================================
* Step 10: Dynamic causal effects of the oil supply news shock (S&W Ch. 16)
* Specification chosen before running: 12 lags, 3 leads, HAC lags 5,
* pandemic months (Mar 2020-Dec 2021) excluded
* force in newey: to bridge gap in months excluded 
* ============================================================
gen g_ng    = 100 * D.ln_nongas                      // % growth, real non-gas spending
gen g_gas   = 100 * D.ln_gas                         // % growth, real gas spending
gen g_brent = 100 * (ln(brent) - ln(L.brent))        // % change in Brent

* --- 10a. Distributed lag model, cumulative multipliers ---
* Each coefficient = total effect after k months (S&W cumulative multiplier trick).
* No controls: shock is exogenous; lagged macro controls would be bad controls.
newey g_ng L(0/11)D.news_shock L12.news_shock if nopand, lag(5) force 
testparm L(0/11)D.news_shock L12.news_shock
estimates store dl_ng

newey g_gas L(0/11)D.news_shock L12.news_shock if nopand, lag(5) force 
testparm L(0/11)D.news_shock L12.news_shock
estimates store dl_gas

* --- 10b. Was the shock priced in before the news? (leads = placebo) ---
newey g_brent F(1/3).news_shock L(0/3).news_shock if nopand, lag(5) force 
testparm F(1/3).news_shock
estimates store lead_brent

newey g_gas F(1/3).news_shock L(0/3).news_shock if nopand, lag(5) force
testparm F(1/3).news_shock
estimates store lead_gas

newey g_ng F(1/3).news_shock L(0/3).news_shock if nopand, lag(5) force 
testparm F(1/3).news_shock
estimates store lead_ng

* --- 10c. BH supply shock, holding announcement news fixed ---
ivregress 2sls g_ng L.g_ng $controls_nc L(0/3).news_shock (g_gas = bh_shock) ///
    if nopand & !missing(news_shock), vce(hac nwest 5)
estat firststage
estimates store bh_clean

* --- 10d. Where does the cut show up? Same model by spending type ---
* Split chosen before running; all three reported. Nondurables exclude gasoline.
gen dur    = (pce_dur/12) / (pce_core_price/100)
gen nondur = ((pce_nondur - pce_gas)/12) / (pce_core_price/100)
gen serv   = (pce_serv/12) / (pce_core_price/100)
gen g_dur    = 100 * (ln(dur)    - ln(L.dur))
gen g_nondur = 100 * (ln(nondur) - ln(L.nondur))
gen g_serv   = 100 * (ln(serv)   - ln(L.serv))

newey g_dur L(0/11)D.news_shock L12.news_shock if nopand, lag(5) force 
testparm L(0/11)D.news_shock L12.news_shock
estimates store dl_dur

newey g_nondur L(0/11)D.news_shock L12.news_shock if nopand, lag(5) force 
testparm L(0/11)D.news_shock L12.news_shock
estimates store dl_nondur

newey g_serv L(0/11)D.news_shock L12.news_shock if nopand, lag(5) force 
testparm L(0/11)D.news_shock L12.news_shock
estimates store dl_serv

* --- Tables ---
etable, estimates(dl_ng dl_gas) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 8. Cumulative effect of the news shock (%), distributed lag model") ///
    export("04_output/tables/table8_distributed_lag.docx", replace)
etable, estimates(lead_brent lead_gas lead_ng) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 9. Leads of the news shock: was it priced in early?") ///
    export("04_output/tables/table9_leads.docx", replace)
etable, estimates(bh0s bh_clean) keep(g_gas px) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 10. BH instrument with and without news-shock controls") ///
    export("04_output/tables/table10_bh_clean.docx", replace)
etable, estimates(dl_ng dl_dur dl_nondur dl_serv) mstat(N) column(estimates) showstars showstarsnote ///
    title("Table 11. Cumulative effect of the news shock by spending type (%)") ///
    export("04_output/tables/table11_by_type.docx", replace)	
	
* Step 11 VIFs and Multicollinearity Checks	
*1. Main distributed lag model, original form (13 lags of the shock) VIFs
regress g_ng L(0/12).news_shock if nopand
estat vif

*2. Same model in cumulative form
regress g_ng L(0/11)D.news_shock L12.news_shock if nopand 
estat vif

*3. OLS with controls (Table 1, column 2)
regress d_nongas d_gas $controls if sample 
estat vif

*4. Optional: correlation among controls 
correlate L.d_nongas L.unrate L.fedfunds L.infl L.vix
	