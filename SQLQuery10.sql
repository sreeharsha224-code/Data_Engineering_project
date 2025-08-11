use practice;

--1
-- Create Customers table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    Address VARCHAR(200),
    City VARCHAR(50),
    State VARCHAR(50),
    ZipCode VARCHAR(10)
);

-- Insert Customers
INSERT INTO Customers VALUES
(1, 'John Doe', 'john.doe@example.com', '123-456-7890', '123 Main St', 'Anytown', 'CA', '12345'),
(2, 'Jane Smith', 'jane.smith@example.com', '234-567-8901', '456 Oak St', 'Othertown', 'TX', '67890'),
(3, 'Mike Johnson', 'mike.johnson@example.com', '345-678-9012', '789 Pine St', 'Somewhere', 'FL', '34567'),
(4, 'Alice Brown', 'alice.brown@example.com', '456-789-0123', '123 Birch St', 'Newville', 'NY', '56789'),
(5, 'Bob White', 'bob.white@example.com', '567-890-1234', '456 Cedar St', 'Oldtown', 'WA', '67890'),
(6, 'Charlie Black', 'charlie.black@example.com', '678-901-2345', '789 Spruce St', 'Hometown', 'TX', '78901');

select * from customers

---- Q1. List all customers from Texas.

select * from Customers
where state='tx';


--2 
-- Create SaleItems table
CREATE TABLE SaleItems (
    SaleItemID INT PRIMARY KEY,
    SaleID INT FOREIGN KEY REFERENCES Sales(SaleID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Quantity INT,
    Price DECIMAL(10, 2)
);
-- Insert SaleItems
INSERT INTO SaleItems VALUES
(1, 1, 1, 1, 899.99),
(2, 1, 4, 1, 49.99),
(3, 2, 2, 1, 699.99),
(4, 2, 5, 1, 19.99),
(5, 3, 3, 1, 299.99),
(6, 3, 5, 2, 19.99),
(7, 4, 2, 1, 699.99),
(8, 4, 5, 2, 19.99),
(9, 5, 1, 1, 899.99),
(10, 5, 7, 1, 49.99),
(11, 5, 4, 1, 49.99),
(12, 6, 3, 1, 299.99),
(13, 6, 8, 1, 199.99),
(14, 7, 6, 2, 29.99),
(15, 8, 10, 9, 9.99),
(16, 9, 9, 1, 149.99),
(17, 10, 8, 1, 199.99),
(18, 10, 7, 1, 49.99),
(19, 10, 4, 1, 49.99),
(20, 10, 10, 1, 9.99);
select * from SaleItems;

 --Find the total number of products sold.
 select sum(quantity) as productid from saleitems;

--3
-- Create Products table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10, 2),
    Stock INT
);
-- Insert Products
INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 899.99, 50),
(2, 'Smartphone', 'Electronics', 699.99, 100),
(3, 'Tablet', 'Electronics', 299.99, 200),
(4, 'Headphones', 'Accessories', 49.99, 300),
(5, 'Charger', 'Accessories', 19.99, 500),
(6, 'Mouse', 'Accessories', 29.99, 400),
(7, 'Keyboard', 'Accessories', 49.99, 350),
(8, 'Monitor', 'Electronics', 199.99, 150),
(9, 'Printer', 'Electronics', 149.99, 100),
(10, 'USB Cable', 'Accessories', 9.99, 600);
select * from products;

-- Show product names with prices sorted high to low

select productname,price from products
order by price desc;


4--
-- Create Sales table
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    SaleDate DATE,
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    TotalAmount DECIMAL(10, 2)
);
-- Insert Sales
INSERT INTO Sales VALUES
(1, '2023-01-01', 1, 949.98),
(2, '2023-01-02', 2, 719.98),
(3, '2023-01-03', 1, 369.98),
(4, '2023-01-04', 3, 249.98),
(5, '2023-01-05', 4, 1299.97),
(6, '2023-01-06', 5, 1099.96),
(7, '2023-01-07', 6, 59.98),
(8, '2023-01-08', 4, 89.97),
(9, '2023-01-09', 5, 149.98),
(10, '2023-01-10', 6, 309.96);
select * from sales

