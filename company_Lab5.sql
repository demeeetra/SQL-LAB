-- Лабораторна 5. JOIN. База company.
USE company;
-- 5.1. Керівники (псевдоніми).
SELECT employee_id AS `Manager ID`,last_name AS `Manager Last Name`,first_name AS `Manager First Name`,
position AS `Manager Title`,employment_date AS `Manager Hire Date` FROM employee AS Managers WHERE position IN ('CEO','Manager');
-- 5.2. Self join.
SELECT e.employee_id AS `Employee ID`,e.last_name AS `Employee Last Name`,e.first_name AS `Employee First Name`,
 e.position AS `Employee Title`,e.employment_date AS `Hire Date`,m.employee_id AS `Manager ID`,
 m.last_name AS `Manager Last Name`,m.first_name AS `Manager First Name`,m.position AS `Manager Title`,m.employment_date AS `Manager Hire Date`
FROM employee e LEFT JOIN employee m ON e.manager_id=m.employee_id ORDER BY e.employee_id;
-- 5.3. Equijoin.
SELECT e.employee_id AS `Employee ID`,e.last_name AS `Employee Last Name`,e.first_name AS `Employee First Name`,
 e.position AS `Employee Title`,d.department_name AS `Department Name`
FROM employee e,department d WHERE e.department_id=d.department_id;
-- 5.4–5.5. INNER та NATURAL JOIN.
SELECT e.employee_id,e.last_name,e.first_name,e.position,i.invoice_id,i.transaction_moment
FROM employee e INNER JOIN invoice i ON e.employee_id=i.employee_id;
SELECT employee_id,last_name,first_name,position,invoice_id,transaction_moment
FROM employee NATURAL JOIN invoice;
-- 5.6–5.7. Продажі з клієнтами та анонімні продажі.
SELECT e.employee_id,e.last_name AS employee_last_name,e.first_name AS employee_first_name,i.invoice_id,i.transaction_moment,
 c.customer_id,c.last_name AS customer_last_name,c.first_name AS customer_first_name
FROM employee e JOIN invoice i ON e.employee_id=i.employee_id JOIN customer c ON i.customer_id=c.customer_id;
SELECT e.employee_id,e.last_name,e.first_name,i.invoice_id,i.transaction_moment
FROM invoice i JOIN employee e ON i.employee_id=e.employee_id
LEFT JOIN customer c ON i.customer_id=c.customer_id WHERE c.customer_id IS NULL;
-- 5.8. Організаційна структура.
SELECT e.employee_id,e.first_name,e.last_name,e.position,m.first_name AS manager_first_name,m.last_name AS manager_last_name,
 d.department_name,d.city FROM employee e LEFT JOIN employee m ON e.manager_id=m.employee_id
 LEFT JOIN department d ON e.department_id=d.department_id ORDER BY e.employee_id;
-- 5.9. UNION: можуть / не можуть консультувати.
SELECT employee_id,first_name,last_name,position,'Yes' AS can_consult
FROM employee WHERE position LIKE '%Consultant%'
UNION ALL
SELECT employee_id,first_name,last_name,position,'No' FROM employee WHERE position NOT LIKE '%Consultant%' OR position IS NULL
ORDER BY employee_id;

-- Домашнє завдання 1. Всі позиції замовлень; збережено анонімні покупки.
SELECT o.orders_id AS `Orders ID`,p.product_name AS `Product name`,p.category AS `Product category`,
 i.invoice_id AS `Invoice ID`,i.transaction_moment AS `Transaction moment`,
 c.last_name AS `Customer last name`,c.first_name AS `Customer first name`
FROM orders o JOIN product p ON o.product_id=p.product_id JOIN invoice i ON o.invoice_id=i.invoice_id
LEFT JOIN customer c ON i.customer_id=c.customer_id ORDER BY o.orders_id;
-- 1б. Equijoin (тільки зареєстровані покупці).
SELECT o.orders_id AS `Orders ID`,p.product_name AS `Product name`,p.category AS `Product category`,
 i.invoice_id AS `Invoice ID`,i.transaction_moment AS `Transaction moment`,
 c.last_name AS `Customer last name`,c.first_name AS `Customer first name`
FROM orders o,product p,invoice i,customer c
WHERE o.product_id=p.product_id AND o.invoice_id=i.invoice_id AND i.customer_id=c.customer_id ORDER BY o.orders_id;
-- 2. Відділ Mercury, транзакції 01.07–01.10.2023 включно.
SELECT o.orders_id AS `Orders ID`,p.product_name AS `Product name`,p.category AS `Product category`,
 i.invoice_id AS `Invoice ID`,i.transaction_moment AS `Transaction moment`,
 c.last_name AS `Customer last name`,c.first_name AS `Customer first name`,
 e.last_name AS employee_last_name,e.first_name AS employee_first_name
FROM orders o JOIN product p ON o.product_id=p.product_id JOIN invoice i ON o.invoice_id=i.invoice_id
JOIN employee e ON i.employee_id=e.employee_id JOIN department d ON e.department_id=d.department_id
LEFT JOIN customer c ON i.customer_id=c.customer_id
WHERE d.department_name='Mercury' AND i.transaction_moment>='2023-07-01' AND i.transaction_moment<'2023-10-02'
ORDER BY o.orders_id;
-- 3. FULL OUTER JOIN у MySQL через LEFT JOIN + UNION ALL.
SELECT c.customer_id AS `Customer ID`,c.last_name AS `Last Name`,c.first_name AS `First Name`,
 i.invoice_id AS `Invoice ID`,i.transaction_moment AS `Transaction Moment`
FROM customer c LEFT JOIN invoice i ON c.customer_id=i.customer_id
UNION ALL
SELECT c.customer_id,c.last_name,c.first_name,i.invoice_id,i.transaction_moment
FROM invoice i LEFT JOIN customer c ON c.customer_id=i.customer_id WHERE c.customer_id IS NULL
ORDER BY `Invoice ID`;
