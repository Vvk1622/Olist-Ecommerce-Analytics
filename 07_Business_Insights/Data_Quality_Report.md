# Data Quality Report

## Validation Summary

The dataset was validated after import into PostgreSQL.

### Checks Performed

- Row count validation
- Duplicate record validation
- Null value validation
- Primary key validation

### Findings

- Customer IDs are unique.
- Product IDs are unique.
- Seller IDs are unique.
- Order IDs are unique.
- Review IDs contain duplicates.
- Product category contains some missing values.

### Resolution

A composite primary key `(review_id, order_id)` was used for the `order_reviews` table.

The identified data quality issues will be considered during SQL analysis and dashboard development.

| Validation                 | Result                      |
| -------------------------- | --------------------------- |
| Customers                  | ✅ No duplicates             |
| Orders                     | ✅ No duplicates             |
| Products                   | ✅ No duplicates             |
| Sellers                    | ✅ No duplicates             |
| Review IDs                 | ⚠️ 789 duplicate review IDs |
| Missing Product Categories | ⚠️ 610 NULL values          |
