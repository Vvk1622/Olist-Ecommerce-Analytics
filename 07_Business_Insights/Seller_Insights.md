# Seller Analysis

## Business Objective

The objective of this analysis is to evaluate seller performance across the Olist marketplace by examining seller distribution, revenue generation, order volume, and revenue contribution. These insights help identify top-performing sellers, understand marketplace concentration, and support strategic business decisions.

---

# 1. Total Sellers

## SQL Result

**Total Sellers:** **3,095**

## Business Insight

- The Olist marketplace consists of **3,095 active sellers**.
- This indicates a healthy and competitive multi-vendor ecosystem.
- The large seller base reduces dependency on a small number of vendors and improves marketplace stability.

---

# 2. Seller Distribution by State

## SQL Result

| State | Total Sellers |
|--------|--------------:|
| SP | 1849 |
| PR | 349 |
| MG | 244 |
| SC | 190 |
| RJ | 171 |
| RS | 129 |
| GO | 40 |
| DF | 30 |
| ES | 23 |
| BA | 19 |

## Business Insight

- São Paulo (SP) dominates the marketplace with the highest number of sellers.
- Southern and Southeastern Brazil account for the majority of marketplace sellers.
- Northern regions have relatively few sellers, presenting an opportunity for future expansion.

---

# 3. Seller Distribution by City

## Business Insight

- Sellers are primarily concentrated in major commercial cities.
- High seller density in metropolitan regions supports faster logistics and improved customer service.
- Expanding seller acquisition in smaller cities could increase market coverage.

---

# 4. Top 10 Sellers by Revenue

## SQL Result

Highest Revenue Seller

**Seller ID:** `4869f7a5dfa277a7dca6462dcf3b52b2`

**Revenue:** **229,472.63**

## Business Insight

- A small number of sellers generate significantly higher revenue than the marketplace average.
- These sellers likely maintain larger inventories and receive higher customer demand.
- Retaining these high-performing sellers is important for sustained marketplace growth.

---

# 5. Top Sellers by Number of Orders

## Business Insight

The leading sellers process thousands of customer orders, demonstrating:

- Strong operational efficiency.
- Consistent customer demand.
- Reliable inventory management.
- High marketplace contribution.

These sellers represent benchmark performers for the platform.

---

# 6. Average Revenue per Seller

## SQL Result

**Average Revenue per Seller:** **4,391.48**

## Business Insight

- Average seller revenue is relatively modest compared to the highest-performing sellers.
- Revenue distribution is uneven, with a small percentage of sellers generating a large share of marketplace revenue.
- There is significant potential to improve average seller performance through targeted business strategies.

---

# 7. Revenue Contribution by Top Sellers

## SQL Result

Highest Individual Contribution:

**1.69%**

## Business Insight

- No single seller contributes more than 2% of the marketplace revenue.
- Revenue is well distributed across thousands of sellers.
- This diversified revenue structure reduces business risk and improves long-term marketplace stability.

---

# 8. Seller Ranking Using Window Function

## Business Insight

Using the **RANK()** window function, sellers were ranked according to total revenue generated.

This ranking can be used to:

- Identify Platinum Sellers.
- Reward top-performing sellers.
- Design incentive programs.
- Track seller performance over time.

---

# 9. Running Revenue by Seller

## Business Insight

The cumulative revenue analysis shows how total marketplace revenue increases as sellers are ranked from highest to lowest revenue.

This analysis helps identify:

- Revenue concentration.
- High-value sellers.
- Marketplace dependency.
- Long-tail seller contribution.

---

# 10. Sellers with Highest Number of Orders

## SQL Result

Highest Order Seller

**Seller ID:** `6560211a19b47992c3666cc44a7e94c0`

**Orders Processed:** **2,033**

## Business Insight

- High order volume reflects excellent operational capacity.
- These sellers consistently attract customers and efficiently fulfill orders.
- Their business practices can serve as benchmarks for newer sellers.

---

# 11. Running Revenue Analysis

## Business Insight

The running revenue calculation demonstrates that revenue accumulates steadily across a large number of sellers.

This indicates:

- Low dependency on individual sellers.
- A diversified revenue model.
- Strong marketplace resilience.

---

# 12. Highest Average Order Value Sellers

## SQL Result

Highest Average Order Value Seller

**Seller ID:** `80ceebb4ee9b31afb6c6a916a574a1e2`

**Average Order Value:** **6,729.00**

## Business Insight

- These sellers specialize in premium-priced products.
- Although they process fewer orders, each transaction generates significant revenue.
- Premium sellers contribute to higher marketplace profitability.

---

# Overall Seller Insights

## Key Findings

- Total active sellers: **3,095**
- São Paulo is the largest seller hub.
- Revenue is well distributed across the seller network.
- No seller individually contributes more than **2%** of total revenue.
- High-volume sellers demonstrate strong operational efficiency.
- Premium sellers achieve exceptionally high average order values.
- Window function analysis provides valuable insights into seller ranking and cumulative revenue performance.

---

# Business Recommendations

- Expand seller acquisition in underrepresented states.
- Reward top-performing sellers through loyalty and incentive programs.
- Provide training and support to low-performing sellers.
- Encourage premium product listings to increase average order value.
- Continuously monitor seller performance using revenue and order-based KPIs.
- Use seller rankings to identify strategic partnership opportunities and improve marketplace growth.