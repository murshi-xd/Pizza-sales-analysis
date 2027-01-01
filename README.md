# Pizza sales analysis

An analysis of a year of pizza orders, using SQL and a two-page Tableau dashboard. It shows when customers order, what they buy, and which pizzas sell best and worst.

![Home page of the dashboard, showing key figures, sales by hour and week, and revenue by category and size](dashboard/home.png)

![Best and worst sellers page, ranking pizzas by revenue, quantity and number of orders](dashboard/performance.png)

## Key figures for 2015

| Revenue | Orders | Pizzas sold | Average order | Pizzas per order |
|---|---|---|---|---|
| $817,860 | 21,350 | 49,574 | $38.31 | 2.32 |

## Findings

- **Busiest times:** sales peak from 12 pm to 2 pm, and again from 5 pm to 7 pm. Friday has the most orders and Sunday the fewest.
- **Sizes:** large pizzas bring in 46% of revenue. XL and XXL together bring in under 2%.
- **Categories:** Classic leads with 27% of revenue, but all four categories are within about 3 percentage points of each other.
- **Best sellers:** the Thai Chicken Pizza earns the most ($43,434), while the Classic Deluxe sells the most (2,453).
- **Worst seller:** the Brie Carre Pizza is last for revenue, quantity and orders. It sold 490, about half as many as the next lowest.

## What the business could do

- Plan staff and ingredients around the lunch and early evening peaks, especially on Fridays.
- Review whether the Brie Carre Pizza and the XXL size, which sold only 28, are worth keeping.
- Test offers on Sundays, the quietest day.

## Files

| Path | Contents |
|---|---|
| `data/pizza_sales.xlsx` | 48,620 order lines, with date, time, size, category, price and ingredients |
| `sql/pizza_sales_queries.sql` | 18 queries behind the figures, written for Google BigQuery |
| `dashboard/pizza_sales.twb` | Tableau workbook |
| `dashboard/assets/` | Background images and icons used in the dashboard |
| `docs/sql_queries_with_results.docx` | Original query document with result screenshots |

## Use it

**Queries:** save the Excel file as CSV, load it into a BigQuery table called `pizza_sales.sales`, then run the SQL file.

**Dashboard:** the workbook was built on a local database, so Tableau will ask for the data when you open it. Connect it to `data/pizza_sales.xlsx`. You may also need to choose the images again from `dashboard/assets/`.

## Licence

The SQL is available under the [MIT licence](LICENSE).
