create database sales_management;

CREATE TABLE ProductLines (
    productLine     VARCHAR(50)   PRIMARY KEY,
    textDescription VARCHAR(4000) default null,
    htmlDescription MEDIUMTEXT default null,
    image           BLOB
);

CREATE TABLE Products (
    productCode        VARCHAR(15)     PRIMARY KEY,
    productName        VARCHAR(70)     NOT NULL,
    productLine        VARCHAR(50)     NOT NULL,
    productScale       VARCHAR(10)     NOT NULL,
    productVendor      VARCHAR(50)     NOT NULL,
    productDescription TEXT            NOT NULL,
    quantityInStock    SMALLINT        NOT NULL,
    buyPrice           DECIMAL(10,2)   NOT NULL,
    MSRP               DECIMAL(10,2)   NOT NULL,
  
  foreign key (productLine) references productLines(productLine)
);

CREATE TABLE OrderDetails (
    orderNumber      INT       ,
    productCode      VARCHAR(15)    NOT NULL,
    quantityOrdered  INT            NOT NULL,
    priceEach        DECIMAL(10,2)  NOT NULL,
    orderLineNumber  SMALLINT       NOT NULL,

    CONSTRAINT pk_orderDetails 
        PRIMARY KEY (orderNumber, productCode),

	foreign key (productCode) references Products(productCode)
);

CREATE TABLE Customers (
    customerNumber         INT       	  PRIMARY KEY auto_increment,
    customerName           VARCHAR(100)   NOT NULL,
    contactLastName        VARCHAR(50)    NOT NULL,
    contactFirstName       VARCHAR(50)    NOT NULL,
    phone                  VARCHAR(20)    NOT NULL,
    addressLine1           VARCHAR(100)   NOT NULL,
    addressLine2           VARCHAR(100),
    city                   VARCHAR(50)    NOT NULL,
    state                  VARCHAR(50),
    postalCode             VARCHAR(15),
    country                VARCHAR(50)    NOT NULL,
    salesRepEmployeeNumber INT,
    creditLimit            DECIMAL(10,2)  NOT NULL
);

CREATE TABLE Orders (
    orderNumber     INT             PRIMARY KEY,
    orderDate       DATE            NOT NULL,
    requiredDate    DATE            NOT NULL,
    shippedDate     DATE,
    status          VARCHAR(15)     NOT NULL,
    comments        TEXT,
    customerNumber  INT             NOT NULL,
	
    foreign key(orderNumber) references OrderDetails(orderNumber),
	foreign key(customerNumber) references Customers(customerNumber)

);

CREATE TABLE Payments (
    customerNumber  INT,
    checkNumber     VARCHAR(50)     NOT NULL,
    paymentDate     DATE            NOT NULL,
    amount          DECIMAL(10,2)   NOT NULL,

    CONSTRAINT pk_payments 
        PRIMARY KEY (customerNumber, checkNumber),

    CONSTRAINT fk_customerNumber 
        FOREIGN KEY (customerNumber) 
        REFERENCES Customers(customerNumber)
);

CREATE TABLE Employees (
    employeeNumber    INT             PRIMARY KEY,
    lastName          VARCHAR(50)     NOT NULL,
    firstName         VARCHAR(50)     NOT NULL,
    extension         VARCHAR(10)     NOT NULL,
    email             VARCHAR(100)    NOT NULL,
    officeCode        VARCHAR(10)     NOT NULL,
    reportsTo         INT,
    jobTitle          VARCHAR(50)     NOT NULL);

CREATE TABLE Offices (
    officeCode      VARCHAR(10)   	PRIMARY KEY,
    city            VARCHAR(50)     NOT NULL,
    phone           VARCHAR(20)     NOT NULL,
    addressLine1    VARCHAR(100)    NOT NULL,
    addressLine2    VARCHAR(100),
    state           VARCHAR(50),
    country         VARCHAR(50)     NOT NULL,
    postalCode      VARCHAR(15)     NOT NULL,
    territory       VARCHAR(10)     NOT NULL
);



-- ============================================================
-- SAMPLE DATA INSERTS (5 rows each, FK-dependency order)
-- ============================================================

-- 1. ProductLines
INSERT INTO ProductLines (productLine, textDescription) VALUES
('Classic Cars',     'Precision-scale die cast metal replicas of classic automobiles from the 1950s and 1960s.'),
('Motorcycles',      'Precision die cast motorcycle replicas with detailed chrome work and paint.'),
('Planes',           'Unique, intriguing metal die cast airplane models with detailed fuselage construction.'),
('Ships',            'The perfect holiday or anniversary gift for the seafarer, boater, or yachter.'),
('Trucks and Buses', 'Hardcover book-style binders of popular vintage commerc trucks and buses.');

-- ============================================================

