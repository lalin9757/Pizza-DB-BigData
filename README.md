# Pizza-DB-BigData: Advanced SQL for Pizza Sales Analysis

## Overview

This repository provides a comprehensive project for performing **advanced business intelligence and data analysis** on a simulated pizza sales dataset. It is designed to demonstrate the use of a relational database (specifically SQL) to manage transactional data and extract meaningful business insights.

The project includes a fully defined database schema, sample CSV data, and a collection of sophisticated SQL queries to answer key business questions related to sales performance, customer preferences, and revenue trends.

## Key Features

*   **Relational Database Schema:** A normalized schema consisting of four tables (`orders`, `order_details`, `pizzas`, `pizza_types`) designed for efficient transactional processing and analytical querying.
*   **Sample Data:** Clean, structured CSV files containing a year's worth of simulated pizza sales data.
*   **Advanced SQL Queries:** A set of pre-written SQL queries demonstrating complex concepts like:
    *   Window Functions (`LAG` for calculating monthly growth)
    *   Aggregate Functions (`SUM`, `AVG`, `COUNT`)
    *   Date and Time Functions (`YEAR`, `MONTH`, `HOUR`)
    *   Multi-table Joins for complex reporting.
*   **Data Dictionary:** Detailed documentation of all tables and fields in `data_dictionary.csv`.

## Data Model

The database is structured around four primary tables, linked by foreign keys. The schema is visually represented in the `DB Schema.png` file.

| Table Name | Description | Key Fields |
| :--- | :--- | :--- |
| `orders` | Stores the date and time of each customer order. | `order_id` (PK) |
| `pizza_types` | Defines the name, category, and ingredients for each type of pizza (e.g., 'Classic', 'Supreme'). | `pizza_type_id` (PK) |
| `pizzas` | Stores details about each specific pizza size and its price. | `pizza_id` (PK), `pizza_type_id` (FK) |
| `order_details` | Links orders to the specific pizzas and quantities purchased. | `order_details_id` (PK), `order_id` (FK), `pizza_id` (FK) |

## Technology Stack

The project is built using standard SQL, compatible with most relational database management systems (RDBMS) such as **MySQL**, **PostgreSQL**, or **SQL Server**.

*   **Database:** SQL (Schema and Queries)
*   **Data Format:** CSV

## Analytical Queries Included

The `all_queries.sql` file contains a suite of business intelligence queries designed to extract actionable insights. These include:

1.  **Top 5 Best-Selling Pizzas:** Identifying the most popular pizza items by quantity sold.
2.  **Daily Revenue Trend:** Tracking revenue performance over time.
3.  **Peak Order Hours:** Determining the busiest times of the day for staffing and operations planning.
4.  **Most Popular Pizza Category:** Analyzing sales and revenue by pizza category (e.g., Classic, Veggie).
5.  **Average Order Value (AOV):** Calculating the average revenue generated per order.
6.  **Size Preference Analysis:** Understanding customer preference for pizza sizes (S, M, L, XL, XXL).
7.  **Monthly Growth Revenue:** Calculating month-over-month revenue growth percentage using window functions.

## Repository Structure

```
Pizza-DB-BigData/
├── DB Schema.png          # Visual representation of the database schema
├── data_dictionary.csv    # Detailed description of all tables and fields
├── tables.sql             # SQL script to create the four database tables
├── all_queries.sql        # SQL script containing all analytical queries
├── orders.csv             # Sample data for the 'orders' table
├── order_details.csv      # Sample data for the 'order_details' table
├── pizzas.csv             # Sample data for the 'pizzas' table
└── pizza_types.csv        # Sample data for the 'pizza_types' table
└── README.md              # This file
```

## Usage and Setup

To replicate this project and run the analysis:

1.  **Setup Database:** Execute the `tables.sql` script in your chosen SQL environment (e.g., MySQL Workbench, DBeaver) to create the four tables.
2.  **Load Data:** Import the four CSV files (`orders.csv`, `order_details.csv`, `pizzas.csv`, `pizza_types.csv`) into their respective tables.
3.  **Run Analysis:** Execute the queries in `all_queries.sql` to generate the business insights.

## Author

*Original Project Author: lalin9757*

## License

This project is open-source. Please refer to the repository owner for the specific licensing terms.
