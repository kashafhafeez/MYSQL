
SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

-- OUTPUT:
-- Employees having salary greater than average salary

-- =========================================
-- EXISTS
-- Checks if data exists
-- =========================================

SELECT EmployeeName
FROM Employees E
WHERE EXISTS (
    SELECT *
    FROM Departments D
    WHERE E.DeptId = D.DeptId
);

-- OUTPUT:
-- Shows employees whose department exists

-- =========================================
-- ANY OPERATOR
-- Compare with any value
-- =========================================

SELECT *
FROM Products
WHERE Price > ANY (
    SELECT Price
    FROM Products
    WHERE Category = 'Mobile'
);

-- OUTPUT:
-- Products having price greater than any mobile price

-- =========================================
-- ALL OPERATOR
-- Compare with all values
-- =========================================

SELECT *
FROM Products
WHERE Price > ALL (
    SELECT Price
    FROM Products
    WHERE Category = 'Mobile'
);

-- OUTPUT:
-- Products having price greater than all mobile prices

-- =========================================
-- UNION
-- Combines results without duplicates
-- =========================================

SELECT Name FROM Customers
UNION
SELECT Name FROM Suppliers;

-- OUTPUT:
-- Combined unique names

-- =========================================
-- UNION ALL
-- Combines results with duplicates
-- =========================================

SELECT Name FROM Customers
UNION ALL
SELECT Name FROM Suppliers;

-- OUTPUT:
-- Combined all names including duplicates