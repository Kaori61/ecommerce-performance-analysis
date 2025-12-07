# E-Commerce Performance Analysis
### Project Summary
This project analyzes key drivers of customer satisfaction and operational performance in an e-commerce marketplace.
I combined SQL, Python, and data visualization to clean complex datasets, engineer features, and uncover insights that help businesses improve delivery experience, product quality, and customer retention.

### Data Processing Workflow
1. SQL Data Cleaning & Feature Engineering

I loaded eight raw datasets into SQL Server and created clean analytical views.\
#### Key engineered fields include:
- delivery_delay (late/on-time delivery)
- customer_type (new vs returning)
- customer value metrics (total spend, purchase history)
- review score aggregation

This transformed messy transactional data into a reliable, analysis-ready dataset.

2. Python Integration & Dataset Unification

Using SQLAlchemy and pandas, I imported the SQL views into Python, performed additional cleaning, and exported a unified dataset:

`orders_clean.csv` — the master dataset used for EDA.

This file combines order details, delivery performance, customer segmentation, and review scores.

### Exploratory Insights
Delivery delays do NOT significantly affect review scores

Initial analysis showed that customers who received orders late often still rated products highly.
This signals that:

customer dissatisfaction is not primarily operational, and

product-related factors are more important.

This insight helped redirect the analysis toward product category performance, a more meaningful business lever.

### Product Category Analysis

I merged order data with product attributes to evaluate how different product categories impact customer satisfaction.

#### Top-Rated Categories (≈ 4.4 – 4.6 stars)

Customers consistently report excellent experiences in categories such as:
- baby & kids apparel
- books & educational items
- music & media

These categories likely have reliable suppliers and products that meet expectations.

#### Lowest-Rated Categories (≈ 2.5 – 3.4 stars)

Categories such as:
- personal hygiene
- insurance & services
- electronics (e.g., PC gamer)

show significantly lower satisfaction.

These categories often suffer from:

- mismatched expectations
- complex or fragile products
- higher defect or return rates

This insight directly informs product quality improvement, supplier evaluation, and customer communication strategies.

## Business Value

This analysis enables businesses to:

Identify product categories needing urgent quality or supplier intervention

Understand which categories consistently delight customers

Prioritize improvements that will have the highest impact on overall satisfaction

Build more targeted marketing and retention strategies

This demonstrates my ability to:
- work end-to-end across SQL + Python
- clean and unify complex datasets
- discover meaningful insights
- communicate results clearly for business decision-making

## Next Step
I will build an interactive Tableau dashboard to visualise:
- Product category performance
- Customer satisfaction trends
- Delivery reliability
- Customer value segments

The dashboard will make the insights accessible to business stakeholders and will be included in the final version of this project.