Create database E_commerce
use E_commerce
create table Customers(
ID INT PRIMARY KEY IDENTITY,
[NAME] NVARCHAR(50) NOT NULL,
EMAIL NVARCHAR(50) UNIQUE,
PHONE NVARCHAR(20) NOT NULL
)

CREATE TABLE Categories(
ID INT PRIMARY KEY IDENTITY,
[NAME] NVARCHAR(50) NOT NULL,
DESCRIPTION NVARCHAR(50) NOT NULL,
)
CREATE TABLE Products(
ID INT PRIMARY KEY IDENTITY,
[NAME] NVARCHAR(50) NOT NULL,
DESCRIPTION NVARCHAR(50) NOT NULL,
PRICE DECIMAL(10,2) NOT NULL,
Category_Id int,
foreign key (Category_Id) references Categories(Id)
)
CREATE TABLE Orders(
ID INT PRIMARY KEY IDENTITY,
ORDERDATE DATE NOT NULL,
STATUS NVARCHAR(20) NOT NULL,
Customer_Id INT ,
FOREIGN KEY (Customer_Id) references Customers(ID)

)
CREATE TABLE OrderItems(
ID INT PRIMARY KEY IDENTITY,
Quantity int NOT NULL,
UnitPrice decimal(10,2) not null,
Order_Id int,
Foreign key(Order_Id) references Orders(Id)
)
CREATE TABLE Suppliers(
ID INT PRIMARY KEY IDENTITY,
Name nvarchar(50) NOT NULL,
ContactInfo nvarchar(50) not null
)
Create table ProductSuppliers(
ID INT PRIMARY KEY IDENTITY

)

CREATE TABLE ProductSupplies(
ProductID INT,
SupplyID INT,
PRIMARY KEY (ProductID, SupplyID),
FOREIGN KEY (ProductID) REFERENCES Products(ID),
FOREIGN KEY (SupplyID) REFERENCES Suppliers(ID)
);