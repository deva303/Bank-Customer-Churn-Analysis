# Bank Customer Churn Analysis – Business Insights & Recommendations

## 1. Project Overview

This document presents the key business insights identified during the Exploratory Data Analysis (EDA) of the Bank Customer Churn dataset.

The objective is to understand customer churn patterns, identify high-risk customer segments, and provide actionable recommendations that may help the bank improve customer retention.

**Dataset Summary:**

| Metric | Value |
|---|---:|
| Total Customers | 10,000 |
| Retained Customers | 7,963 |
| Churned Customers | 2,037 |
| Overall Churn Rate | 20.37% |

---

## 2. Overall Customer Churn Analysis

**Finding:**

Out of 10,000 customers, 2,037 customers have left the bank, representing an overall churn rate of 20.37%.

The remaining 7,963 customers are still associated with the bank.

**Business Insight:**

Approximately one out of every five customers has left the bank. Customer retention is therefore an important business area that requires attention.

**Business Recommendation:**

- Develop customer retention strategies.
- Monitor customer churn regularly.
- Identify customers who may be at higher risk of leaving.
- Improve customer engagement and satisfaction.

---

## 3. Age-wise Customer Churn Analysis

| Age Group | Total Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| 18–29 | 1,641 | 124 | 7.56% |
| 30–39 | 4,346 | 473 | 10.88% |
| 40–49 | 2,618 | 806 | 30.79% |
| 50–59 | 869 | 487 | 56.04% |
| 60–69 | 375 | 132 | 35.20% |
| 70+ | 151 | 15 | 9.93% |

**Finding:**

Customers aged 50–59 have the highest churn rate at 56.04%, followed by customers aged 60–69 at 35.20%.

Customers aged 18–29 have the lowest churn rate at 7.56%.

**Business Insight:**

Middle-aged and older customer segments, particularly those aged 50–59, show comparatively higher churn rates.

**Business Recommendation:**

- Investigate the banking needs of customers aged 40–59.
- Collect feedback from customers in high-churn age groups.
- Develop age-segmented customer engagement strategies.
- Provide suitable financial products and personalized services.

---

## 4. Geography-wise Customer Churn Analysis

| Geography | Total Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| France | 5,014 | 810 | 16.15% |
| Germany | 2,509 | 814 | 32.44% |
| Spain | 2,477 | 413 | 16.67% |

**Finding:**

Germany has the highest churn rate at 32.44%.

Although Germany has approximately half the customer base of France, its number of churned customers (814) is slightly higher than France (810).

**Business Insight:**

Germany represents an important customer retention concern because its churn rate is significantly higher than France and Spain.

**Business Recommendation:**

- Investigate customer satisfaction in Germany.
- Collect feedback from churned and existing customers.
- Review regional banking services and customer experiences.
- Develop targeted retention campaigns for German customers.

---

## 5. Gender-wise Customer Churn Analysis

| Gender | Total Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Female | 4,543 | 1,139 | 25.07% |
| Male | 5,457 | 898 | 16.46% |

**Finding:**

Female customers have a churn rate of 25.07%, compared with 16.46% for male customers.

**Business Insight:**

Female customers show a comparatively higher churn rate in this dataset.

**Business Recommendation:**

- Investigate differences in customer experience across gender segments.
- Collect feedback to understand customer expectations.
- Evaluate whether banking products and services meet different customer needs.
- Design customer engagement strategies based on actual feedback rather than assumptions.

---

## 6. Credit Score-wise Customer Churn Analysis

| Credit Score Category | Total Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Poor (<500) | 632 | 150 | 23.73% |
| Fair (500–599) | 2,402 | 510 | 21.23% |
| Good (600–699) | 3,818 | 753 | 19.72% |
| Very Good (700–799) | 2,493 | 496 | 19.90% |
| Excellent (800+) | 655 | 128 | 19.54% |

**Finding:**

Customers with poor credit scores have the highest churn rate at 23.73%.

However, the differences across credit score categories are relatively small.

**Business Insight:**

Credit score does not appear to be a particularly strong differentiator of churn in this dataset.

**Business Recommendation:**

- Monitor customers with lower credit scores.
- Investigate whether financial difficulties are associated with customer exits.
- Avoid relying on credit score alone when identifying potential churn.

---

## 7. Tenure-wise Customer Churn Analysis

| Tenure Group | Total Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| 0–2 Years | 2,496 | 528 | 21.15% |
| 3–5 Years | 3,010 | 625 | 20.76% |
| 6–8 Years | 3,020 | 570 | 18.87% |
| 9–10 Years | 1,474 | 314 | 21.30% |

**Finding:**

Customers with 9–10 years of tenure have the highest churn rate at 21.30%, closely followed by customers with 0–2 years of tenure at 21.15%.

The differences between tenure groups are relatively small.

**Business Insight:**

Both relatively new customers and long-term customers show churn rates slightly above the overall average.

**Business Recommendation:**

- Improve onboarding and engagement for new customers.
- Maintain regular communication with long-term customers.
- Evaluate customer satisfaction at different stages of the banking relationship.

---

