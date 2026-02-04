#Display store-wise total number of orders.
select d.StoreName, count(o.orderid) as Total_Orders
from orders o
join darkstore d on o.StoreID=d.StoreID
group by d.StoreName;

#Find delivery partners who have NOT delivered any order
select dp.DeliveryPartnerID,dp.Name
from DeliveryPartner dp
left join Delivery d 
on dp.DeliveryPartnerID = d.DeliveryPartnerID
where d.DeliveryID is null;

#Display the highest priced product in each category.
SELECT c.Name AS Category, MAX(p.UnitPrice) AS HighestPrice
FROM Product p
JOIN Category c ON p.CategoryID = c.CategoryID
GROUP BY c.Name;

#Display orders that do not have any payment record.
SELECT o.OrderID
FROM Orders o
LEFT JOIN Payment p ON o.OrderID = p.OrderID
WHERE p.PaymentID IS NULL;


# DISPLAY CUSTOMER ID, ORDER ID AND AMOUNT FOR THE HIGHEST ORDER
SELECT Customer_ID, O.OrderID, Amount FROM 
Orders O INNER JOIN Payment P
ON O.OrderID = P.OrderID
WHERE Amount = (SELECT MAX(Amount) FROM Payment);

# DISPLAY THE SHELF ID AND PRODUCT ID FOR A SPECIFIC PRODUCT CATEGORY
SELECT ProductID, ShelfID FROM StoreInventory WHERE
ProductID IN (SELECT ProductID FROM Product WHERE CategoryID = 3);

#Find customers who have placed more than one order.
SELECT Customer_ID,
COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY Customer_ID
HAVING COUNT(OrderID) > 1;

#Display the highest priced product in each category. 
SELECT c.Name AS CategoryName,
p.ProductName,
p.UnitPrice
FROM Product p
JOIN Category c
ON p.CategoryID = c.CategoryID
WHERE p.UnitPrice = (
SELECT MAX(p2.UnitPrice)
FROM Product p2
WHERE p2.CategoryID = p.CategoryID
);

# Find customers who have never placed any orders
select c.*
from customer c
left join orders o
on c.customer_id= o.customer_id
where o.customer_id is null;

# Display customer details along with their order IDs and order status.
SELECT 
c.customer_ID,
c.customer_name,
c.email,
o.orderID,
o.status
FROM customer c
LEFT JOIN orders o
ON c.customer_ID = o.customer_ID;