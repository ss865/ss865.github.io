# E-Commerce Sales Analysis (SQL)

**Business question:** In an online electronics marketplace, which products, companies and customers drive revenue, and where is inventory missing?

**Tools:** MySQL  **Skills:** relational schema design, primary and foreign keys, referential integrity, multi-table joins, subqueries, CTEs, window functions

## The data model
Six tables: `merchants`, `products`, `sell` (merchant ↔ product, with price and quantity), `customers`, `place` (orders) and `contain` (order ↔ product).

**Integrity rules I added:**
- Primary keys on all six tables, including composite keys on the bridge tables `sell` and `contain`.
- Foreign keys with deliberate delete rules:
  - `CASCADE` where a child row means nothing without its parent, such as a merchant's listings.
  - `RESTRICT` where deleting the parent would erase business history, such as products that appear in past orders.

## Questions answered (10 queries)
| # | Business question | Technique |
|---|---|---|
| 1 | Which products are out of stock, and who sells them? | 3-table join + filter |
| 2 | Which products aren't listed by any seller? | `LEFT JOIN … IS NULL` (anti-join) |
| 3 | How many customers bought SATA drives but never a router? | `NOT IN` subquery |
| 4 | What would HP's networking prices be under a 20% sale? | Calculated column |
| 5 | What did a specific customer order, and from which company? | 5-table join |
| 6 | What were each company's total sales by year? | `GROUP BY` company + `YEAR()` |
| 7 | Which company had the highest annual revenue, and in which year? | Window function `RANK() OVER` |
| 8 | Which shipping method was cheapest on average? | `AVG` + ordering |
| 9 | What is each company's best-selling category in dollars? | CTE + `ROW_NUMBER() OVER (PARTITION BY …)` |
| 10 | Who are each company's highest- and lowest-spending customers? | CTE + self-join + correlated subqueries |

## Files
- [`ecommerce_analysis.sql`](ecommerce_analysis.sql): constraints and all 10 queries, each with a comment stating the business question.
