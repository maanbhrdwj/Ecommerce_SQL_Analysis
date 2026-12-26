&#x20;**Indian E-Commerce Sales Analysis Using MySQL**



&#x20;1. Project Overview



This project focuses on analyzing an Indian e-commerce sales dataset using MySQL.



The main objective is to understand how a business is performing by studying its sales, profit, products, customers and geographical performance.



I used SQL queries to explore the dataset, calculate important business metrics, identify sales trends and find areas where the business can improve.



This project helped me understand how SQL can be used to solve real business problems and support better decision-making.



&#x20;2. Project Objectives



The main objectives of this project are:



\- Understand the sales data and its structure.

\- Check the dataset for missing and duplicate records.

\- Calculate total revenue, profit and quantity sold.

\- Identify the best-performing product categories.

\- Analyze monthly and quarterly sales performance.

\- Find the highest-spending customers.

\- Compare sales performance across different states and cities.

\- Identify loss-making products and locations.

\- Prepare useful business insights and recommendations.



&#x20;3. Dataset Information



The dataset contains e-commerce sales information.



| Description | Details |

|---|---|

| Total records | 1,500 |

| Total columns | 10 |

| Unique customer names | 332 |

| Unique orders | 500 |

| Product categories | 3 |

| Product subcategories | 17 |

| States/regions | 19 |

| Cities | 24 |

| Data period | April 2018 – March 2019 |



&#x20;Dataset Columns



\- Order ID: Unique reference for an order.

\- Order Date: Date when the order was placed.

\- Customer Name: Name of the customer.

\- State: State where the order was placed.

\- City: City where the order was placed.

\- Amount: Sales amount of the record.

\- Profit: Profit or loss from the record.

\- Quantity: Number of units sold.

\- Category: Main product category.

\- Sub-Category: Specific type of product.



&#x20;4. Tools and Technologies Used



\- MySQL: Used to store, query and analyze the sales data.

\- MySQL Workbench: Used to write and execute SQL queries.

\- SQL: Used for data exploration, calculations and business analysis.

\- GitHub: Used to organize and showcase the project.



&#x20;5. Data Exploration and Data Quality Checks



Before starting the analysis, I explored the dataset and checked its quality.



The following checks were performed:



\- Checked the table structure and column names.

\- Checked for missing values.

\- Checked for completely duplicated records.

\- Identified the available date range.

\- Counted unique customers, orders, categories and locations.



Result:  The dataset contained 1,500 records, with no missing values and no completely duplicated records.



&#x20;6. SQL Analysis Performed



&#x20;A. Basic Sales Analysis

\- Calculated total revenue.

\- Calculated total profit.

\- Found total quantity sold.

\- Calculated average order value.

\- Identified the highest and lowest sales amounts.



&#x20;B. Time-Based Analysis

\- Analyzed daily sales.

\- Calculated monthly revenue and profit.

\- Compared monthly profit margins.

\- Analyzed quarterly performance.

\- Identified the highest and lowest performing months.



&#x20;C. Product and Category Analysis

\- Compared revenue and profit across categories.

\- Identified the highest-revenue subcategories.

\- Found loss-making subcategories.

\- Compared quantity sold and profit per unit.



&#x20;D. Customer Analysis

\- Identified the highest-spending customers.

\- Analyzed customer order frequency.

\- Classified customers based on their order frequency.

\- Calculated the repeat customer rate.

\- Measured customer contribution to total revenue.



&#x20;E. Geographical Analysis

\- Compared sales across states.

\- Identified the highest-revenue states and cities.

\- Compared state and city profit margins.

\- Identified locations with negative profits.



&#x20;F. Advanced SQL Analysis

\- Ranked product categories by revenue.

\- Ranked customers by spending.

\- Calculated running monthly revenue.

\- Compared revenue with the previous month.

\- Calculated monthly revenue growth.

\- Analyzed customer contribution to total revenue.



&#x20;7. Key Business Findings



The analysis produced the following results:



| Metric | Result |

|---|---:|

| Total Revenue | ₹4,31,502 |

| Total Profit | ₹23,955 |

| Total Orders | 500 |

| Total Quantity Sold | 5,615 |

| Total Customers | 332 |



&#x20;**Important Findings**



1\. Electronics:  Generated the highest category revenue of ₹1,65,267.

2\. Clothing:  Generated the highest category profit of ₹11,163.

3\. Printers:  Generated the highest subcategory revenue of ₹58,252.

4\. Madhya Pradesh: Recorded the highest state revenue of ₹1,05,140.

5\. Indore:  Recorded the highest city revenue of ₹79,069.

6\. Yaanvi: Was the highest-revenue customer, contributing ₹9,177.

7\. January 2019:  Recorded the highest monthly revenue of ₹61,439.

8\. Furniture:  Had the lowest category profit margin of 1.81%.

9\. Customer Retention: Only 31.02% of customers placed repeat orders.



&#x20;8. Business Recommendations



Based on the analysis, I recommend:



\- Improve product profitability:\*\* Review the pricing and costs of low-profit categories such as Furniture.

\- Investigate loss-making products:\*\* Understand why Tables and Electronic Games generated negative profits.

\- Improve customer retention:\*\* Encourage one-time customers to purchase again through loyalty benefits and offers.

\- Focus on strong markets:\*\* Study successful states and cities to understand what drives their sales.

\- Investigate regional losses:\*\* Review locations with negative profit margins, especially Tamil Nadu.

\- Study sales trends:\*\* Understand why revenue and profit improved during the later quarters.



&#x20;9. Project Structure



```text

Ecommerce\_SQL\_Analysis/

│

├── Data/

│

├── SQL\_Scripts/

│   └── Ecommerce\_Sales\_Analysis.sql

│

├── Analysis\_Reports/

│   └── Business\_Insights\_and\_Recommendations.md

│

└── README.md

```



&#x20;10. What I Learned



While completing this project, I learned:



\- How to create a database and table in MySQL.

\- How to import a CSV dataset into MySQL.

\- How to check data quality.

\- How to use SELECT, WHERE, GROUP BY and ORDER BY.

\- How to calculate revenue, profit, averages and percentages.

\- How to analyze data using date functions.

\- How to use SQL window functions for ranking and comparisons.

\- How to convert query results into meaningful business insights.

\- How to make recommendations based on data.



&#x20;11. Conclusion



This project gave me practical experience in analyzing sales data using MySQL.



I was able to understand business performance, identify top-performing products and locations, analyze customer behavior and find areas where profitability could improve.



It also helped me improve my SQL skills and develop a better understanding of how a Data Analyst uses data to answer business questions.



\---



Project Type:  Data Analytics | SQL Portfolio Project  

Database:  MySQL  



