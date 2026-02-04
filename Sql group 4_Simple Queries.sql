#Find the total number of orders placed.
select count(*) as Total_orders
from orders;

#.Display all suppliers and their contact names.
select name, contactName
from supplier;

#Display all customers belonging to the city Mumbai.
select Customer_Name 
from customer
where Address='mumbai';

#Display all customers from the Customer table.
SELECT * FROM Customer;

#Display all delivery partners who use a Bike.
SELECT Name
FROM DeliveryPartner
WHERE VehicleType = 'Bike';

#Display all products that belong to the Snacks category.
SELECT p.ProductName
FROM Product p
JOIN Category c ON p.CategoryID = c.CategoryID
WHERE c.Name = 'Snacks';

#Display all products whose unit price is greater than 100.
SELECT ProductID, ProductName FROM product WHERE
UnitPrice > 100;

#2.	Display the names and vehicle types of all active delivery partners.
SELECT Name, VehicleType FROM DeliveryPartner WHERE
STATUS = 'ACTIVE';

#3.	Find the total number of customers.
SELECT count(Customer_ID) as 'Total number of customers' FROM Customer;
#Display all orders whose status is Delivered.   
SELECT *
FROM Orders
WHERE Status = 'Delivered';

#Display the distinct payment modes used by customers.          
SELECT DISTINCT Mode
FROM Payment;

#Display all products along with their brand names.
SELECT ProductName,
Brand
FROM Product;
# Display all order that used UPI as Payment Menthod.
select * from payment where mode= "UPI";

# Display all dark stores having a capacity greater than 4500;
select * from darkstore where capacity >= 4500;

# Display all suppliers and their contact numbers;
select * from supplier;
