CREATE TABLE Tenants (
  Id INT PRIMARY KEY,
  Name VARCHAR(255) NOT NULL,
  Domain VARCHAR(255) NOT NULL,
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Users (
  Id INT PRIMARY KEY,
  TenantId INT NOT NULL,
  Username VARCHAR(255) NOT NULL,
  Email VARCHAR(255) NOT NULL,
  PasswordHash VARCHAR(255) NOT NULL,
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (TenantId) REFERENCES Tenants(Id)
);

CREATE TABLE Roles (
  Id INT PRIMARY KEY,
  TenantId INT NOT NULL,
  Name VARCHAR(255) NOT NULL,
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (TenantId) REFERENCES Tenants(Id)
);

CREATE TABLE UserRoles (
  UserId INT NOT NULL,
  RoleId INT NOT NULL,
  PRIMARY KEY (UserId, RoleId),
  FOREIGN KEY (UserId) REFERENCES Users(Id),
  FOREIGN KEY (RoleId) REFERENCES Roles(Id)
);

CREATE TABLE Products (
  Id INT PRIMARY KEY,
  TenantId INT NOT NULL,
  Name VARCHAR(255) NOT NULL,
  Price DECIMAL(10, 2) NOT NULL,
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (TenantId) REFERENCES Tenants(Id)
);

CREATE TABLE Orders (
  Id INT PRIMARY KEY,
  TenantId INT NOT NULL,
  UserId INT NOT NULL,
  ProductId INT NOT NULL,
  OrderDate DATE NOT NULL,
  Total DECIMAL(10, 2) NOT NULL,
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (TenantId) REFERENCES Tenants(Id),
  FOREIGN KEY (UserId) REFERENCES Users(Id),
  FOREIGN KEY (ProductId) REFERENCES Products(Id)
);

CREATE TABLE Payments (
  Id INT PRIMARY KEY,
  TenantId INT NOT NULL,
  OrderId INT NOT NULL,
  PaymentMethod VARCHAR(255) NOT NULL,
  PaymentDate DATE NOT NULL,
  Amount DECIMAL(10, 2) NOT NULL,
  CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (TenantId) REFERENCES Tenants(Id),
  FOREIGN KEY (OrderId) REFERENCES Orders(Id)
);

INSERT INTO Tenants (Id, Name, Domain) VALUES (1, 'Tenant1', 'tenant1.com');
INSERT INTO Tenants (Id, Name, Domain) VALUES (2, 'Tenant2', 'tenant2.com');

INSERT INTO Users (Id, TenantId, Username, Email, PasswordHash) VALUES (1, 1, 'user1', 'user1@tenant1.com', 'password1');
INSERT INTO Users (Id, TenantId, Username, Email, PasswordHash) VALUES (2, 1, 'user2', 'user2@tenant1.com', 'password2');
INSERT INTO Users (Id, TenantId, Username, Email, PasswordHash) VALUES (3, 2, 'user3', 'user3@tenant2.com', 'password3');

INSERT INTO Roles (Id, TenantId, Name) VALUES (1, 1, 'Admin');
INSERT INTO Roles (Id, TenantId, Name) VALUES (2, 1, 'User');
INSERT INTO Roles (Id, TenantId, Name) VALUES (3, 2, 'Admin');
INSERT INTO Roles (Id, TenantId, Name) VALUES (4, 2, 'User');

INSERT INTO UserRoles (UserId, RoleId) VALUES (1, 1);
INSERT INTO UserRoles (UserId, RoleId) VALUES (1, 2);
INSERT INTO UserRoles (UserId, RoleId) VALUES (2, 2);
INSERT INTO UserRoles (UserId, RoleId) VALUES (3, 3);
INSERT INTO UserRoles (UserId, RoleId) VALUES (3, 4);

INSERT INTO Products (Id, TenantId, Name, Price) VALUES (1, 1, 'Product1', 10.99);
INSERT INTO Products (Id, TenantId, Name, Price) VALUES (2, 1, 'Product2', 9.99);
INSERT INTO Products (Id, TenantId, Name, Price) VALUES (3, 2, 'Product3', 12.99);
INSERT INTO Products (Id, TenantId, Name, Price) VALUES (4, 2, 'Product4', 11.99);

INSERT INTO Orders (Id, TenantId, UserId, ProductId, OrderDate, Total) VALUES (1, 1, 1, 1, '2022-01-01', 10.99);
INSERT INTO Orders (Id, TenantId, UserId, ProductId, OrderDate, Total) VALUES (2, 1, 1, 2, '2022-01-15', 9.99);
INSERT INTO Orders (Id, TenantId, UserId, ProductId, OrderDate, Total) VALUES (3, 2, 3, 3, '2022-02-01', 12.99);
INSERT INTO Orders (Id, TenantId, UserId, ProductId, OrderDate, Total) VALUES (4, 2, 3, 4, '2022-02-15', 11.99);

INSERT INTO Payments (Id, TenantId, OrderId, PaymentMethod, PaymentDate, Amount) VALUES (1, 1, 1, 'CreditCard', '2022-01-01', 10.99);
INSERT INTO Payments (Id, TenantId, OrderId, PaymentMethod, PaymentDate, Amount) VALUES (2, 1, 2, 'PayPal', '2022-01-15', 9.99);
INSERT INTO Payments (Id, TenantId, OrderId, PaymentMethod, PaymentDate, Amount) VALUES (3, 2, 3, 'CreditCard', '2022-02-01', 12.99);
INSERT INTO Payments (Id, TenantId, OrderId, PaymentMethod, PaymentDate, Amount) VALUES (4, 2, 4, 'PayPal', '2022-02-15', 11.99);