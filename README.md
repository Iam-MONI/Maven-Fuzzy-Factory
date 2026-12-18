# Maven-Fuzzy-Factory

This project analyses data from Maven Fuzzy Factory, an online retailer that sells soft toys. The dataset covers about four years of business activity, including website sessions, orders, products and refunds. Using SQL for querying and Power BI for visualisation, the analysis explores revenue and product performance, the marketing sources that drive traffic, session-to-order conversion, refunds and monthly trends, with the aim of turning the raw data into clear insights that support better business decisions.

## Purpose

The purpose of this analysis is to understand how Maven Fuzzy Factory is performing and to turn its raw data into insights that support better business decisions. Specifically, it aims to:

•	Measure overall performance through total revenue, number of orders and average order value.

•	Identify which products generate the most revenue and which perform poorly.

•	Find out which marketing sources drive the most website traffic and which convert visitors into customers.

•	Track the session-to-order conversion rate to see how well the website turns visits into sales.

•	Assess the number and value of refunds and their impact on revenue.

•	Spot monthly trends, including the highest and lowest revenue months, to guide planning and seasonal strategy.

Together, these findings help the business decide where to focus its marketing spend, which products to promote, and how to improve sales and reduce losses.


## Data Source

Maven Fuzzy Factory dataset provided as part of the AnalystLab Africa data analytics internship (week 2 task). The raw CSV files are included in this repository for reproducibility:

| File | Description |
|------|-------------|
| [website_sessions.csv](Week%202/website_sessions.csv) | Website visits and traffic sources |
| [website_pageviews.csv](Week%202/website_pageviews.csv) | Pages viewed in each session |
| [orders_mav.csv](Week%202/orders_mav.csv) | Customer orders |
| [order_items.csv](Week%202/order_items.csv) | Products in each order |
| [order_item_refunds.csv](Week%202/order_item_refunds.csv) | Refunded items |
| [products.csv](Week%202/products.csv) | Product details |
| [maven_fuzzy_factory_data_dictionary.csv](Week%202/maven_fuzzy_factory_data_dictionary.csv) | Describes every column in the dataset |



## Highlights

•	Strong sales base: 40.03K orders generated $1.94M in revenue, with an average order value of $59.99.

•	One star product: The Original Mr. Fuzzy earned $1.21M, about 62% of total revenue, followed by The Forever Love Bear ($0.35M), The Birthday Sugar Panda ($0.23M) and The Hudson River Mini Bear ($0.15M).

•	Refunds are moderate: $85.34K was refunded across 1,731 items, roughly 4.4% of revenue. The Original Mr. Fuzzy accounts for the largest share, which is expected given its sales volume.

•	Desktop dominates: Desktop brings in 69% of the 472.87K sessions and converts at 8.50%, compared with 3.09% on mobile.

•	Mobile is the biggest opportunity: Nearly a third of visitors are on mobile, but they convert at about a third of the desktop rate.

•	gsearch leads traffic: It drives the most sessions by a wide margin, followed by bsearch and socialbook.

•	Clear seasonality: Revenue peaks in November, December and January, and dips between April and June.

•	Weekly pattern: Sessions are highest on Monday and Sunday and lowest on Friday.


## Key questions this analysis answers

1.	What are the total orders, total revenue and average order value?
2.	Which products generate the most revenue, and which perform worst?
3.	Which marketing sources drive the most website sessions?
4.	What is the overall session-to-order conversion rate, and how does it differ by device?
5.	How many items were refunded, what is their total value, and which products are refunded most?
6.	Which months record the highest and lowest revenue, and is there a seasonal pattern?
7.	Which days of the week attract the most traffic?
8.	Is mobile underperforming compared with desktop, and by how much?


## Business insights

1. Revenue depends heavily on one product.
The Original Mr. Fuzzy brings in about 62% of revenue ($1.21M of $1.94M). That makes it the engine of the business, but also a risk. Any stock problem, quality issue or price change on this one product would hit total revenue hard.
2. Mobile is the biggest missed opportunity.
Mobile accounts for about 31% of sessions but converts at 3.09%, compared with 8.50% on desktop. Visitors are arriving, but the mobile experience is losing them. Improving mobile checkout, page speed and layout could add a lot of orders without any extra marketing spend.
3. Marketing traffic relies on one channel.
gsearch drives most sessions, with bsearch and socialbook far behind. This makes traffic vulnerable to changes in cost or ranking on a single platform. The business should test the smaller channels and compare their conversion rates, not just their traffic.
4. Sales are seasonal.
Revenue peaks from November to January, probably because of the holiday and gifting season, and drops from April to June. This suggests building up stock and marketing before November and running promotions in the slow months.
5. Refunds are manageable but concentrated.
Refunds are about 4.4% of revenue ($85.34K). The Original Mr. Fuzzy has the largest refund value, but that mostly reflects its sales volume. Comparing refund value to revenue per product (refund rate) would show which product really has a quality problem. From the chart, The Birthday Sugar Panda looks relatively high for its size, so it is worth checking.
6. Traffic follows a weekly pattern.
Sessions peak on Monday and Sunday and are lowest on Friday. Email campaigns and ads could be timed for the high-traffic days, while the quieter days could be used for targeted offers.

