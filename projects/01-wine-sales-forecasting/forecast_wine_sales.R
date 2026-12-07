# =============================================================
# Forecasting Australian Wine Sales: ARIMA vs. ETS
# Author: Sidharth Sreedhar
# Data: forecast::wineind - monthly Australian wine sales by
#       wine makers (bottles <= 1 litre), Jan 1980 - Aug 1994
# Question: How much wine will sell over the next 12 months,
#           and which model should a planner trust?
# =============================================================

library(forecast)
library(ggplot2)

set.seed(42)
dir.create("images", showWarnings = FALSE)

# ---- 1. Explore ---------------------------------------------
data("wineind")
cat("Observations:", length(wineind), "| Frequency:", frequency(wineind),
    "| Range:", format(start(wineind)), "to", format(end(wineind)), "\n")

p_series <- autoplot(wineind) +
  labs(title = "Monthly Australian Wine Sales, 1980-1994",
       x = NULL, y = "Litres sold") +
  theme_minimal()
ggsave("images/01_sales_history.png", p_series, width = 8, height = 4, dpi = 150)

p_season <- ggseasonplot(wineind, year.labels = FALSE) +
  labs(title = "Seasonality: sales peak every December",
       x = NULL, y = "Litres sold") +
  theme_minimal()
ggsave("images/02_seasonality.png", p_season, width = 8, height = 4, dpi = 150)

# ---- 2. Hold out the last 12 months to test honestly -------
train <- window(wineind, end = c(1993, 8))
test  <- window(wineind, start = c(1993, 9))
h     <- length(test)

fits <- list(
  "Seasonal naive (baseline)" = snaive(train, h = h),
  "ARIMA" = forecast(auto.arima(train), h = h),
  "ETS"   = forecast(ets(train), h = h)
)

results <- do.call(rbind, lapply(names(fits), function(m) {
  acc <- accuracy(fits[[m]], test)["Test set", c("RMSE", "MAE", "MAPE")]
  data.frame(Model = m, t(round(acc, 1)), check.names = FALSE)
}))
results <- results[order(results$MAPE), ]
print(results, row.names = FALSE)
write.csv(results, "model_comparison.csv", row.names = FALSE)

p_test <- autoplot(window(wineind, start = c(1990, 1))) +
  autolayer(fits[["ARIMA"]], series = "ARIMA", PI = FALSE) +
  autolayer(fits[["ETS"]], series = "ETS", PI = FALSE) +
  autolayer(fits[["Seasonal naive (baseline)"]], series = "Seasonal naive", PI = FALSE) +
  labs(title = "Holdout test: forecasts vs. actual sales (Sep 1993 - Aug 1994)",
       x = NULL, y = "Litres sold", colour = "Model") +
  theme_minimal()
ggsave("images/03_holdout_test.png", p_test, width = 8, height = 4, dpi = 150)

# ---- 3. Check the winning model's residuals -----------------
best_name <- results$Model[1]
cat("\nBest model on holdout:", best_name, "\n")
best_full <- if (best_name == "ETS") ets(wineind) else auto.arima(wineind)
print(best_full)
lb <- Box.test(residuals(best_full), lag = 24, type = "Ljung-Box",
               fitdf = length(coef(best_full)))
print(lb)
png("images/04_residuals.png", width = 1200, height = 700, res = 150)
checkresiduals(best_full, test = FALSE)
dev.off()

# ---- 4. Final 12-month forecast on all data -----------------
fc <- forecast(best_full, h = 12)
print(fc)
p_fc <- autoplot(fc, include = 60) +
  labs(title = paste0("12-month forecast (", best_name, "), with 80% and 95% ranges"),
       x = NULL, y = "Litres sold") +
  theme_minimal()
ggsave("images/05_final_forecast.png", p_fc, width = 8, height = 4, dpi = 150)

write.csv(data.frame(Month = format(as.Date(paste(floor(time(fc$mean)),
                                round((time(fc$mean) %% 1) * 12) + 1, 1, sep = "-")), "%b %Y"),
                     Forecast = round(fc$mean),
                     Low_95 = round(fc$lower[, 2]),
                     High_95 = round(fc$upper[, 2])),
          "forecast_next_12_months.csv", row.names = FALSE)
cat("\nTotal forecast, next 12 months:", round(sum(fc$mean)), "\n")
cat("Total actual, last 12 months:  ", sum(tail(wineind, 12)), "\n")
