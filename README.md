
# Retail Database – ERD & Data Model

## Overview
This project designs a normalized **Retail Sales Database** that supports day‑to‑day retail operations such as product management, order processing, shipping, and reporting.

The model follows standard relational database design principles and is suitable for:
- Retail & e‑commerce platforms
- Sales analytics and reporting
- Inventory and supplier management
- Training, interviews, and system prototyping

## Tables & Purpose

### Categories
Stores product classifications to enable product grouping and reporting.

### Products
Stores sellable items. Each product belongs to **one category** and **one supplier**.

### Suppliers
Holds supplier and vendor information used for procurement and inventory sourcing.

### Customers
Stores customer master data used for sales orders.

### Employees
Stores sales and operations staff. Supports hierarchical reporting using a self‑reference.

### Orders
Represents customer orders. Each order is linked to:
- One customer
- One employee
- One shipper

### Order_Details
Line‑item level table that links orders to products.
Used for:
- Quantity tracking
- Revenue calculation
- Sales analytics

### Shippers
Stores logistics and shipping partner information.

## Relationships (High Level)
- One **Category** → Many **Products**
- One **Supplier** → Many **Products**
- One **Customer** → Many **Orders**
- One **Employee** → Many **Orders**
- One **Order** → Many **Order_Details**
- One **Product** → Many **Order_Details**

## Use Case Examples
- Calculate total sales and revenue per day/month
- Track best‑selling products and categories
- Monitor employee performance
- Analyze supplier dependency
- Support BI dashboards and ETL pipelines

## How to Use the ERD
- The provided `.dbml` file can be uploaded directly to **dbdiagram.io**
- Can be converted to SQL (PostgreSQL / MySQL / SQL Server)
- Serves as a clean foundation for backend services or analytics pipelines

## Author
Designed for educational, interview, and production‑ready retail system use.
