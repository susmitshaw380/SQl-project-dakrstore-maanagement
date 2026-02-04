CREATE TABLE Customer (
    Customer_ID VARCHAR(20) PRIMARY KEY,
    Customer_name VARCHAR(100) NOT NULL,
    Phone_No VARCHAR(15) ,
    Email VARCHAR(100) ,
    Address VARCHAR(255)
);
ALTER TABLE Customer
ADD CONSTRAINT chk_customer_id
CHECK (Customer_ID LIKE 'C%'),
ADD CONSTRAINT chk_customer_email
CHECK (Email LIKE '%@%');
CREATE TABLE DeliveryPartner (
    DeliveryPartnerID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) UNIQUE,
    VehicleType VARCHAR(50),
    Status VARCHAR(50)
);

CREATE TABLE DarkStore (
    StoreID INT PRIMARY KEY,
    StoreName VARCHAR(100) NOT NULL,
    Location VARCHAR(150) NOT NULL,
    Pincode VARCHAR(10) NOT NULL,
    Capacity INT NOT NULL
);
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    Customer_ID Varchar(20),
    StoreID INT,
    DeliveryPartnerID INT,
    OrderTimestamp DATE NOT NULL,
    PaymentMethod VARCHAR(50) NOT NULL,
    Status VARCHAR(50) NOT NULL,

    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID),
    FOREIGN KEY (StoreID) REFERENCES DarkStore(StoreID),
    FOREIGN KEY (DeliveryPartnerID) REFERENCES DeliveryPartner(DeliveryPartnerID)
);
ALTER TABLE Orders
ADD CONSTRAINT chk_order_status
CHECK (Status IN ('Placed','Delivered','Cancelled')),
ADD CONSTRAINT chk_payment_method
CHECK (PaymentMethod IN ('UPI','Card','COD'));
CREATE TABLE Delivery (
    DeliveryID INT PRIMARY KEY,
    OrderID INT,
    DeliveryPartnerID INT,
    DeliveryStatus VARCHAR(50) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (DeliveryPartnerID) REFERENCES DeliveryPartner(DeliveryPartnerID)
);
CREATE TABLE OrderItem (
    OrderItemID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    UnitPrice FLOAT NOT NULL,

    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);
CREATE TABLE Category (
    CategoryID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(150) NOT NULL,
    Brand VARCHAR(100),
    CategoryID INT,
    UnitPrice FLOAT NOT NULL,
    UnitWeight FLOAT,
    Description VARCHAR(255),
    Image VARCHAR(255),
    CONSTRAINT chk_product_price
    CHECK (UnitPrice > 0),
	FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);


CREATE TABLE Shelf (
    ShelfID INT PRIMARY KEY,
    StoreID INT,
    Zone VARCHAR(50) NOT NULL,
    rowss INT NOT NULL,
    Columnss INT NOT NULL,

    FOREIGN KEY (StoreID) REFERENCES DarkStore(StoreID)
);

CREATE TABLE Supplier (
    SupplierID INT PRIMARY KEY,
    Name VARCHAR(150) NOT NULL,
    ContactName VARCHAR(100),
    Phone VARCHAR(20) UNIQUE,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE PurchaseOrder (
    POID INT PRIMARY KEY,
    SupplierID INT,
    StoreID INT,
    Status VARCHAR(50) NOT NULL,
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID),
    FOREIGN KEY (StoreID) REFERENCES DarkStore(StoreID)
);

CREATE TABLE StoreInventory (
    StoreID INT,
    ProductID INT,
    ShelfID INT,

    PRIMARY KEY (StoreID, ProductID),

    FOREIGN KEY (StoreID) REFERENCES DarkStore(StoreID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID),
    FOREIGN KEY (ShelfID) REFERENCES Shelf(ShelfID)
);
CREATE TABLE Payment (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    Amount FLOAT NOT NULL,
    Mode VARCHAR(50) NOT NULL,
    PaymentStatus VARCHAR(50) NOT NULL,

    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);