## Recommendations

•	Improve the mobile experience first, since it has the highest potential return.

•	Reduce dependence on one product by promoting The Forever Love Bear and The Birthday Sugar Panda alongside Mr. Fuzzy (for example, bundles).

•	Plan stock and ad budgets around the November to January peak.

•	Investigate the cause of refunds on the top-refunded products.

•	Test and scale bsearch and socialbook if their conversion rates hold up.

## Business Impact

Each impact below follows the same process: what the data shows, why it matters, and what action it supports. Figures come from the Power BI dashboard.
1. Mobile conversion is the biggest growth opportunity
What the data shows: Mobile accounts for about 31% of the 472.87K sessions (roughly 146K visits) but converts at only 3.09%, compared with 8.50% on desktop.
Process: Sessions were counted by device type, and conversion rate was calculated as orders ÷ sessions for each device.
Impact: Visitors are reaching the site but being lost on mobile. If mobile conversion rose to even 5%, it would mean roughly 2,800 extra orders. At the $59.99 average order value, that is about $168K in extra revenue (around 9% of current revenue) with no extra marketing spend. This is an illustrative estimate, not a forecast.
2. Revenue depends too heavily on one product
What the data shows: The Original Mr. Fuzzy generated $1.21M of the $1.94M total revenue, about 62%.
Process: Revenue (SUM(price_usd)) was grouped by product name and ranked from highest to lowest.
Impact: The business has a single point of failure. A stock-out, supplier delay or quality issue on this one product would sharply reduce total revenue. Promoting the other three products, for example through bundles, would make income more stable.
3. Traffic relies on a single marketing channel
What the data shows: gsearch drives most website sessions, far ahead of bsearch and socialbook.
Process: Sessions were counted by utm_source to compare how much traffic each channel brings in.
Impact: If gsearch costs rise or its rankings fall, sessions and orders would drop quickly. Testing and growing the smaller channels, and comparing their conversion rates (not just traffic), would reduce this risk.
4. Sales are seasonal, which affects planning
What the data shows: Revenue peaks from November to January and is lowest from April to June.
Process: Revenue was grouped by month and compared across the year.
Impact: Without planning, the business risks stock-outs and missed sales during the peak, and idle capacity and cash pressure in slow months. Building stock and ad budgets ahead of November, and running promotions between April and June, would protect sales and margins.
5. Refunds reduce revenue and point to quality issues
What the data shows: $85.34K was refunded across 1,731 items, about 4.4% of revenue. The Original Mr. Fuzzy has the largest refund value.
Process: Refunds were counted and summed from the refunds table, then joined to order items and products to see which products are refunded most.
Impact: Refunds are not severe, but they are lost revenue. Reducing them by even a quarter would save about $21K over the period covered by the data (roughly four years). Comparing refund value to revenue per product would show which product has a genuine quality problem, since the top seller will naturally have the most refunds.


## Conclusion

Maven Fuzzy Factory has a solid sales base, with about $1.94M in revenue and an average order value of $59.99. However, its performance carries a few clear risks. Most revenue comes from a single product, The Original Mr. Fuzzy (about 62%), and most traffic comes from a single channel, gsearch. Mobile visitors also convert far less often than desktop visitors (3.09% against 8.50%). In addition, sales are seasonal, peaking from November to January, and refunds reduce revenue by about 4.4%.

The business can address these risks by improving the mobile experience, promoting its other products, testing smaller marketing channels, planning stock and ad spend around the peak season, and investigating why items are refunded. Together, these steps would make revenue higher, more stable and less dependent on one product or channel.

![Maven Fuzzy Factory dashboard](Week%202/Screenshot%202026-12-16%20015646.png)


## Author 

### AYODELE HARMONY BOLUWATIFE
