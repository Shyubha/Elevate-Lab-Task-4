-- =====================================================
-- Task 4: SQL Intermediate – JOINS & Business Questions
-- Dataset: Chinook Database
-- =====================================================

-- Tables mapping:
-- customers  -> Customer
-- orders     -> Invoice
-- order_items-> InvoiceLine
-- products   -> Track
-- categories -> Genre

-- 1. INNER JOIN: Orders with customer details
SELECT 
    i.InvoiceId,
    i.InvoiceDate,
    c.FirstName,
    c.LastName,
    i.BillingCountry,
    i.Total
FROM Invoice i
INNER JOIN Customer c
    ON i.CustomerId = c.CustomerId;

-- 2. LEFT JOIN: Customers who never placed any orders
SELECT 
    c.CustomerId,
    c.FirstName,
    c.LastName,
    c.Country
FROM Customer c
LEFT JOIN Invoice i
    ON c.CustomerId = i.CustomerId
WHERE i.InvoiceId IS NULL;

-- 3. Revenue per product (JOIN orders + products)
SELECT 
    t.Name AS ProductName,
    SUM(il.UnitPrice * il.Quantity) AS TotalRevenue
FROM InvoiceLine il
INNER JOIN Track t
    ON il.TrackId = t.TrackId
GROUP BY t.Name
ORDER BY TotalRevenue DESC;

-- 4. Category-wise revenue distribution
SELECT 
    g.Name AS Category,
    SUM(il.UnitPrice * il.Quantity) AS CategoryRevenue
FROM InvoiceLine il
INNER JOIN Track t
    ON il.TrackId = t.TrackId
INNER JOIN Genre g
    ON t.GenreId = g.GenreId
GROUP BY g.Name
ORDER BY CategoryRevenue DESC;

-- 5. Business Question:
-- Sales in USA between 2012-01-01 and 2012-12-31
SELECT 
    i.InvoiceId,
    i.InvoiceDate,
    c.FirstName,
    c.LastName,
    i.Total
FROM Invoice i
INNER JOIN Customer c
    ON i.CustomerId = c.CustomerId
WHERE i.BillingCountry = 'USA'
  AND i.InvoiceDate BETWEEN '2012-01-01' AND '2012-12-31';
