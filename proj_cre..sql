PRAGMA foreign_keys = ON;

CREATE TABLE Store (
    StoreID      INTEGER PRIMARY KEY,
    StoreName    VARCHAR(50)  NOT NULL,
    StoreAddress VARCHAR(100) NOT NULL,
    City         VARCHAR(50)  NOT NULL,
    State        CHAR(2)      NOT NULL,
    Phone        VARCHAR(15)  NOT NULL,
    Email        VARCHAR(100),
    StoreType    VARCHAR(10)  NOT NULL CHECK (StoreType IN ('Physical','Online'))
);

CREATE TABLE PhysicalStore (
    StoreID      INTEGER PRIMARY KEY,
    StoreHours   VARCHAR(50) NOT NULL,
    HRDepartment VARCHAR(50),
    FOREIGN KEY (StoreID) REFERENCES Store(StoreID)
);

CREATE TABLE OnlineStore (
    StoreID      INTEGER PRIMARY KEY,
    Website      VARCHAR(100) NOT NULL,
    OnlineHelp   VARCHAR(100),
    FOREIGN KEY (StoreID) REFERENCES Store(StoreID)
);

CREATE TABLE ProductCategory (
    CategoryID INTEGER PRIMARY KEY,
    Name       VARCHAR(50) NOT NULL
);

CREATE TABLE Vendor (
    VendorID INTEGER PRIMARY KEY,
    Name     VARCHAR(50) NOT NULL,
    Phone    VARCHAR(15) NOT NULL,
    Email    VARCHAR(100)
);

CREATE TABLE Product (
    ProductID  INTEGER PRIMARY KEY,
    SKU        VARCHAR(20)  NOT NULL UNIQUE,
    Name       VARCHAR(50)  NOT NULL,
    Brand      VARCHAR(50),
    CategoryID INTEGER      NOT NULL,
    VendorID   INTEGER      NOT NULL,
    Price      NUMERIC(8,2) NOT NULL CHECK (Price > 0),
    FOREIGN KEY (CategoryID) REFERENCES ProductCategory(CategoryID),
    FOREIGN KEY (VendorID)   REFERENCES Vendor(VendorID)
);

CREATE TABLE ProductSize (
    SizeID    INTEGER PRIMARY KEY,
    ProductID INTEGER     NOT NULL,
    Size      VARCHAR(10) NOT NULL,
    UNIQUE (ProductID, Size),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

CREATE TABLE Inventory (
    InventoryID INTEGER PRIMARY KEY,
    StoreID     INTEGER NOT NULL,
    SizeID      INTEGER NOT NULL,
    Quantity    INTEGER NOT NULL CHECK (Quantity >= 0),
    UNIQUE (StoreID, SizeID),
    FOREIGN KEY (StoreID) REFERENCES PhysicalStore(StoreID),
    FOREIGN KEY (SizeID)  REFERENCES ProductSize(SizeID)
);

CREATE TABLE Shipment (
    ShipmentID   INTEGER PRIMARY KEY,
    VendorID     INTEGER NOT NULL,
    StoreID      INTEGER NOT NULL,
    DateReceived DATE    NOT NULL,
    FOREIGN KEY (VendorID) REFERENCES Vendor(VendorID),
    FOREIGN KEY (StoreID)  REFERENCES PhysicalStore(StoreID)
);

CREATE TABLE ShipmentItem (
    ShipmentID       INTEGER NOT NULL,
    SizeID           INTEGER NOT NULL,
    QuantityReceived INTEGER NOT NULL CHECK (QuantityReceived > 0),
    PRIMARY KEY (ShipmentID, SizeID),
    FOREIGN KEY (ShipmentID) REFERENCES Shipment(ShipmentID),
    FOREIGN KEY (SizeID)     REFERENCES ProductSize(SizeID)
);

CREATE TABLE Customer (
    CustomerID INTEGER PRIMARY KEY,
    Name       VARCHAR(50)  NOT NULL,
    Address    VARCHAR(100),
    City       VARCHAR(50),
    State      CHAR(2),
    Email      VARCHAR(100) NOT NULL,
    Phone      VARCHAR(15)
);

CREATE TABLE SalesAssociate (
    AssociateID INTEGER PRIMARY KEY,
    Name        VARCHAR(50) NOT NULL,
    StoreID     INTEGER     NOT NULL,
    Position    VARCHAR(50) NOT NULL,
    FOREIGN KEY (StoreID) REFERENCES PhysicalStore(StoreID)
);

CREATE TABLE Orders (
    OrderID     INTEGER PRIMARY KEY,
    CustomerID  INTEGER       NOT NULL,
    StoreID     INTEGER       NOT NULL,
    OrderDate   DATE          NOT NULL,
    TotalAmount NUMERIC(10,2) NOT NULL CHECK (TotalAmount >= 0),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (StoreID)    REFERENCES Store(StoreID)
);

CREATE TABLE OrderItem (
    OrderID  INTEGER      NOT NULL,
    SizeID   INTEGER      NOT NULL,
    Quantity INTEGER      NOT NULL CHECK (Quantity > 0),
    Price    NUMERIC(8,2) NOT NULL CHECK (Price > 0),
    PRIMARY KEY (OrderID, SizeID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (SizeID)  REFERENCES ProductSize(SizeID)
);

CREATE TABLE SalesTransaction (
    TransactionID       INTEGER PRIMARY KEY,
    AssociateID         INTEGER   NOT NULL,
    OrderID             INTEGER   NOT NULL,
    TransactionDateTime TIMESTAMP NOT NULL,
    FOREIGN KEY (AssociateID) REFERENCES SalesAssociate(AssociateID),
    FOREIGN KEY (OrderID)     REFERENCES Orders(OrderID)
);

CREATE TABLE Raffle (
    RaffleID    INTEGER PRIMARY KEY,
    ProductID   INTEGER NOT NULL,
    ReleaseDate DATE    NOT NULL,
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

CREATE TABLE RaffleEntry (
    EntryID    INTEGER PRIMARY KEY,
    RaffleID   INTEGER   NOT NULL,
    CustomerID INTEGER   NOT NULL,
    EntryTime  TIMESTAMP NOT NULL,
    UNIQUE (RaffleID, CustomerID),
    FOREIGN KEY (RaffleID)   REFERENCES Raffle(RaffleID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

CREATE VIEW v_store_revenue AS
SELECT s.StoreID, s.StoreName, s.StoreType,
       COUNT(o.OrderID)                          AS OrderCount,
       ROUND(COALESCE(SUM(o.TotalAmount), 0), 2) AS Revenue,
       ROUND(COALESCE(AVG(o.TotalAmount), 0), 2) AS AvgOrderValue
FROM Store s
LEFT JOIN Orders o ON o.StoreID = s.StoreID
GROUP BY s.StoreID, s.StoreName, s.StoreType;

CREATE VIEW v_associate_performance AS
SELECT a.AssociateID, a.Name AS Associate, a.Position, st.StoreName,
       COUNT(t.TransactionID)                    AS Transactions,
       ROUND(COALESCE(SUM(o.TotalAmount), 0), 2) AS SalesAmount
FROM SalesAssociate a
JOIN Store st                ON st.StoreID = a.StoreID
LEFT JOIN SalesTransaction t ON t.AssociateID = a.AssociateID
LEFT JOIN Orders o           ON o.OrderID = t.OrderID
GROUP BY a.AssociateID, a.Name, a.Position, st.StoreName;