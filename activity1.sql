CREATE TABLE IF NOT EXISTS Salesman (
    Salesman_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    city VARCHAR(255) NOT NULL,
    comission TEXT NOT NULL
);
INSERT INTO Salesman (Salesman_id, name, city, comission) VALUES
(5001, 'James Hoog', 'New York', '0.15'),
(5002, 'Nail Knite', 'Paris', '0.12'),
(5003, 'Pit Alex', 'London', '0.10'),
(5004, 'Mc Lyon', 'Paris', '0.14'),
(5005, 'Paul Adam', 'Rome', '0.11');

CREATE TABLE IF NOT EXISTS Customer (
    Customer_id INT PRIMARY KEY,
    Cust_name VARCHAR(255) NOT NULL,
    city VARCHAR(255) NOT NULL,
    grade INT NOT NULL,
    salesman_id INT,
    FOREIGN KEY (salesman_id) REFERENCES Salesman(Salesman_id)
);
INSERT INTO Customer (Customer_id, Cust_name, city, grade, salesman_id) VALUES
(3002, 'Alfreds Futterkiste', 'Berlin', 2, 5001),
(3001, 'Maria Anders', 'Berlin', 1, 5002),
(3003, 'Centro comercial Moctezuma', 'Mexico City', 3, 5003),
(3004, 'Ernst Handel', 'Graz', 4, 5004),
(3005, 'Island Trading', 'Cowes', 5, 5005);

CREATE TABLE IF NOT EXISTS Orders (
    Ord_num INT PRIMARY KEY,
    Ord_amount FLOAT NOT NULL,
    Advance_amount FLOAT NOT NULL,
    Ord_date DATE NOT NULL,
    Customer_id INT,
    FOREIGN KEY (Customer_id) REFERENCES Customer(Customer_id)
);