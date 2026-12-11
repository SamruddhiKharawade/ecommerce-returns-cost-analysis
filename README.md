# The Hidden Cost of E-Commerce Returns

**Date:** December 11, 2026

## Project Overview

E-commerce returns are more than an operational inconvenience. They directly affect revenue, increase processing costs, and create challenges for businesses.

This project analyses an e-commerce returns dataset to identify patterns in return behaviour, understand the financial impact of returns, and uncover the categories and business factors that deserve attention.

The analysis found that **29% of orders were returned**, resulting in an estimated return impact of **3,659,392** from refunds and return-processing costs.

Clothing and orders with discounts above 30% emerged as key areas requiring further investigation.

> **Key takeaway:** Clothing accounts for 44% of the estimated return impact, while higher discount levels are associated with significantly higher return rates.

## Financial Impact at a Glance

| Financial Metric | Amount |
|---|---:|
| Gross Sales | 11,834,982 |
| Refunds (Assumed Full) | 3,369,392 |
| Return Processing Costs (200 per return) | 290,000 |
| **Total Return Impact** | **3,659,392** |
| **Revenue After Refunds and Return Costs** | **8,175,590** |

**Important:** The dataset does not specify a currency. Refunds are assumed to be full refunds, and return-processing costs are estimated at a flat 200 per return.

The final figure is not profit because product costs and other operating expenses are unknown.

## Dataset and Methodology

### Dataset

