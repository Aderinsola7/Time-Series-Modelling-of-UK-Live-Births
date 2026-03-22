#-----------------------------------------------------------
# ASDV Task 3 - Time Series: UK Live Births
#-----------------------------------------------------------

library(readxl)
library(forecast)
library(tseries)

#-----------------------------------------------------------
# 1. IMPORTING DATA FROM THE 'Birth' SHEET
#-----------------------------------------------------------

#importing data
file_name <- "Vital statistics in the UK.xlsx"

excel_sheets(file_name)

# Reading the Birth sheet, skipping the note rows above the header.
births_raw <- read_excel(
  file_name,
  sheet = "Birth",
  skip  = 5        # skipping notes / titles
)

# Checking what i've done
head(births_raw)
names(births_raw)


#-----------------------------------------------------------
# 2. CLEANING TO: Year + UK_births
#-----------------------------------------------------------

# Converting the UK births column to numeric.
# Any ':' or non-numeric text becomes NA.
births_df <- data.frame(
  Year = births_raw$Year,
  UK_births = suppressWarnings(
    as.numeric(births_raw$`Number of live births: United Kingdom`)
  )
)

# Removing rows where Year or UK_births is NA
births_df <- births_df[!is.na(births_df$Year) & 
                         !is.na(births_df$UK_births), ]

# Making sure Year is numeric and sorted
births_df$Year <- as.numeric(births_df$Year)
births_df       <- births_df[order(births_df$Year), ]

# Quick sanity check
head(births_df)
tail(births_df)
summary(births_df)


#-----------------------------------------------------------
# 3. CREATING THE TIME-SERIES OBJECT
#-----------------------------------------------------------

start_year <- min(births_df$Year)
end_year   <- max(births_df$Year)

births_ts <- ts(
  births_df$UK_births,
  start     = start_year,
  end       = end_year,
  frequency = 1    # annual data
)

births_ts   


#-----------------------------------------------------------
# 4. PLOTTING THE RAW SERIES 
#-----------------------------------------------------------

plot(
  births_ts,
  main = "Annual Number of Live Births – United Kingdom",
  xlab = "Year",
  ylab = "Number of live births"
)


#-----------------------------------------------------------
# 5. CHECK AUTOCORRELATION & STATIONARITY
#-----------------------------------------------------------

# Plotting ACF and PACF for the original series
par(mfrow = c(1, 2))   
acf(births_ts,  main = "ACF of annual UK births")
pacf(births_ts, main = "PACF of annual UK births")
par(mfrow = c(1, 1))   

# Checking how many differences are suggested for stationarity
ndiffs(births_ts)

# Creating the first-differenced series (change in births each year)
births_diff <- diff(births_ts)
# Plotting the differenced series
plot(
  births_diff,
  main = "First difference of annual UK births",
  xlab = "Year",
  ylab = "Change in number of live births"
)

# ACF and PACF of the differenced series
par(mfrow = c(1, 2))
acf(births_diff,  main = "ACF of differenced series")
pacf(births_diff, main = "PACF of differenced series")
par(mfrow = c(1, 1))


#-----------------------------------------------------------
# 6. FIT ARIMA MODEL (MODEL 1) USING auto.arima
#-----------------------------------------------------------

# Fitting an ARIMA model to the original series.
# auto.arima() chooses p, d, q 
model1 <- Arima(births_ts,
                order = c(0, 1, 0),
                include.drift = FALSE)

# Viewing the chosen ARIMA model and its coefficients
model1
summary(model1)

# Checking residuals from Model 1 (diagnostics)
# This gives: residual time series, ACF of residuals,
# histogram + normal curve, and Ljung–Box test.
checkresiduals(model1)


#-----------------------------------------------------------
# 7. FIT A SIMPLE COMPARISON MODEL (MODEL 2)
#    RANDOM WALK WITH DRIFT
#-----------------------------------------------------------

# ARIMA(0, 1, 0) with a drift term.
model2 <- Arima(
  births_ts,
  order         = c(0, 1, 0),
  include.drift = TRUE
)
# Viewing the model summary
model2
summary(model2)

# Residual diagnostics for Model 2
checkresiduals(model2)


#-----------------------------------------------------------
# 8. FORECASTS FROM BOTH MODELS
#-----------------------------------------------------------

# Choosing how many years ahead to forecast
forecast_horizon <- 10   # e.g. next 10 years

# Forecasts from Model 1 (auto.arima model)
fc1 <- forecast(model1, h = forecast_horizon)

# Forecasts from Model 2 (random walk with drift)
fc2 <- forecast(model2, h = forecast_horizon)

# Plotting forecasts from Model 1
plot(
  fc1,
  main = "Forecasts for UK births – Model 1 (ARIMA)", xlab = "Year", ylab = "Number of live births"
)
# Plotting forecasts from Model 2
plot(
  fc2,
  main = "Forecasts for UK births – Model 2 (random walk with drift)", xlab = "Year", ylab = "Number of live births"
)

# numeric values of the forecast objects
fc1
fc2
