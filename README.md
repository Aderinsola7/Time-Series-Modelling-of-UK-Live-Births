# Time-Series-Modelling-of-UK-Live-Births
This project addresses a critical area of national planning: demographic forecasting. Acting as a data analyst for a UK government statistical agency, I utilized historical birth records to model and project population trends. Accurate short-term and medium-term predictions are vital for the sustainable delivery of public services, including maternity care, educational infrastructure, and broader social policy.The analysis focuses on the Vital Statistics in the UK dataset, specifically the annual counts of live births across the entire United Kingdom. Given that the data is structured as annual totals, it is uniquely suited for examining long-term structural shifts and cyclical movements without the noise of intra-annual seasonality.

Analytical Objectives
To provide a roadmap for future policy, the investigation follows three core objectives:
- Trend Analysis: Quantifying the long-term historical trajectory of births in the UK to identify significant demographic shifts.
- ARIMA Modeling: Implementing and reviewing Autoregressive Integrated Moving Average (ARIMA) models to capture the underlying stochastic processes of the data.
- Ten-Year Forecasting: Generating a decade-ahead forecast to assess future maternity and schooling requirements and evaluating the reliability of these projections for high-stakes policymaking.

Methodology & Time Series Logic
The technical execution involved preparing the time series by checking for stationarity and identifying the optimal $p$, $d$, and $q$ parameters for the ARIMA framework. Because annual data eliminates seasonal interference, the model focuses on:
- The Trend Component: Reflecting the overall direction (increase or decrease) of birth rates over decades.
- The Cyclical Component: Accounting for medium-term fluctuations that do not have a fixed period, often influenced by economic or social shifts.

The final output provides a data-driven outlook on the UK's future population growth, offering a critical lens through which policymakers can anticipate and prepare for the next generation's needs.
