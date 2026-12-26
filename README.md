Level 2 (SQL) is the relational staging and query validation layer in the three-level data analysis pipeline (Excel → SQL → Power BI). 
Executed in Microsoft SQL Server Management Studio 22 (SSMS 22) against the CleanedData1 database (dbo.[Cleaned Data1]).
This stage loads the cleaned Excel export, checks baseline KPIs, and runs T-SQL analytical queries covering top products, top customers, regional/market revenue, category margins, discounting, loss-making orders, monthly trends, sub-categories, and shipping modes.

SQL Insights:
Which market generates the highest revenue? 
The top-ranked row in Query 8 identifies the primary geographic revenue engine and shows whether its profit scales proportionally with sales.

Which categories are least profitable? 
Queries 4 and 9 separate revenue volume from unit economics, exposing categories or sub-categories dragged down by heavy discounting or fulfillment costs.

Which category carries the highest discount? 
Query 5 highlights where promotional pricing is steepest, giving a direct check against your overall 14.3% baseline.

Which products and customers anchor performance? 
Queries 1 and 2 pinpoint the top 10 profit-generating SKUs and top 10 sales accounts so you can see if revenue concentration matches margin concentration.

Which regions lead sales? 
Query 3 ranks regional demand and flags areas where top-line orders underperform on net profit.

How severe are loss-making orders? 
Query 6 isolates negative-profit transactions (ordered from deepest loss upward) so discounting and shipping anomalies can be audited.

How does demand move over time? Query 7 surfaces seasonal peaks and troughs across year_month without alphabetical sorting bugs.

Which shipping mode is most commonly used? Query 10 shows the dominant ship_mode by line-item share alongside its average transit time (DATEDIFF), helping balance delivery speed against cost.