## 8. Balance-wise Customer Churn Analysis

| Balance Category | Total Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Zero Balance | 3,617 | 500 | 13.82% |
| Low Balance | 75 | 26 | 34.67% |
| Medium Balance | 1,509 | 300 | 19.88% |
| High Balance | 3,830 | 987 | 25.77% |
| Very High Balance | 969 | 224 | 23.12% |

**Finding:**

Customers with low balances have a churn rate of 34.67%, while high-balance customers have a churn rate of 25.77%.

Zero-balance customers have the lowest churn rate at 13.82%.

**Business Insight:**

Customer balance categories show differences in churn behaviour. However, the low-balance category contains only 75 customers, so its high churn rate should be interpreted cautiously.

**Business Recommendation:**

- Investigate why customers with low balances show higher churn.
- Understand the needs of high-balance customers.
- Explore suitable financial products and engagement strategies.
- Avoid assuming that a higher balance automatically means greater loyalty.

---

## 9. Number of Products-wise Customer Churn Analysis

| Number of Products | Total Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| 1 | 5,084 | 1,409 | 27.71% |
| 2 | 4,590 | 348 | 7.58% |
| 3 | 266 | 220 | 82.71% |
| 4 | 60 | 60 | 100% |

**Finding:**

Customers with one product have a churn rate of 27.71%.

Customers with two products have a much lower churn rate of 7.58%.

Customers with three and four products show very high churn rates of 82.71% and 100%, respectively.

**Business Insight:**

Customers with two products show the lowest churn rate.

However, the three-product and four-product categories have relatively small customer counts. Their high churn rates require further investigation before drawing strong conclusions.

**Business Recommendation:**

- Investigate why customers with three or four products have high churn.
- Understand customer satisfaction with multiple products.
- Explore suitable cross-selling opportunities for customers with one product.
- Avoid assuming that increasing the number of products will always reduce churn.

---

## 10. Estimated Salary-wise Customer Churn Analysis

| Salary Category | Total Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Below 50K | 2,453 | 489 | 19.93% |
| 50K–99,999 | 2,537 | 504 | 19.87% |
| 100K–149,999 | 2,555 | 517 | 20.23% |
| 150K and Above | 2,455 | 527 | 21.47% |

**Finding:**

Customers with estimated salaries of 150K and above have the highest churn rate at 21.47%.

However, churn rates across all salary categories are relatively similar.

**Business Insight:**

Estimated salary does not show a strong difference in customer churn across the examined categories.

**Business Recommendation:**

- Avoid using estimated salary as the only churn indicator.
- Consider salary alongside customer behaviour and engagement.
- Investigate customer expectations across different salary segments.

---

## 11. Credit Card Ownership Analysis

| Credit Card Ownership | Total Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| No | 2,945 | 613 | 20.81% |
| Yes | 7,055 | 1,424 | 20.18% |

**Finding:**

Customers without a credit card have a churn rate of 20.81%, while customers with a credit card have a churn rate of 20.18%.

**Business Insight:**

Credit card ownership shows very little difference in churn rates.

**Business Recommendation:**

- Do not treat credit card ownership as a major standalone churn indicator.
- Investigate other customer engagement and satisfaction factors.

---

## 12. Active Membership Analysis

| Membership Status | Total Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Inactive | 4,849 | 1,302 | 26.85% |
| Active | 5,151 | 735 | 14.27% |

**Finding:**

Inactive customers have a churn rate of 26.85%, compared with 14.27% for active customers.

**Business Insight:**

Inactive customers show a considerably higher churn rate than active customers.

Customer engagement appears to be an important factor associated with customer retention.

**Business Recommendation:**

- Identify inactive customers.
- Introduce re-engagement campaigns.
- Encourage customers to use relevant banking services.
- Monitor customer activity to identify possible disengagement.

---

## 13. Combined Analysis: Number of Products and Active Membership

| Products | Membership Status | Total Customers | Churned | Churn Rate |
|---|---|---:|---:|---:|
| 1 | Inactive | 2,521 | 924 | 36.65% |
| 1 | Active | 2,563 | 485 | 18.92% |
| 2 | Inactive | 2,144 | 212 | 9.89% |
| 2 | Active | 2,446 | 136 | 5.56% |
| 3 | Inactive | 153 | 135 | 88.24% |
| 3 | Active | 113 | 85 | 75.22% |
| 4 | Inactive | 31 | 31 | 100% |
| 4 | Active | 29 | 29 | 100% |

**Finding:**

Among customers with one product, inactive customers have a churn rate of 36.65%, compared with 18.92% for active customers.

Among customers with two products, active customers have the lowest churn rate at 5.56%.

Customers with three or four products show high churn rates regardless of membership status.

**Business Insight:**

The relationship between product count and active membership provides a more detailed view of customer churn behaviour.

The three-product and four-product groups have small sample sizes and should be investigated carefully.

**Business Recommendation:**

- Focus on re-engaging inactive customers with one product.
- Understand why customers with three or four products are leaving.
- Monitor customer activity and product usage together.
- Develop retention strategies based on multiple customer characteristics.

---

## 14. Combined Analysis: Geography and Gender