The analysis uses the [Synthetic E-Commerce Returns Management Dataset](https://www.kaggle.com/datasets/sowmihari/returns-management) from Kaggle.

| Attribute | Details |
|---|---|
| Total Orders | 5,000 |
| Data Period | January 1, 2022 – September 3, 2025 |
| Unit of Analysis | One row represents one order |
| Data Type | Synthetic E-Commerce Data |

### Tools and Technologies

- **Python:** Data inspection, cleaning, exploratory data analysis, and statistical testing.
- **Pandas & NumPy:** Data manipulation and calculations.
- **MySQL:** Business-oriented queries, filtering, grouping, and ranking.
- **Statistical Analysis:** Chi-square tests to examine associations between categorical variables.

### Data Preparation and Analysis

| Stage | What Was Done | Result |
|---|---|---|
| Data Quality Checks | Checked missing values, duplicates, and category inconsistencies | No issues found |
| Outlier Detection | Applied the IQR method to Order_Value | 108 unusually large orders identified and retained after validation |
| Data Cleaning | Removed 7 columns and added 6 derived columns | Final dataset contained 22 columns |
| SQL Analysis | Used grouping, filtering, and ranking to answer business questions | Business insights identified |
| Statistical Analysis | Conducted chi-square tests | Tested whether observed differences were statistically significant |

## Analysis and Key Findings

The analysis identified associations between product category, discount level, and return behaviour. Shipping method and price bands did not show statistically significant differences in return rates.

### 1. Product Category and Return Impact

Clothing accounted for **1,627,876 (44%) of the total estimated return impact**.

The difference in return behaviour across product categories was statistically significant (**p < 0.001**).

**Business interpretation:** Clothing deserves priority when investigating return-related losses.

<img width="1344" height="420" alt="image" src="https://github.com/user-attachments/assets/bc6b3f74-bc96-4f88-ae62-9a16bfff7b07" />

### 2. Discount Levels and Returns

The relationship between discount levels and returns was statistically significant (**p < 0.001**).

The pattern was also observed when examining clothing separately from other product categories.

**Business interpretation:** Orders with discounts above 30% deserve further investigation. A controlled discount experiment would help determine whether reducing discounts can improve return rates without hurting sales.

<img width="1344" height="472" alt="image" src="https://github.com/user-attachments/assets/db23c2c4-1a01-4ec2-9c23-94fc7d5e9a40" />

### 3. Return Reasons

| Return Reason | Number of Returns | Estimated Impact |
|---|---:|---:|
| Defective | 382 | 1,004,824 |
| Changed Mind | — | 954,990 |
| Size Issue | — | 875,996 |
| Wrong Item | — | 823,582 |

**Key observations:**
- Defective products had the highest estimated return impact.
- Changed Mind was responsible for the highest number of returns among the listed reasons.
- No single return reason overwhelmingly dominated the overall impact.

### 4. Price Band Analysis

| Metric | Result |
|---|---|
| Return Rate Range | 27.1% – 30.6% |
| Chi-Square Test p-value | 0.278 |

**Inference:** No statistically significant association was identified between price bands and return rates.

### 5. Shipping Method Analysis

| Metric | Result |
|---|---|
| Return Rate Range | 28.5% – 29.4% |
| Chi-Square Test p-value | 0.841 |

**Inference:** Shipping method did not show a statistically significant association with return rates.

### 6. City-Level Return Analysis

The highest observed city-level return rates ranged from **41.7% to 43.9%**, with only 41–50 orders in each of those cities.

**Inference:** These sample sizes are too small to justify business decisions based on city-level return rates alone.

### 7. Time Taken to Return Products

| Metric | Result |
|---|---:|
| Average Return Time | 31.7 days |
| Minimum | 5 days |
| Maximum | 60 days |

**Inference:** Returns can occur up to two months after an order in this dataset. Businesses should account for delayed returns when monitoring their return-related operations.

## Business Recommendations

Based on the findings, the following actions could be tested to reduce returns and improve the customer experience.

| Priority | Finding | Recommended Action | Success Metric |
|---|---|---|---|
| 1 | Defective products were the leading return reason by estimated impact. Clothing alone accounted for 179 defective returns. | Strengthen quality inspections before dispatch and review supplier performance. | Defect returns per 100 clothing orders |
| 2 | Discounts above 30% were associated with higher return rates. | Conduct a controlled experiment comparing higher and lower discount levels. | Return rate and sales performance |
| 3 | Size Issues accounted for 151 clothing returns. | Improve size charts, fit descriptions, and measurement guidance. | Size-related returns per 100 clothing orders |
| 4 | Changed Mind accounted for 379 returns. | Improve product photographs, descriptions, and product information. | Changed Mind returns per 100 orders |

These recommendations are potential actions to test, not guaranteed solutions.

## Limitations and Future Improvements

The findings demonstrate an analytical approach rather than actual customer behaviour because the dataset is synthetic.

| Limitation | Proposed Improvement |
|---|---|
| Synthetic dataset | Validate findings using real e-commerce business data. |
| Actual refund amounts are unavailable | Record the actual refund amount for every returned order. |
| Product costs and resale values are unavailable | Include product costs and resale values to calculate actual profitability and losses. |
| Return-processing cost is assumed to be a flat 200 | Record shipping, inspection, handling, and repackaging costs separately. |
| Product and customer identifiers are inconsistent | Maintain unique and consistent identifiers for every product and customer. |
| Entire orders are marked as returned | Record the actual quantity of products returned per order. |
| Size Issue appears as a return reason for books | Restrict return-reason options based on product category. |
| Delivery date is unavailable | Record delivery dates to analyse delivery delays and their relationship with returns. |

Product-level costs and repeat returners were not analysed because of inconsistent identifiers.

Additionally, an association between discounts and returns does not establish that discounts cause returns.

## Conclusion

This project demonstrates how Python, SQL, and statistical analysis can be combined to investigate e-commerce return patterns and translate data into actionable business insights.

The analysis highlights three important areas:

1. **Product quality:** Clothing contributes significantly to the overall estimated return impact, making quality control an important area to investigate.
2. **Discount strategy:** Higher discounts are associated with increased return rates and warrant further testing.
3. **Customer experience:** Better product descriptions, size guidance, and quality checks could help address common return reasons.

The ultimate objective is not simply to identify how many orders are returned, but to understand **where returns are concentrated, what they cost the business, and what actions could help reduce them.**

---

*Dataset: [Synthetic E-Commerce Returns Management Dataset – Kaggle](https://www.kaggle.com/datasets/sowmihari/returns-management)*
