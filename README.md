# Australian Housing Affordability, 2011–2026

**Author:** Tejas Naphade · Master of Data Science, Adelaide University **Tools:** R, tidyverse, ggplot2, Quarto, Git/GitHub, renv

## In plain English

Rent and wages both rise over time, but not always at the same speed. This project uses public Australian Bureau of Statistics (ABS) data to check whether rents have grown faster than wages in each Australian state and territory since 2011, and what might explain the differences.

## Why this project

I wanted a portfolio project that covers a full data analysis workflow in R: finding public data, cleaning it, joining sources, exploring it, modelling it, and communicating results. Housing affordability is a topic most people care about, so findings are easy to explain.

## Question

Have rents grown faster than wages in Australian states and territories since 2011, and what explains the differences between them?

## Sub-questions

1.  Which states and territories show the widest gap between rent growth and wage growth?
2.  Does higher housing supply (building approvals) relate to slower rent growth in later quarters?
3.  Can quarterly rent growth be forecast four quarters ahead using a simple time series model?

## Data sources

All data come from the Australian Bureau of Statistics (abs.gov.au), released under Creative Commons.

| Dataset | Used for | Geography | Frequency | Start |
|---------------|---------------|---------------|---------------|---------------|
| Consumer Price Index: Rents | Rent growth | Capital city | Monthly, averaged to quarters | To confirm |
| Wage Price Index (Table 2b) | Wage growth | State/territory | Quarterly | Jun 2011 |
| Total Value of Dwellings (Tables 1, 2) | Dwelling prices | State; capital city vs rest of state | Quarterly | Sep 2011 |
| Building Approvals (state tables) | Housing supply | State/territory | Monthly, summed to quarters | To confirm |

## Method

1.  **Import** data into R with the `readabs` package.
2.  **Clean** and join all sources into one table (one row per state per quarter).
3.  **Measure affordability** with a rent-to-wage index: Rent CPI index ÷ Wage Price Index, both set to 100 at September 2011. A rising value means rents are growing faster than wages.
4.  **Explore** trends with charts and maps.
5.  **Model** rent growth against building approvals using linear regression.
6.  **Forecast** rent growth with a basic time series model.
7.  **Report** findings in a Quarto document and a small Shiny dashboard.

## Limitations

- Rent data covers capital cities only; used as a proxy for each state.
- The metric shows change since 2011, not absolute affordability.
- Wage Price Index measures pay rates, not total household income.
- Correlation found in the model does not prove cause.

## What I am practising

Data import · cleaning with dplyr/tidyr · joins · dates with lubridate · visualisation with ggplot2 · maps with sf · time series with fable · regression with tidymodels · reproducible reporting with Quarto, renv and Git

## Project structure

```         
data/raw/      downloaded ABS files (not edited)
data/clean/    cleaned, joined data
R/             analysis scripts, numbered in run order
outputs/       charts and tables
```

## Status

- [x] Step 1: Question and data sources defined
- [ ] Step 2: Import data
- [ ] Step 3: Clean and join
- [ ] Step 4: Exploratory analysis
- [ ] Step 5: Maps
- [ ] Step 6: Time series
- [ ] Step 7: Modelling
- [ ] Step 8: Dashboard
- [ ] Step 9: Report
