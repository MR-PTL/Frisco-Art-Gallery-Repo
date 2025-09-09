-- Required reports

-- 1) Customer names, addresses, and phone numbers
SELECT c.Name AS Customer_Name,
       b.Street || ', ' || b.City || ', ' || b.State || ' ' || b.Zipcode AS Billing_Address,
       c.Phone
FROM CUSTOMER c
JOIN BILLING_ADDRESS b ON c.address_id = b.ADDRESS_ID;

-- 2a) Order header for ORDER_ID = 201
SELECT * FROM "ORDER" WHERE ORDER_ID = 201;

-- 2b) Order lines for ORDER_ID = 201
SELECT ol.order_id, a.Title, ol.Quantity
FROM ORDERLINE ol
JOIN ARTWORK a ON ol.item_code = a.ITEM_CODE
WHERE ol.order_id = 201;

-- 3) Consultant phone for order 201
SELECT e.Phone
FROM "ORDER" o
JOIN CONSULTANT c ON o.consultant_ssn = c.ssn
JOIN EMPLOYEE e ON c.ssn = e.SSN
WHERE o.ORDER_ID = 201;

-- 4) Customers served by a given driver (example: '111223333')
SELECT DISTINCT cu.Name AS Customer_Name
FROM SHIPMENT s
JOIN "ORDER" o ON s.order_id = o.ORDER_ID
JOIN CUSTOMER cu ON o.customer_id = cu.CUSTOMER_ID
JOIN VEHICLE v ON s.vehicle_number = v.VEHICLE_NUMBER
WHERE v.driver_ssn = '111223333';

-- 5) Total stock value of items with price > 450
SELECT SUM(Price * Stock_Quantity) AS Total_Stock_Value
FROM ARTWORK
WHERE Price > 450;
