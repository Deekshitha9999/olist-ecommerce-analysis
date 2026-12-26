# 🕵️‍♀️ The Case of the Missing Second Order 📦

> 🛒 100K orders. 🇧🇷 One Brazilian marketplace. 🤔 Why did only **3 in 100** customers order again?

🐘 `PostgreSQL` · 🧮 `SQL` · 📊 `Power BI` · 🗓️ `2016–2018`

---

## 🎯 Scoreboard

| 💰 Money in | 📦 Delivered | 🔁 Came back | 🐢 Arrived late |
|:---:|:---:|:---:|:---:|
| **R$13.22M** | **96K** | **3%** | **6.7%*** |

<sub>*🔎 Share of delivered orders that have a review.</sub>

---

## 🖼️ The dashboards

### 💸 Sales
![💸 Sales dashboard](sales.png)

### 🚚 Delivery
![🚚 Delivery dashboard](delivery.png)

---

## 🧩 Clue #1: 📈 The growth spurt

🌱 **Jan 2017:** about R$112K
🚀 **Nov 2017:** about R$1M (🛍️ Black Friday month)
😐 **2018:** growth levels off

---

## 🧩 Clue #2: 🏆 What sells

```text
💄 Health & beauty     ████████████████████  R$1.23M
⌚ Watches & gifts     ███████████████████   R$1.17M
🛏️ Bed, bath & table   █████████████████     R$1.02M
⚽ Sports & leisure    ███████████████       R$0.95M
💻 Computer extras     ██████████████        R$0.89M
```

💡 ⌚ Watches earn about **R$212 per order**, while 🛏️ bed & bath earns about **R$110**.

---

## 🧩 Clue #3: 👻 The vanishing customers

```text
👥 Customers          93,358
🔁 Ordered again       2,801  (3%)
👋 Ordered only once  90,557  (97%)
```

---

## 🧩 Clue #4: ⏰ Late parcels, grumpy reviews

```text
✅ On time   ⭐ 4.29  █████████████████
🐢 Late      ⭐ 2.27  █████████
```

📉 A gap of about **2 stars**.

---

## 🛠️ What I would do next

| 🚨 Problem | 💊 Fix to try | 📏 How I'd check it |
|---|---|---|
| 🐢 Late parcels | 📲 Warn customers early | ⭐ Review scores |
| 👻 One-time buyers | 🎁 A/B test a comeback offer | 🔁 Repeat rate |
| 🏆 Top categories | 📣 Test promotions | 💰 Extra revenue |

---

## 🧪 Behind the scenes

```mermaid
flowchart LR
    A[📁 Kaggle CSVs] --> B[🐘 PostgreSQL] --> C[🧮 SQL] --> E[💡 Findings]
    B --> D[📊 Power BI] --> E
```

| 🗃️ Query | ❓ Question it answers |
|---|---|
| 📅 [Monthly revenue](sql/01_monthly_revenue.sql) | How are sales moving? |
| 🏆 [Top categories](sql/02_top_categories.sql) | What earns the most? |
| 🔁 [Repeat customers](sql/03_repeat_customers.sql) | Who comes back? |
| 🚚 [Delivery and reviews](sql/04_delivery_reviews.sql) | Do delays hurt ratings? |

📂 **Data:** [Olist on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

---

## ⚠️ Fine print

- 🔗 Late delivery and low ratings are linked, but this doesn't prove cause.
- ⏳ Newer customers had less time to come back.
- 🧊 Revenue counts delivered items only, without freight.
- 📉 2016 is too thin to show in the trend chart.

---

### 🙋‍♀️ Made by Deekshitha

💬 Spotted something interesting in the data? Open an issue and tell me!
