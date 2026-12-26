# Olist E-commerce Sales and Retention Analysis

Analysis of Brazilian e-commerce orders (2016–2018) using PostgreSQL and Power BI.

**Data:** [Olist public dataset on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Key findings
- Delivered orders brought in R$13.22M (excluding freight) from about 96K orders.
- Late orders averaged 2.27 stars, against 4.29 for on-time orders.
- Only 3% of customers placed more than one delivered order.
- Health & beauty was the top category by revenue (about R$1.23M).
- Revenue grew through 2017, peaked in November 2017 and was roughly flat in 2018.

## Recommendations
- Reduce late deliveries and warn customers early about delays.
- Test follow-up offers to bring first-time buyers back.
- Prioritize promotions in the top revenue categories and measure the results.

## Limitations
- The link between lateness and low reviews does not prove cause.
- Recent customers had less time to place a second order.

## Dashboard
![Sales dashboard](sales.png)
![Delivery dashboard](delivery.png)

## SQL queries
See the [sql](sql) folder.