ALTER TABLE Payment
ADD CONSTRAINT chk_payment_amount
CHECK (Amount > 0),
ADD CONSTRAINT chk_payment_status
CHECK (PaymentStatus IN ('Success','Failed','Pending'));



INSERT INTO Category VALUES
(1, 'Groceries'),
(2, 'Fruits & Vegetables'),
(3, 'Beverages'),
(4, 'Snacks');

INSERT INTO Product VALUES
(101, 'Rice', 'IndiaGate', 1, 60, 1, 'Basmati Rice', 'rice.jpg'),
(102, 'Apple', 'FreshFarm', 2, 120, 1, 'Red Apple', 'apple.jpg'),
(103, 'Milk', 'Amul', 3, 50, 1, 'Toned Milk', 'milk.jpg'),
(104, 'Chips', 'Lays', 4, 20, 0.1, 'Potato Chips', 'chips.jpg'),
(105, 'Banana', 'FreshFarm', 2, 40, 1, 'Fresh Banana', 'banana.jpg'),
(106, 'Orange Juice', 'Real', 3, 110, 1, 'Fruit Juice', 'juice.jpg'),
(107, 'Biscuits', 'Britannia', 4, 30, 0.2, 'Digestive Biscuits', 'biscuits.jpg'),
(108, 'Cold Drink', 'CocaCola', 3, 45, 1, 'Soft Drink', 'coke.jpg'),
(109, 'Brown Bread', 'Britannia', 1, 45, 0.4, 'Brown Bread', 'bread.jpg'),
(110, 'Butter', 'Amul', 1, 55, 0.2, 'Salted Butter', 'butter.jpg'),
(111, 'Tomato', 'FreshFarm', 2, 30, 1, 'Fresh Tomato', 'tomato.jpg'),
(112, 'Onion', 'FreshFarm', 2, 28, 1, 'Red Onion', 'onion.jpg'),
(113, 'Green Tea', 'Tetley', 3, 160, 0.25, 'Green Tea Bags', 'tea.jpg'),
(114, 'Energy Drink', 'RedBull', 3, 125, 0.25, 'Energy Drink', 'redbull.jpg'),
(115, 'Chocolate', 'Cadbury', 4, 80, 0.15, 'Milk Chocolate', 'chocolate.jpg'),
(116, 'Cookies', 'Sunfeast', 4, 35, 0.2, 'Crunchy Cookies', 'cookies.jpg'),
(117, 'Ice Cream', 'Kwality Walls', 1, 220, 1, 'Vanilla Ice Cream', 'icecream.jpg'),
(118, 'Mineral Water', 'Bisleri', 3, 25, 1, 'Drinking Water', 'water.jpg');

INSERT INTO Customer VALUES
('C001','Rahul Sharma','9876543210','rahul@gmail.com','Mumbai'),
('C002','Anita Verma','9876543222','anita@gmail.com','Kolkata'),
('C003','Rohit Das','9876543233','rohit@gmail.com','Kolkata'),
('C004','Aman Gupta','9876500001','aman@gmail.com','Mumbai'),
('C005','Sneha Roy','9876500002','sneha@gmail.com','Kolkata'),
('C006','Kunal Mehta','9876500003','kunal@gmail.com','Mumbai'),
('C007','Pooja Singh','9876500004','pooja@gmail.com','Kolkata'),
('C008','Arjun Malhotra','9876500005','arjun@gmail.com','Bangalore'),
('C009','Nikhil Bose','9000000001','nikhil@gmail.com','Kolkata'),
('C010','Sonal Jain','9000000002','sonal@gmail.com','Mumbai'),
('C011','Deepak Mishra','9000000003','deepak@gmail.com','Delhi'),
('C012','Riya Kapoor','9000000004','riya@gmail.com','Delhi'),
('C013','Vikram Rao','9000000005','vikram@gmail.com','Bangalore'),
('C014','Neel Sen','9000000006','neel@gmail.com','Kolkata'),
('C015','Isha Malhotra','9000000007','isha@gmail.com','Mumbai'),
('C016','Tarun Khanna','9000000008','tarun@gmail.com','Delhi'),
('C017','Ankur Patel','9000000009','ankur@gmail.com','Ahmedabad'),
('C018','Megha Iyer','9000000010','megha@gmail.com','Bangalore'),
('C019','Siddharth Roy','9000000011','sid@gmail.com','Kolkata'),
('C020','Kavya Nair','9000000012','kavya@gmail.com','Mumbai'),
('C021','Ritesh Pandey','9000000013','ritesh@gmail.com','Mumbai'),
('C022','Alok Verma','9000000014','alok@gmail.com','Patna'),
('C023','Simran Kaur','9000000015','simran@gmail.com','Chandigarh'),
('C024','Mohit Aggarwal','9000000016','mohit@gmail.com','Delhi'),
('C025','Pallavi Joshi','9000000017','pallavi@gmail.com','Pune');

