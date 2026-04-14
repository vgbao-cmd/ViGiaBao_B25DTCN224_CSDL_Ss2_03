
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Fullname VARCHAR(255) NOT NULL
);


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    TotalAmount DECIMAL(10,2) CHECK (TotalAmount >= 0),
    CustomerID INT NOT NULL,

    CONSTRAINT FK_Orders_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);