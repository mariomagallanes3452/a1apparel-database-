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


