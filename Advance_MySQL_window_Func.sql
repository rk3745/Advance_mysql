create database wn_func;

use wn_func;

CREATE TABLE Sales (
    SaleID INT,
    SaleDate DATE,
    CustomerID INT,
    ProductID INT,
    Amount DECIMAL(10, 2)
);

INSERT INTO Sales (SaleID, SaleDate, CustomerID, ProductID, Amount) VALUES
(1, '2024-01-01', 101, 1001, 150.00),
(2, '2024-01-02', 102, 1002, 200.00),
(3, '2024-01-03', 101, 1001, 100.00),
(4, '2024-01-04', 103, 1003, 300.00),
(5, '2024-01-05', 102, 1002, 250.00),
(6, '2024-01-06', 101, 1001, 175.00),
(7, '2024-01-07', 104, 1004, 400.00),
(8, '2024-01-08', 105, 1005, 350.00),
(9, '2024-01-09', 102, 1002, 225.00),
(10, '2024-01-10', 101, 1001, 125.00);

select * from Sales;

# Q-1 Calculate the running total of sales amount ?
select SaleID,SaleDate,Amount,sum(Amount)over(order by SaleDate) as RunningTotal from Sales;

# Q-2 Rank the sales by amount by each customer ?
select SaleID,SaleDate,customerID,Amount, rank() over(partition by CustomerID order by Amount desc) as RankByAmount from sales;

# Q-3 Calculate the average sales amount over the last 3 sales ?
select SaleID,SaleDate,Amount,avg(Amount) over(order by SaleDate ROWS between 2 preceding and current row) as AvgLast3Sales from Sales;

# Q-4 Calculate the lead sales amount for the next sales ?
select saleID,SaleDate,Amount, lead(Amount,1) over (order by saleDate) as NextSaleAmount from Sales;

# Q-5 Find the first Sale Amount for each customer ?
select SaleID,SaleDate,CustomerID,Amount, first_value(Amount) over(partition by customerID order by SaleDate) as FirstSaleAmount from Sales;

# Q-6 Calculate the cumulative distribution of sales amount ?
select saleID,SaleDate,Amount, cume_dist() over(order by Amount) as CumulativeDistribution from Sales;