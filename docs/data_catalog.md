# Gold Layer Data Catalog

## gold.dim_customers (one row per customer)
| Column | Description |
|---|---|
| customer_key | Surrogate key generated in the view |
| customer_id | Customer ID from CRM |
| customer_number | Customer code, used to join CRM and ERP |
| first_name, last_name | Customer name |
| country | Country (ERP), `n/a` if blank |
| marital_status | `Single`, `Married` or `n/a` |
| gender | From CRM, falls back to ERP, else `n/a` |
| birthdate | Birth date (ERP) |
| create_date | Date the customer was created in CRM |

## gold.dim_products (one row per current product)
| Column | Description |
|---|---|
| product_key | Surrogate key generated in the view |
| product_id, product_number | Product ID and code from CRM |
| product_name | Product name |
| category_id, category, subcategory | Product classification |
| maintenance | Whether the product needs maintenance |
| cost | Product cost |
| product_line | `Mountain`, `Road`, `Touring`, `Other Sales` or `n/a` |
| start_date | Date this version became active |

## gold.fact_sales (one row per order line)
| Column | Description |
|---|---|
| order_number | Sales order number |
| product_key, customer_key | Keys to the two dimensions |
| order_date, shipping_date, due_date | Order dates |
| sales_amount | Line total |
| quantity | Units sold |
| price | Price per unit |
