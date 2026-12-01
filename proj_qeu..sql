-- Q1. 
SELECT s.StoreName, p.Name AS Product, ps.Size, i.Quantity
FROM Inventory i
JOIN PhysicalStore pst ON pst.StoreID = i.StoreID
JOIN Store s           ON s.StoreID   = pst.StoreID
JOIN ProductSize ps    ON ps.SizeID   = i.SizeID
JOIN Product p         ON p.ProductID = ps.ProductID
WHERE i.Quantity <= 4 AND p.CategoryID = 1
ORDER BY i.Quantity, s.StoreName, p.Name
LIMIT 12;

-- Q2. 
SELECT * FROM v_store_revenue ORDER BY Revenue DESC;

-- Q3. 
SELECT p.Name AS Product, SUM(oi.Quantity) AS UnitsSold,
       ROUND(SUM(oi.Quantity * oi.Price), 2) AS Revenue
FROM OrderItem oi
JOIN ProductSize ps ON ps.SizeID   = oi.SizeID
JOIN Product p      ON p.ProductID = ps.ProductID
GROUP BY p.ProductID, p.Name
ORDER BY UnitsSold DESC, Revenue DESC
LIMIT 5;

-- Q4. 
SELECT c.CustomerID, c.Name FROM Customer c JOIN Orders o       ON o.CustomerID = c.CustomerID
INTERSECT
SELECT c.CustomerID, c.Name FROM Customer c JOIN RaffleEntry re ON re.CustomerID = c.CustomerID
ORDER BY 1;

-- Q5. 
SELECT c.Name, c.Email, 'Online order' AS Source
FROM Customer c
JOIN Orders o ON o.CustomerID = c.CustomerID
JOIN Store s  ON s.StoreID = o.StoreID AND s.StoreType = 'Online'
UNION
SELECT c.Name, c.Email, 'Raffle entry'
FROM Customer c
JOIN RaffleEntry re ON re.CustomerID = c.CustomerID
ORDER BY Name, Source;

-- Q6. 
SELECT r.RaffleID, p.Name AS Sneaker, r.ReleaseDate, COUNT(re.EntryID) AS Entries
FROM Raffle r
JOIN Product p           ON p.ProductID = r.ProductID
LEFT JOIN RaffleEntry re ON re.RaffleID = r.RaffleID
GROUP BY r.RaffleID, p.Name, r.ReleaseDate
ORDER BY Entries DESC, r.RaffleID;

-- Q7. 
SELECT s.StoreType AS Channel, COUNT(*) AS Orders,
       ROUND(SUM(o.TotalAmount), 2) AS Revenue,
       ROUND(AVG(o.TotalAmount), 2) AS AvgOrderValue
FROM Orders o
JOIN Store s ON s.StoreID = o.StoreID
GROUP BY s.StoreType;

-- Q8. 
SELECT v.Name AS Vendor, COUNT(DISTINCT sh.ShipmentID) AS Shipments,
       SUM(si.QuantityReceived) AS UnitsReceived
FROM Vendor v
JOIN Shipment sh     ON sh.VendorID = v.VendorID
JOIN ShipmentItem si ON si.ShipmentID = sh.ShipmentID
GROUP BY v.VendorID, v.Name
ORDER BY UnitsReceived DESC;

--Q9
SELECT * FROM v_associate_performance
ORDER BY SalesAmount DESC, Associate
LIMIT 8;

-- Q10
SELECT c.CustomerID, c.Name, c.Email
FROM Customer c JOIN RaffleEntry re ON re.CustomerID = c.CustomerID
EXCEPT
SELECT c.CustomerID, c.Name, c.Email
FROM Customer c JOIN Orders o ON o.CustomerID = c.CustomerID
ORDER BY 1;