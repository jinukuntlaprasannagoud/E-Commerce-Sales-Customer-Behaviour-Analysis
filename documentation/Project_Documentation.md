# Project Documentation

## 1. Business context
Online retailers need to understand revenue, order volume, product category performance, customer geography, payment preferences, reviews, and delivery experience. This project creates a repeatable analysis workflow for those questions.

## 2. Problem statement
The business has transaction-level data spread across multiple tables. The goal is to clean, combine, and analyse the data to identify sales patterns and operational signals that can support business decisions.

## 3. Objectives
- Assess data quality and prepare analysis-ready tables.
- Measure sales, order volume, and customer reach.
- Compare product category and state-level performance.
- Explore monthly trends, payment methods, reviews, and delivery time.
- Communicate findings through SQL and an interactive Power BI report.

## 4. Data sources and limitations
The included raw CSVs are synthetic, generated for this project. They contain intentionally introduced duplicates, missing values, and inconsistent text to demonstrate cleaning. They are not actual Olist records. The tables mimic a typical e-commerce relational structure.

## 5. Table dictionary
### orders_raw.csv
- order_id: unique order identifier
- customer_id: customer key
- order_date: order timestamp
- order_status: order lifecycle status
- delivery_date: delivery timestamp (may be blank)

### customers_raw.csv
- customer_id: customer key
- customer_city: customer city
- customer_state: state abbreviation
- customer_segment: New, Returning, or Loyal sample segment

### products_raw.csv
- product_id: product key
- product_category: product category
- product_name: synthetic product label

### order_items_raw.csv
- order_id: order key
- product_id: product key
- price: item price
- freight_value: freight charge

### payments_raw.csv
- order_id: order key
- payment_type: sample payment method
- payment_value: order payment value

### reviews_raw.csv
- order_id: order key
- review_score: score from 1 to 5
- review_comment: short synthetic comment

## 6. Data cleaning approach
Cleaning is performed only in the supplied Google Colab notebook:
- Normalize column names and trim text whitespace.
- Parse date columns and numeric columns.
- Remove duplicate business records.
- Drop rows missing essential identifiers or dates.
- Fill missing city and freight values with documented placeholders/median.
- Validate non-negative amounts and review score range.
- Preserve missing delivery dates where delivery has not been recorded.
- Join tables into an order-item level analytical dataset.
- Derive order month, item total, delivery days, and delivery flags.

## 7. Analysis plan
- Revenue and order KPIs
- Monthly revenue trend
- Product category ranking
- State-level revenue
- Delivery time and late-order rate
- Review score distribution
- Payment method mix

## 8. Interpretation cautions
- Synthetic data is for learning and portfolio demonstration only.
- Item-level sales are the sum of item price plus freight, excluding canceled orders in the provided measure.
- The `is_late_15_days` flag is a demonstration rule, not a contractual delivery SLA.
- Payment values are attached at order level; do not sum payment_value across item rows because it repeats for multi-item orders. Use distinct-order logic or a separate order-level table for payment analysis.
- The generated sample segment is illustrative and not calculated from historical customer activity.

## 9. Reproducibility
Run the Colab notebook from top to bottom using the raw CSVs. The notebook exports cleaned tables in a ZIP file. Import the cleaned order-item file into Power BI and follow the dashboard guide.