-- 2. Products
INSERT INTO Products (productCode, productName, productLine, productScale, productVendor, productDescription, quantityInStock, buyPrice, MSRP) VALUES
('S10_1678', '1969 Harley Davidson Ultimate Chopper', 'Motorcycles',  '1:10', 'Min Lin Diecast',        'Working kickstand with real engine parts.',       7933, 48.81,  95.70),
('S10_1949', '1952 Alpine Renault 1300',              'Classic Cars', '1:10', 'Classic Metal Creations','Near-mint condition replica with opening hood.',  7305, 98.58, 214.30),
('S10_2016', '1996 Moto Guzzi 1100i',                'Motorcycles',  '1:10', 'Highway 66 Mini Classics','Operational handlebars, engine, and kickstand.', 6625, 68.99, 118.94),
('S18_1749', '1917 Grand Touring Sedan',             'Classic Cars', '1:18', 'Welly Diecast',          'Classic sedan with authentic leather interior.',  2724, 86.70, 170.00),
('S24_1578', 'The Titanic',                          'Ships',        '1:700','Carousel DieCast Legends','1:700 scale replica of the most famous ship.',    1956, 51.09, 100.17);

-- ============================================================

-- 3. Customers
INSERT INTO Customers (customerNumber, customerName, contactLastName, contactFirstName, phone, addressLine1, city, country, creditLimit) VALUES
(101, 'Atelier Graphique',           'Schmitt',   'Carine',    '40.32.2555', '54, rue Royale',            'Nantes',       'France',    21000.00),
(102, 'Signal Gift Stores',          'King',      'Jean',      '7025551838', '8489 Strong St.',           'Las Vegas',    'USA',       71800.00),
(103, 'Australian Collectors Co.',   'Ferguson',  'Peter',     '03 9520 4555','636 St Kilda Road',        'Melbourne',    'Australia', 117300.00),
(104, 'La Rochelle Gifts',           'Labrune',   'Janine',    '40.67.8555', '67, rue des Cinquante Otages','Nantes',    'France',    118200.00),
(105, 'Baane Mini Imports',          'Bergulfsen','Jonas',     '07-98 9555', 'Erling Skakkes gate 78',    'Stavern',      'Norway',    81700.00);

-- ============================================================

-- 4. Employees
INSERT INTO Employees (employeeNumber, lastName, firstName, extension, email, officeCode, reportsTo, jobTitle) VALUES
(1002, 'Murphy',    'Diane',   'x5800', 'dmurphy@classicmodelcars.com',    '1', NULL, 'President'),
(1056, 'Patterson', 'Mary',    'x4611', 'mpatterson@classicmodelcars.com', '1', 1002, 'VP Sales'),
(1076, 'Fixter',    'Andy',    'x9273', 'afixter@classicmodelcars.com',    '6', 1056, 'Sales Rep'),
(1088, 'Patterson', 'William', 'x4871', 'wpatterson@classicmodelcars.com', '6', 1056, 'Sales Rep'),
(1102, 'Bondur',    'Gerard',  'x5408', 'gbondur@classicmodelcars.com',    '4', 1056, 'Sales Rep');

-- ============================================================

-- 5. Offices
INSERT INTO Offices (officeCode, city, phone, addressLine1, country, postalCode, territory) VALUES
('1', 'San Francisco', '+1 650 219 4782', '100 Market Street',      'USA',     'CA 94080', 'NA'),
('2', 'Boston',        '+1 215 837 0825', '1550 Court Place',       'USA',     'MA 02107', 'NA'),
('3', 'NYC',           '+1 212 555 3000', '523 East 53rd Street',   'USA',     'NY 10022', 'NA'),
('4', 'Paris',         '+33 14 723 4404', '43 Rue Jouffroy D\'abbans','France','75017',    'EMEA'),
('6', 'Sydney',        '+61 2 9264 2451', 'L9/201 Miller Street',   'Australia','NSW 2060','APAC');

-- ============================================================

-- 6. Orders  (references Customers via customerNumber)
INSERT INTO Orders (orderNumber, orderDate, requiredDate, shippedDate, status, customerNumber) VALUES
(10100, '2003-01-06', '2003-01-13', '2003-01-10', 'Shipped',  103),
(10101, '2003-01-09', '2003-01-18', '2003-01-11', 'Shipped',  101),
(10102, '2003-01-10', '2003-01-18', '2003-01-14', 'Shipped',  102),
(10103, '2003-01-29', '2003-02-07', '2003-02-02', 'Shipped',  104),
(10104, '2003-01-31', '2003-02-09', '2003-02-01', 'Shipped',  105);

-- ============================================================

-- 7. OrderDetails  (references Orders & Products)
INSERT INTO OrderDetails (orderNumber, productCode, quantityOrdered, priceEach, orderLineNumber) VALUES
(10100, 'S18_1749', 30, 136.00, 3),
(10101, 'S10_1678', 26,  81.35, 2),
(10102, 'S10_1949', 45, 167.06, 2),
(10103, 'S10_2016', 22, 101.94, 4),
(10104, 'S24_1578', 50,  94.74, 1);

-- ============================================================

-- 8. Payments  (references Customers)
INSERT INTO Payments (customerNumber, checkNumber, paymentDate, amount) VALUES
(103, 'HQ336336', '2004-10-19', 6066.78),
(103, 'JM555205', '2003-06-05', 14571.44),
(101, 'OM314933', '2004-12-18', 1676.14),
(102, 'DP677013', '2004-03-27', 14191.12),
(104, 'GG31455',  '2003-02-12', 32641.98);

SELECT * FROM CUSTOMERS;
SELECT * FROM Employees;
SELECT * FROM Offices;
SELECT * FROM OrderDetails;
SELECT * FROM Orders;
SELECT * FROM Payments;
SELECT * FROM ProductLines;
SELECT * FROM Products;