INSERT INTO DarkStore VALUES
(10,'Blinkit Andheri','Andheri East','400069',5000),
(20,'Blinkit Salt Lake','Salt Lake','700091',4000),
(30,'Blinkit Bandra','Bandra West','400050',4500),
(40,'Blinkit Indiranagar','Indiranagar','560038',4800);

INSERT INTO Shelf VALUES
(1,10,'A',1,1),
(2,10,'A',1,2),
(3,20,'B',2,1),
(4,20,'C',1,1),
(5,30,'A',2,1),
(6,30,'B',1,2),
(7,40,'A',1,1);

INSERT INTO Supplier VALUES
(201,'Fresh Foods Ltd','Amit Jain','9988776655','fresh@suppliers.com'),
(202,'Daily Needs Co','Neha Shah','9988776644','daily@suppliers.com'),
(203,'Agro Supplies Pvt Ltd','Ramesh Patel','9988776633','agro@suppliers.com'),
(204,'Snack World','Karan Khanna','9988776622','snack@suppliers.com');

INSERT INTO DeliveryPartner VALUES
(301,'Suresh Kumar','9991112222','Bike','Active'),
(302,'Manoj Singh','9991113333','Scooter','Active'),
(303,'Ravi Yadav','9991114444','Bike','Active'),
(304,'Imran Khan','9991115555','Scooter','Inactive');

INSERT INTO PurchaseOrder VALUES
(401,201,10,'Received'),
(402,202,20,'Shipped'),
(403,203,30,'Received'),
(404,204,40,'Received');

INSERT INTO Orders VALUES
(501,'C001',10,301,'2025-02-01','UPI','Delivered'),
(502,'C002',20,302,'2025-02-02','Card','Delivered'),
(503,'C003',10,301,'2025-02-03','COD','Placed'),
(504,'C004',30,303,'2025-02-04','UPI','Delivered'),
(505,'C005',20,302,'2025-02-05','Card','Cancelled'),
(506,'C006',10,301,'2025-02-06','UPI','Delivered'),
(507,'C007',40,303,'2025-02-07','COD','Placed'),
(508,'C008',40,303,'2025-02-08','UPI','Delivered');

INSERT INTO OrderItem VALUES
(1,501,101,2,60),
(2,501,103,1,50),
(3,502,102,3,120),
(4,503,104,5,20),
(5,504,105,6,40),
(6,504,107,4,30),
(7,505,101,1,60),
(8,506,108,5,45),
(9,507,102,2,120),
(10,508,106,3,110);

INSERT INTO Payment VALUES
(601,501,170,'UPI','Success'),
(602,502,360,'Card','Success'),
(603,504,360,'Card','Success'),
(604,506,225,'UPI','Success'),
(605,508,330,'UPI','Success');

INSERT INTO Delivery VALUES
(701,501,301,'Delivered'),
(702,502,302,'Delivered'),
(703,504,303,'Delivered'),
(704,506,301,'Delivered'),
(705,508,303,'Not Delivered');

INSERT INTO StoreInventory VALUES
(10,101,1),
(10,103,2),
(20,102,3),
(30,105,5),
(40,108,7);


