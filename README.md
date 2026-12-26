# The Case of the Missing Second Order

100K orders from a Brazilian marketplace, and one question that stood out: **why did only 3 in 100 customers order again?**

`PostgreSQL` · `SQL` · `Power BI` · `2016–2018`

## At a glance

| Revenue | Delivered orders | Repeat customers | Late deliveries |
|:---:|:---:|:---:|:---:|
| **R$13.22M** | **96K** | **3%** | **6.7%*** |

<sub>*Share of delivered orders that have a review.</sub>

## Dashboard

![Sales dashboard](sales.png)
![Delivery dashboard](delivery.png)

## What I found

### Sales grew, then levelled off
Monthly revenue went from about R$112K in January 2017 to about R$1M in November 2017, the Black Friday month. In 2018 it stayed roughly flat.

### Five categories to watch

```text
Health & beauty       ████████████████████  R$1.23M
Watches & gifts       ███████████████████   R$1.17M
Bed, bath & table     █████████████████     R$1.02M
Sports & leisure      ███████████████       R$0.95M
Computer accessories  ██████████████        R$0.89M
```

Watches & gifts earns about R$212 per order, while bed, bath & table earns about R$110.

### Most customers never came back
Of 93,358 customers, only 2,801 had more than one delivered order.

### Late parcels, lower ratings

```text
On time   4.29  █████████████████
Late      2.27  █████████
```

## What I would try next

| Problem | Idea | How I would check it |
|---|---|---|
| Late deliveries | Warn customers early | Review scores |
| One-time buyers | A/B test a comeback offer | Repeat rate |
| Growth has slowed | Test promotions in top categories | Extra revenue |

## How it works

```mermaid
flowchart LR
    A[Kaggle CSVs] --> B[PostgreSQL] --> C[SQL] --> E[Findings]
    B --> D[Power BI] --> E
```

| Query | Question |
|---|---|
| [Monthly revenue](sql/01_monthly_revenue.sql) | How are sales moving? |
| [Top categories](sql/02_top_categories.sql) | What earns the most? |
| [Repeat customers](sql/03_repeat_customers.sql) | Who comes back? |
| [Delivery and reviews](sql/04_delivery_reviews.sql) | Are delays linked to ratings? |

Data: [Olist public dataset on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Keep in mind

- Late delivery and low ratings are linked, but that does not prove cause.
- Newer customers had less time to order again.
- Revenue counts delivered items only, without freight.
- The trend chart leaves out 2016 because there is very little data.