-- Q4. Display sales that happened in January 2023.

select * from sales where month(saledate)=01 and year(saledate)=2023;

--5
-- Q5. Find top 5 customers by total amount spent.
select * from customers;
select * from sales;


select top(5) c.customerid,c.customername,sum(s.totalamount) as totalamount
from customers c join sales s on c.customerid = s.customerid
group by c.customerid,c.customername
order by totalamount desc;



-- Q6. What is the average number of products sold per transaction?

select * from sales;
select * from SaleItems;
drop table SaleItems;

-- Create SaleItems table
CREATE TABLE SaleItems (
    SaleItemID INT PRIMARY KEY,
    SaleID INT FOREIGN KEY REFERENCES Sales(SaleID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Quantity INT,
    Price DECIMAL(10, 2)
);
-- Insert SaleItems
INSERT INTO SaleItems VALUES
(1, 1, 1, 1, 899.99),
(2, 1, 4, 1, 49.99),
(3, 2, 2, 1, 699.99),
(4, 2, 5, 1, 19.99),
(5, 3, 3, 1, 299.99),
(6, 3, 5, 2, 19.99),
(7, 4, 2, 1, 699.99),
(8, 4, 5, 2, 19.99),
(9, 5, 1, 1, 899.99),
(10, 5, 7, 1, 49.99),
(11, 5, 4, 1, 49.99),
(12, 6, 3, 1, 299.99),
(13, 6, 8, 1, 199.99),
(14, 7, 6, 2, 29.99),
(15, 8, 10, 9, 9.99),
(16, 9, 9, 1, 149.99),
(17, 10, 8, 1, 199.99),
(18, 10, 7, 1, 49.99),
(19, 10, 4, 1, 49.99),
(20, 10, 10, 1, 9.99);
select * from SaleItems;
select * from Customers;
select * from products;
select * from sales;
select * from SaleItems;

--6
select avg(itemcount) as avg_product_trans
from(select s.saleid,sum(s.quantity) as itemcount from SaleItems s join sales a on s.saleid = a.saleid
group by s.saleid) as salecount; 

select p.saleid , avg(quantity) from sales p join saleitems s on p.saleid=s.saleid group by p.saleid;


-- Q7. Show total quantity sold by each category.

select * from products;
select * from SaleItems;

select category , sum(quantity) from products p join saleitems sl on p.ProductID=sl.ProductID group by category;

--select p.saleid , avg(quantity) from sales p join saleitems s on p.saleid=s.saleid group by p.saleid;

--8
select * from Customers;
select * from products;
select * from sales;
select * from SaleItems;
-- Q8. Find customers who bought both 'Laptop' and 'Smartphone'.
select customername from customers c join  Sales s on c.CustomerID=s.customerid join saleitems sl
on s.saleid = sl.saleid join Products p on sl.ProductID=p.ProductID 
where ProductName in ('laptop','smartphone');


select custormername from customers c join sales s on c.CustomerID = s.CustomerID
join saleitems sl on s.saleid=sl.saleid join products p  on sl.productid = p.productid 
where productname in ('laptap','smartphone');


---sql practice joins

select * from Customers;
select * from products;


select productname, stock from products order by stock desc;

select category , sum(price) as sumprice from products
group by Category order by sumprice desc 



select * from customers where city = 'anytown'

select category from products where Category='electronics';

select Customername from customers where zipcode = 67890;


--3. Find all customers from Texas

select * from customers
where state = 'tx';


--4. Find products that cost more than 500

select productname from products
where stock >100;

--5. Show all products in the 'Electronics' category
select category from products where Category = 'electronics';

--6. Count how many products are in each category
select category, count(*) as totalproducts from products
group by Category;

--7. Find the average price of products by category
select category , avg(price) as avg_price_of_products from products
group by Category;


--8. Show customers whose name starts with 'J'
select customername from customers where CustomerName like 'j%';

--9. List products in ascending order of price
select productname , price  from products 
order by price asc;

--10. Find categories with total product value over 1000
select category ,sum(price) as totalproduct from products
group by Category having sum(price) > 1000;





