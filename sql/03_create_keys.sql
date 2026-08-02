-- Creating each record its own key(Primary Key)

-- customers
ALTER TABLE customers
ADD PRIMARY KEY (Customer_ID);

select * from customers;

-- employees
ALTER TABLE employees
ADD PRIMARY KEY (Employee_ID);

-- inventory
ALTER TABLE inventory
ADD PRIMARY KEY (Product_ID);

-- orders
ALTER TABLE orders
ADD PRIMARY KEY (Order_ID);

-- products
ALTER TABLE products
ADD PRIMARY KEY (Product_ID);

-- returns
ALTER TABLE returns
ADD PRIMARY KEY (Return_ID);

-- suppliers
ALTER TABLE suppliers
ADD PRIMARY KEY (Supplier_ID);

-- Add Foreign Keys (foreign key connects one table to another)

-- orders
ALTER TABLE orders
ADD CONSTRAINT fk_customer
FOREIGN KEY (Customer_ID)
REFERENCES customers(Customer_ID);

select * from orders;

-- products
ALTER TABLE orders
ADD CONSTRAINT fk_product
FOREIGN KEY (Product_ID)
REFERENCES products(Product_ID);

-- employees
ALTER TABLE orders
ADD CONSTRAINT fk_employee
FOREIGN KEY (Employee_ID)
REFERENCES employees(Employee_ID);

-- suppliers
ALTER TABLE products
ADD CONSTRAINT fk_supplier
FOREIGN KEY (Supplier_ID)
REFERENCES suppliers(Supplier_ID);

-- returns
ALTER TABLE returns
ADD CONSTRAINT fk_order
FOREIGN KEY (Order_ID)
REFERENCES orders(Order_ID);

-- inventory
ALTER TABLE inventory
ADD CONSTRAINT fk_inventory_product
FOREIGN KEY (Product_ID)
REFERENCES products(Product_ID);