| Geography | Gender | Total Customers | Churned | Churn Rate |
|---|---|---:|---:|---:|
| France | Male | 2,753 | 350 | 12.71% |
| France | Female | 2,261 | 460 | 20.34% |
| Spain | Male | 1,388 | 182 | 13.11% |
| Spain | Female | 1,089 | 231 | 21.21% |
| Germany | Male | 1,316 | 366 | 27.81% |
| Germany | Female | 1,193 | 448 | 37.55% |

**Finding:**

Female customers have higher churn rates than male customers in all three geographical regions.

Germany has the highest churn rates for both male and female customers.

German female customers show the highest churn rate at 37.55%.

**Business Insight:**

Geography and gender together reveal customer segments with comparatively higher churn rates.

**Business Recommendation:**

- Investigate customer experience among German female customers.
- Examine regional customer satisfaction differences.
- Develop targeted engagement strategies based on customer feedback.
- Avoid assuming that geography or gender alone explains customer exits.

---

## 15. Combined Analysis: Geography and Age

**Finding:**

The 50–59 age group shows high churn rates across all three countries:

| Geography | Age Group | Total Customers | Churned | Churn Rate |
|---|---|---:|---:|---:|
| France | 50–59 | 382 | 197 | 51.57% |
| Germany | 50–59 | 277 | 194 | 70.04% |
| Spain | 50–59 | 210 | 96 | 45.71% |

Germany has the highest churn rate in this age group at 70.04%.

**Business Insight:**

Customers aged 50–59 show comparatively high churn across all three geographical regions, with the strongest observed rate in Germany.

**Business Recommendation:**

- Investigate the banking needs of customers aged 50–59.
- Conduct customer feedback surveys in Germany.
- Review whether existing products and services meet the expectations of this age segment.
- Develop targeted retention campaigns after investigating the reasons for churn.

---

## 16. Combined Analysis: Geography and Balance

**Finding:**

Germany has a particularly high churn rate among high-balance customers.

| Geography | Balance Category | Total Customers | Churned | Churn Rate |
|---|---|---:|---:|---:|
| France | High Balance | 1,476 | 238 | 16.12% |
| Germany | High Balance | 1,652 | 646 | 39.10% |
| Spain | High Balance | 702 | 103 | 14.67% |

**Business Insight:**

German customers in the high-balance category show a churn rate of 39.10%, which is considerably higher than the corresponding groups in France and Spain.

**Business Recommendation:**

- Investigate customer satisfaction among German high-balance customers.
- Understand their expectations regarding banking services.
- Review customer relationship management and retention strategies.
- Prioritize further investigation of this segment.

---

## 17. Key Business Findings – Summary

The following findings are particularly important for the bank:

1. Overall customer churn rate is 20.37%.
2. Germany has the highest geographical churn rate at 32.44%.
3. Customers aged 50–59 have the highest age-group churn rate at 56.04%.
4. Female customers have a higher churn rate than male customers.
5. Inactive customers have a churn rate of 26.85%, compared with 14.27% for active customers.
6. Customers with two products have a relatively low churn rate of 7.58%.
7. Customers with three and four products show very high churn rates, but their sample sizes are small.
8. German female customers have a churn rate of 37.55%.
9. German customers aged 50–59 have a churn rate of 70.04%.
10. German high-balance customers have a churn rate of 39.10%.

---

## 18. Overall Business Recommendations

Based on the observed churn patterns, the following actions may help the bank improve customer retention:

### 1. Improve Customer Engagement
Identify inactive customers and introduce suitable re-engagement campaigns.

### 2. Focus on High-Churn Geographies
Investigate customer satisfaction and service experience in Germany.

### 3. Develop Age-Specific Retention Strategies
Understand the banking needs of customers aged 40–59, particularly those aged 50–59.

### 4. Investigate Product Usage
Examine why customers with three or four products show unusually high churn rates.

### 5. Improve Customer Feedback Collection
Collect feedback from existing and churned customers to identify possible reasons for customer exits.

### 6. Use Customer Segmentation
Combine geography, age, gender, balance, product count, and activity status to identify customer segments requiring further attention.

### 7. Monitor Churn Regularly
Track churn rate and customer activity over time to evaluate retention initiatives.

---

## 19. Important Analytical Limitations

- These findings represent associations, not proven causes of customer churn.
- Small customer segments, particularly those with three or four products, require cautious interpretation.
- The dataset does not directly establish why customers left the bank.
- Further investigation and customer feedback are needed before implementing major business decisions.
- Recommendations are based on the available dataset and should be evaluated using future customer behaviour.

---

## 20. Final Conclusion

The analysis indicates that customer churn is not evenly distributed across customer segments.

Geography, age, gender, active membership, and number of products show useful differences in observed churn rates.

Germany, customers aged 50–59, inactive customers, and certain multi-product customer segments deserve further investigation.

The bank can use these findings to prioritize customer retention efforts, improve customer engagement, investigate service-related concerns, and develop more targeted retention strategies.

The overall objective is to use data-driven insights to better understand customer behaviour and support improved customer retention.