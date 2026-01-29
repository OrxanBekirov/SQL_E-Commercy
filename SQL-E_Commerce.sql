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


--her bir musterinin umumi sifaris sayi
select c.NAME ,o.sifarisayi from Customers c inner join orders o on c.ID=o.Customer_Id 
-- sifarisleri 500 den yuxari olanlrii gosterdi
select c.NAME ,o.sifarisayi  from Customers c inner join orders o on c.ID=o.Customer_Id where o.sifarisayi>5000 


--.Hər sifariş üçün məhsulların ümumi qiymətini (Quantity × UnitPrice) hesablayın və sifarişin TotalAmount ilə müqayisə edin
select o.Id,o.totalamount, sum(oi.Quantity*oi.UnitPrice) as totalmebleg from Orders o join OrderItems oi on oi.Order_Id=o.ID
group by o.ID,o.totalamount

--.Hər məhsul kateqoriyası üzrə satılan toplam məhsul sayı və toplam satış məbləğini tapın

select c.Id as CategoryId,c.Name as CategoryName,sum(oi.Quantity) as Mehsulsayi , sum(oi.Quantity * oi.UnitPrice) as TotalMebleg from Categories c
left join Products p on p.Category_Id = c.Id
left join OrderItems oi on oi.ID = p.Id
group by c.Id, c.Name

--Hər müştərinin ən çox sifariş etdiyi məhsul kateqoriyasını tapın
select c.Id as CustomerId,c.Name as CustomerNAME,cat.Name as	categoryNAme,sum(oi.Quantity) as Totalsay from Customers c
join Orders o on o.Customer_Id = c.Id
join OrderItems oi on oi.Order_Id = o.Id
join Products p on p.Id = oi.ID
join Categories cat on cat.Id = p.Category_Id
group by c.Id, c.Name,cat.Id, cat.Name
