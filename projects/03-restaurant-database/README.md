# Restaurant Database Design & Analysis (SQL)

**Business question:** How do pricing and menu variety compare across a group of restaurants and the chefs who work there?

**Tools:** MySQL  **Skills:** schema design, many-to-many relationships, joins, aggregation, subqueries

## Data model
`restaurants` and `chefs` are linked through **`works`**. `restaurants` and `foods` are linked through **`serves`**, which also records the date each item was sold. Both bridge tables model many-to-many relationships. Sample data is in [`data/`](data/): 6 restaurants, 6 chefs and 12 dishes.

## Queries & results
| Question | Finding |
|---|---|
| Average menu price by restaurant | La Trattoria, Bistro Paris and Indian Spice tie for the highest at **$13.50**. Taco Town is lowest at **$9.50**. |
| Most expensive item per restaurant | Bistro Paris has the top item, Coq au Vin at **$18**. |
| Menu variety (distinct food types) | Sushi Haven is the only restaurant serving 2 cuisine types. |
| Average price by chef | It ranges from **$11.50 to $12.75** across chefs. |
| Highest-priced restaurant | **3-way tie** at $13.50. See the fix below. |

**Fix I made:** the original version of the last query sorted the results and took the top row, which silently drops tied restaurants. The improved version compares each restaurant's average to the maximum average with a subquery, so it returns **every** restaurant tied for the top.

## Files
- [`restaurant_queries.sql`](restaurant_queries.sql): `CREATE TABLE` statements and 5 analysis queries
- [`data/`](data/): CSVs for each table
