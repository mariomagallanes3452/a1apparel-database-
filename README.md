# a1apparel-database-
ITECH 315 team 2 A1 apparel database SQLite

A1 Apparel Retail Management System
Overview
A1 Apparel is a database-driven retail management system designed for a clothing and sneaker retailer that operates both physical and online stores. The project demonstrates the design and implementation of a relational database, a web-based management interface, and business reporting through SQL queries.

The system manages:
- Physical and online store operations
- Product and inventory tracking
- Customer information
- Sales transactions
- Vendor shipments
- Employee performance
- Sneaker raffles and raffle entries
- Revenue and business analytics

Project Featues

Store Management
- Supports both physical and online stores
- Tracks store information, contact details, and store type (physical and online)
- Implements specialization using PhysicalStore and OnlineStore entities

Product & Inventory Management
- Maintains product catalog information
- Supports multiple product sizes
- Tracks inventory levels at each physical location
- Identifies low-stock products
  
Customer Management
- Stores customer contact information
- Supports customer purchases and raffle participation
  
Sales Processing
- Records orders and order items
- Tracks sales made by store associates
- Calculates revenue and order statistics
  
Vendor & Shipment Tracking
- Tracks product vendors
- Records shipments received by stores
- Maintains shipment item details
  
Raffle System
- Supports sneaker raffle releases
- Allows customers to enter raffles
- Prevents duplicate entries through database constraints
  
Reporting & Analytics
- Store revenue analysis
- Product sales analysis
- Inventory monitoring
- Customer participation tracking
- Employee performance reporting


Entity Relationship Diagram (ERD)
The database design consists of multiple related entities that model the operations of a retail clothing business.

Major entities include:
- Store
- PhysicalStore
- OnlineStore
- Product
- ProductCategory
- ProductSize
- Inventory
- Vendor
- Shipment
- ShipmentItem
- Customer
- Orders
- OrderItem
- SalesAssociate
- SalesTransaction
- Raffle
- RaffleEntry
  
Key relationships include:
- A Store may be a PhysicalStore or OnlineStore.
- Products belong to Categories and Vendors.
- Products can have multiple available sizes.
- Physical stores maintain inventory.
- Customers place orders.
- Orders contain one or more order items.
- Sales associates process in-store transactions.
- Customers can enter raffles for product releases.

Database Design

Technologies
- SQLite
- SQL
- HTML/CSS/JavaScript
  
Database Highlights
- Primary Keys and Foreign Keys used throughout the schema
- CHECK constraints for data validation
- UNIQUE constraints to prevent duplicate data
- Views created for reporting: 
- v_store_revenue
- v_associate_performance


Website Features
The web application provides an interactive interface for managing business operations.
Dashboard

Displays:
- Total stores
- Total customers
- Total orders
- Revenue metrics
- Low inventory counts
  
Inventory
- View inventory by store
- Filter low-stock products
- Monitor product quantities
  
Customers
- Add new customers
- Validate customer information
- View customer records
  
New Sale
- Create new sales transactions
- Verify inventory availability
- Enforce business rules for associates and store locations
  
Raffles
- View active raffles
- Enter customers into raffles
- Prevent duplicate raffle entries
  
Reports
- Displays all required project SQL reports
- Shows query results directly through the interface


SQL Queries Implemented
Query 1
Low-stock sneaker inventory report.

Query 2
Store revenue, order count, and average order value.

Query 3
Top-selling products and revenue generated.

Query 4
Customers who both purchased products and entered raffles.

Query 5
Marketing contact list from online orders and raffle participants.

Query 6
Most popular raffles based on entry counts.

Query 7
Comparison of online versus physical store sales performance.

Query 8
Vendor shipment statistics.

Query 9
Sales associate performance metrics.

Query 10
Customers who entered raffles but never completed a purchase.


Installation & Setup

Requirements
- SQLite
- Modern web browser
Database Setup

1. Create the database.
2. Execute the schema file:proj_cre.sql
3. Insert sample data:proj_ins.sql
4. Execute the query file if desired:proj_qeu.sql

Website Setup
1. Download the website files.
2. Open the HTML file in a web browser.
   
OR

1. Host the project using a local development server.


Project Structure
A1-Apparel/
│
├── proj_cre.sql          # Database schema
├── proj_ins.sql          # Sample data
├── proj_qeu.sql          # SQL queries
├── ERD.png               # Entity Relationship Diagram
├── A1Apparel_Website.html
└── README.md


Team Contributions

Phillip Kinara
- Developed the SQL reporting queries
- Designed PPT Slides
- Made ERD
- worked on slides 
  
Jarius Kupualor
- Created the A1 Apparel Website
- Tested and created Website demo
- worked on slides 
  
Mario Magallanes
- Created the SQL
- Implemented schema structure
- Developed all queries
- worked on slides 

Conclusion
A1 Apparel demonstrates the practical application of database design, SQL development, and web integration within a retail business environment. The project combines data management, reporting, and user interaction into a unified retail management platform capable of supporting both physical and online storefront operations.


