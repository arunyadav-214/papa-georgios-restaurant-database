![Papa Georgios restaurant database: a receipt for Order #1 with each line labelled by the table it comes from](images/banner.png)

# Papa Georgios Restaurant Database

A relational database for a restaurant, written in MySQL. It covers staff, menu, orders, payments, promotions, loyalty points, inventory and suppliers.

Group project for CS 488 Database Systems.

| Tables | Columns | Foreign keys | Check constraints | Unique constraints | Sample rows |
|:--:|:--:|:--:|:--:|:--:|:--:|
| 36 | 166 | 42 | 36 | 12 | 206 |

## Run it

You need MySQL 8.0.16 or later, because older versions ignore `CHECK` constraints.

```bash
git clone https://github.com/arunyadav-214/papa-georgios-restaurant-database.git
cd papa-georgios-restaurant-database
mysql -u root -p < Papa_Georgios_Restaurant_final.sql
```

In MySQL Workbench, open the `.sql` file and run the whole script.

> The script drops and recreates a database named `pg_restaurant2026`, so running it again resets the data.

Then try the sample queries:

```bash
mysql -u root -p -t < queries/sample_queries.sql
```

## What it models

| Area | What it covers |
|---|---|
| **People & Staffing** | Employees, job and pay history, qualifications, schedules, time clock, supervisors |
| **Menu & Preparation** | Items, sizes, price history, ingredients, qualifications needed to prepare a dish |
| **Customers & Sales** | Orders, order items, status history, payments, ratings |
| **Loyalty & Promotions** | Order and item discounts, loyalty accounts, points, coupons |
| **Inventory & Suppliers** | Stock levels, stock movements, low-stock alerts, vendors and their prices |

<details>
<summary><b>Show the schema map</b> (all 36 tables and 42 relationships)</summary>
<br>

![Schema map of all 36 tables, grouped by area](images/schema-map.png)

</details>

## Design choices

- **Prices are kept as history.** `menu_price_history` stores each price with its dates, and `order_items` stores the price at the time of sale, so a menu change never rewrites an old order.
- **The database rejects bad data.** A check payment needs a check number, a card payment needs a card brand, ratings must be 1 to 5, and a percent discount can't be more than 100.
- **Every foreign key has a delete rule.** `RESTRICT` protects records such as payments and pay history, `CASCADE` removes dependent details, and `SET NULL` clears optional links.
- **Many-to-many links get their own tables**, such as `menu_item_sizes`, `menu_item_ingredients` and `vendor_inventory_items`.

These statements should all fail:

| Try this | Blocked by |
|---|---|
| Rate food 9 out of 5 | `chk_food_rating` |
| Pay by check with no check number | `chk_payment_method` |
| Place an order for a customer who doesn't exist | Foreign key on `orders` |
| Delete a customer who has orders | `ON DELETE RESTRICT` |

Some rules are left to the application, such as issuing a $10 coupon at 100 points and checking that a promotion is active on the order date.

## Sample query

Hours worked and wages owed for hourly staff, from [`queries/sample_queries.sql`](queries/sample_queries.sql):

```text
+-----------------+-----------+--------------+-----------+
| employee        | role_name | hours_worked | gross_pay |
+-----------------+-----------+--------------+-----------+
| James Williams  | Line Cook |        16.00 |    288.00 |
| Daniel Brown    | Cashier   |        16.50 |    231.00 |
| Sophia Martinez | Server    |        15.67 |    188.00 |
+-----------------+-----------+--------------+-----------+
```

The file also covers sales by menu item, items to reorder, loyalty balances and order completion times.

## Files

| File | Contents |
|---|---|
| [`Papa_Georgios_Restaurant_final.sql`](Papa_Georgios_Restaurant_final.sql) | Creates the database and loads the sample data |
| [`queries/sample_queries.sql`](queries/sample_queries.sql) | Five example queries |
| [ERD (PDF)](Papa%20Georgios%20Restaurant%20Database%20erd.pdf) | Entity relationship diagram |
| [Fact sheet (PDF)](Papa%20Georgios%20Restaurant%20Database%20factsheet_.pdf) | Every table, key and constraint, with the business rules |

All people, addresses and orders in the sample data are made up.
