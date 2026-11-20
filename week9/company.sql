USE company;


DELIMITER $$

CREATE PROCEDURE SelectCustomerByCountry(IN c VARCHAR(50))
BEGIN
    SELECT *
    FROM customers
    WHERE country = c;
END $$

DELIMITER ;

SET @country = "Spain";
SELECT @country;
CALL SelectCustomerByCountry(@country);
Select @country;


USE company;

DELIMITER $$

CREATE PROCEDURE GetOrderCOUNTbyShipper(
    IN shipper VARCHAR(45),
    OUT order_count INT
)
BEGIN
    SELECT COUNT(o.OrderID) INTO order_count
    FROM Orders o
    JOIN Shippers s
    ON o.ShipperID = s.ShipperID
    WHERE s.ShipperName = shipper;
END $$

DELIMITER ;

Select ShipperName from shippers;
SET @order_cnt=0;
SELECT @order_cnt;
CALL GetOrderCountByShipper("Unıted Package", @order_cnt);
Select @order_cnt;

USE company;

USE company;

DELIMITER $$

CREATE PROCEDURE GetCustomerSalesOut(
    IN inCustomerID INT,
    OUT outName VARCHAR(255),
    OUT outSales FLOAT
)
BEGIN
    SELECT CustomerName INTO outName
    FROM Customers
    WHERE CustomerID = inCustomerID;

    SELECT IFNULL(SUM(p.Price * od.Quantity), 0)
    INTO outSales
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p ON od.ProductID = p.ProductID
    WHERE o.CustomerID = inCustomerID;

END $$

DELIMITER ;


SET @name = '';
SET @sales = 0;

CALL GetCustomerSalesOut(5, @name, @sales);

SELECT @name AS CustomerName, @sales AS TotalSales;