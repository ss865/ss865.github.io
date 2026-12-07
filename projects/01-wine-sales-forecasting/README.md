# Forecasting Monthly Wine Sales: ARIMA vs. ETS

**Business question:** How much wine will sell over the next 12 months, and which forecasting model should a planner trust?

**Tools:** R · `forecast` · `ggplot2`  **Skills:** time-series analysis, model selection, out-of-sample validation, residual diagnostics

---

## TL;DR
- Compared **ARIMA**, **ETS** and a **seasonal-naive baseline** on a 12-month holdout the models never saw.
- **ARIMA won**, with **9.4% MAPE**: about 11% lower RMSE than the baseline and about 10% lower than ETS.
- Final model, **ARIMA(1,1,2)(0,1,1)[12]**, forecasts **~314,800 litres** over the next 12 months, about 1% above the prior year, with a **December peak of ~37,400 litres**.

## Data
`wineind` (built into the `forecast` package): monthly Australian wine sales by wine makers in bottles of 1 litre or less, **Jan 1980 to Aug 1994** (176 months).

![Sales history](images/01_sales_history.png)

Sales follow a strong seasonal pattern. They **peak every December** (holiday demand) and **drop sharply in January**.

![Seasonality](images/02_seasonality.png)

## Method
1. **Hold out the last 12 months** (Sep 1993 to Aug 1994) as a test set. This tests each model on data it hasn't seen, not on its own training fit.
2. **Fit three models** on the training data:
   - *Seasonal naive:* "same month last year." Any real model has to beat this.
   - *ARIMA:* selected automatically with `auto.arima()`.
   - *ETS:* exponential smoothing, selected with `ets()`.
3. **Score** each model on the holdout using RMSE, MAE and MAPE.
4. **Refit the winner on all the data**, check its residuals, and forecast 12 months ahead.

## Results

| Model | RMSE | MAE | MAPE |
|---|---|---|---|
| **ARIMA** | **2,684** | **2,032** | **9.4%** |
| ETS | 2,970 | 2,098 | 9.8% |
| Seasonal naive (baseline) | 3,114 | 2,343 | 10.5% |

![Holdout test](images/03_holdout_test.png)

**Residual check:** the Ljung-Box test gives p = 0.10, so there's no significant autocorrelation left in the residuals. The model has captured the trend and the seasonality.

![Residuals](images/04_residuals.png)

## Final forecast

![12-month forecast](images/05_final_forecast.png)

| Month | Forecast (litres) | 95% range |
|---|---|---|
| Sep 1994 | 25,249 | 20,694 – 29,803 |
| Dec 1994 | **37,374** | 32,794 – 41,955 |
| Jan 1995 | 16,063 | 11,458 – 20,669 |
| Aug 1995 | 26,375 | 21,563 – 31,186 |

All 12 months are in [`forecast_next_12_months.csv`](forecast_next_12_months.csv).

## Business takeaways
- **Build inventory before Q4.** December demand is more than double January demand.
- **Plan using the ranges, not just the point forecast.** The 95% ranges are about ±4,500 litres per month. Use the upper end to set safety stock and the point forecast for production plans.
- **ARIMA's edge over the baseline is real but modest.** That's typical for a series this seasonal. Re-run the comparison as new data arrives.

## Run it
```r
install.packages(c("forecast", "ggplot2"))
source("forecast_wine_sales.R")   # regenerates every chart and CSV
```

## What I'd do next
- Add a time-series cross-validation (`tsCV`) for a more robust model comparison.
- Try `prophet` or a regression with holiday effects.
- Apply the same workflow to manufacturing demand planning: forecasting part demand against a customer's demand plan.
