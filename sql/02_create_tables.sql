-- Create the Orders Table
CREATE TABLE orders (
    Order_ID VARCHAR(10),
    Customer_ID VARCHAR(10),
    Employee_ID VARCHAR(10),
    Product_ID VARCHAR(10),
    Order_Date DATE,
    Quantity INT,
    Discount NUMERIC(10,2),
    Payment_Method VARCHAR(50),
    Order_Year INT,
    Order_Month INT,
    Month_Name VARCHAR(20),
    Order_Day INT,
    Weekday_Number INT,
    Weekday_Name VARCHAR(20),
    Day_Type VARCHAR(20),
    Quarter INT
);



-- Create the Customers Table
CREATE TABLE customers (
    Customer_ID VARCHAR(10),
    Customer_Name VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    City VARCHAR(50),
    State VARCHAR(50),
    Region VARCHAR(50),
    Join_Date DATE,
    Segment VARCHAR(50)
);

-- Create the Products Table
CREATE TABLE products (
    Product_ID VARCHAR(10),
    Product_Name VARCHAR(100),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Brand VARCHAR(50),
    Cost_Price NUMERIC(10,2),
    Selling_Price NUMERIC(10,2),
    Supplier_ID VARCHAR(10)
);

-- Create the Returns Table
CREATE TABLE returns (
    Return_ID VARCHAR(10),
    Order_ID VARCHAR(10),
    Return_Date DATE,
    Reason VARCHAR(100)
);
-- Create the Inventory Table
CREATE TABLE inventory (
    Product_ID VARCHAR(10),
    Warehouse VARCHAR(50),
    Stock INT,
    Reorder_Level INT
);

-- Create the Suppliers Table
CREATE TABLE suppliers (
    Supplier_ID VARCHAR(50),
    Supplier_Name VARCHAR(100),
    City VARCHAR(50),
    Contact_No VARCHAR(20)
);


-- Create the Employees Table
CREATE TABLE employees (
    Employee_ID VARCHAR(10),
    Employee_Name VARCHAR(100),
    Region VARCHAR(50),
    Manager VARCHAR(100)
);

-- imported files one by one  using  Import/Export option 
