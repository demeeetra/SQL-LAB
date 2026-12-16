-- Лабораторна 4. Прості запити. База company з лабораторної 3.1.
USE company;

-- 4.1–4.3. Всі працівники, окремі поля, перші сім записів.
SELECT * FROM employee;
SELECT employee_id,user_name,first_name,last_name,position FROM employee;
SELECT employee_id,user_name,first_name,last_name,position FROM employee ORDER BY employee_id LIMIT 7;
-- 4.4–4.5. Унікальні посади, два порядки сортування.
SELECT DISTINCT position FROM employee;
SELECT DISTINCT position FROM employee ORDER BY position ASC;
SELECT DISTINCT position FROM employee ORDER BY position DESC;
-- 4.6–4.8. Фільтри за посадою та датою працевлаштування.
SELECT employee_id,user_name,first_name,last_name,position,employment_date
FROM employee WHERE position='Seller' ORDER BY employment_date ASC;
SELECT employee_id,user_name,first_name,last_name,position,employment_date
FROM employee WHERE (position='Seller' OR position='Consultant') AND employment_date>'2013-01-01'
ORDER BY employment_date DESC;
SELECT first_name,last_name,position,employment_date
FROM employee WHERE position IN ('Seller','Consultant','Senior Consultant') AND employment_date>'2013-01-01'
ORDER BY employment_date DESC;
-- 4.9. Відділ 1 або працівники без керівника.
SELECT first_name,last_name,manager_id,department_id FROM employee
WHERE department_id=1 OR manager_id IS NULL ORDER BY manager_id;
-- 4.10. Працівники з премією, працевлаштовані у 2016 році.
SELECT first_name,last_name,position,employment_date,bonus FROM employee
WHERE employment_date BETWEEN '2016-01-01' AND '2016-12-31' AND bonus IS NOT NULL AND bonus>0;
-- 4.11–4.12. CASE та псевдоніми.
SELECT first_name,last_name,position,
 CASE WHEN position IN ('Seller','Consultant','Senior Consultant','Assistant Consultant') THEN 'Direct'
      WHEN position IS NULL THEN 'Unknown' ELSE 'Indirect' END AS customer_interaction
FROM employee;
SELECT last_name AS `Last Name`, first_name AS `First Name`, position AS Title,
 employment_date AS `Hire Date` FROM employee;

-- Домашнє завдання 1. Зареєстровані клієнти.
SELECT * FROM customer ORDER BY last_name,first_name;
-- 2. Унікальні виробники.
SELECT DISTINCT manufacture FROM product ORDER BY manufacture;
-- 3. Продукція DELL.
SELECT product_name,manufacture,category,product_type,price FROM product
WHERE manufacture='DELL' ORDER BY product_name;
-- 4. Жінки 1990–2000 років народження.
SELECT first_name,last_name,genger,birth_date,phone_number FROM customer
WHERE genger='F' AND birth_date BETWEEN '1990-01-01' AND '2000-12-31' ORDER BY last_name,first_name;
-- 5. Ноутбуки в наявності з накопичувачем 512 ГБ.
SELECT * FROM product WHERE amount>0 AND UPPER(category)='NOTEBOOK'
AND (UPPER(REPLACE(product_description,' ','')) LIKE '%512GB%' OR UPPER(REPLACE(product_description,' ','')) LIKE '%512SSD%');
-- 6. Ноутбуки/настільні ПК з накопичувачем 512 ГБ або 1 ТБ.
SELECT * FROM product WHERE amount>0 AND UPPER(category) IN ('NOTEBOOK','DESKTOPS')
AND (UPPER(REPLACE(product_description,' ','')) LIKE '%512GB%'
     OR UPPER(REPLACE(product_description,' ','')) LIKE '%512SSD%'
     OR UPPER(REPLACE(product_description,' ','')) LIKE '%1TB%');
-- 7. Неавторизовані покупці.
SELECT * FROM invoice WHERE customer_id IS NULL ORDER BY invoice_id;
