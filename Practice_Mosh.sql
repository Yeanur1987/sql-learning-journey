-- Multiple Search Condition when ordering data
-- Logical Operators: AND, OR, BUT
SELECT *
FROM customers
WHERE birth_date > '1990-01-01' AND points > 1000;

SELECT *
FROM customers
WHERE birth_date > '1990-01-01' OR points > 1000;

SELECT *
FROM customers
WHERE birth_date > '1990-01-01' 
      OR points > 1000 
      AND state = 'VA';

SELECT first_name, birth_date, city, state
FROM customers
WHERE birth_date > '1990-01-01' 
      OR points > 1000 
      AND state = 'VA';
-- when combining multiple operators, order is important
-- Between AND & OR, AND is evaluated first 

SELECT first_name, birth_date, city, state, points
FROM customers
WHERE birth_date > '1990-01-01' 
                  OR 
      (points > 1000 AND state = 'VA');
      
-- NOT operator to negate a condition
SELECT first_name, birth_date, city, state, points
FROM customers
WHERE NOT (birth_date > '1990-01-01' 
                  OR 
      (points > 1000 AND state = 'VA'));
      
SELECT first_name, birth_date, city, state, points
FROM customers
WHERE NOT (birth_date > '1990-01-01' 
                  OR points > 1000);
            
SELECT *
FROM order_items
WHERE order_id = 6 AND unit_price * quantity > 30;

SELECT *
FROM customers 
WHERE state = 'VA' OR state = 'Fl' OR state = 'GA';

-- the Above  queries is cumbersome
SELECT *
FROM customers 
WHERE state IN ('VA', 'FL', 'GA'); -- This is cleaner & smarter

-- Negative condition to the code above
SELECT *
FROM customers 
WHERE state NOT IN ('VA', 'FL', 'GA');

-- Return products with quantity in stock equals 48, 38, & 72
SELECT *
FROM products
WHERE quantity_in_stock iN ('49', '38', '72');

SELECT *
FROM products
WHERE quantity_in_stock iN (49, 38, 72); -- Without ''

-- The Between Operator
SELECT *
FROM customers
WHERE points >= 1000 AND points <= 3000;

-- Lets do it using Between operators
SELECT *
FROM customers
WHERE points  BETWEEN 1000 AND 3000; -- Between includes the limit figures

-- Return customers between Jan 1 1990 and Jan 1 2000
SELECT *
FROM customers 
WHERE birth_date BETWEEN 1990-01-01 AND 2000-01-01; -- Returns null value

SELECT *
FROM customers 
WHERE birth_date BETWEEN '1990-01-01' AND '2000-01-01'; -- Returns value 

-- The LIKE Operator
-- Returns specific string pattern
-- this returns rows of last_name with b followed by any other character
SELECT *
FROM customers 
WHERE last_name LIKE 'b%'; -- % signifies any number of character

SELECT *
FROM customers 
WHERE last_name LIKE 'brush%';

-- any number of character before & after b
SELECT *
FROM customers 
WHERE last_name LIKE '%b%'; -- %b% returns any name where b is present

-- names ending y
SELECT *
FROM customers 
WHERE last_name LIKE '%y';

-- returns no rows as no last name LIKE this
SELECT *
FROM customers 
WHERE last_name LIKE '_y'; -- '%y' last name has two letters,

SELECT *
FROM customers 
WHERE last_name LIKE '_____y'; -- 5 letters before y

SELECT *
FROM customers 
WHERE last_name LIKE 'b____y'; -- first letter b, 4 letters middle, ending y

-- get the customers with addesses having TRAIL/AVENUE phone ends with 9
SELECT *
FROM customers
WHERE address LIKE '%trail%'
      OR address LIKE '%avenue%';

SELECT *
FROM customers
WHERE phone LIKE '%9%'; -- anywhere 9 found

SELECT *
FROM customers
WHERE phone LIKE '9%'; -- ch after 9 

SELECT *
FROM customers
WHERE phone LIKE '%9'; -- ch before 9

-- Dont end with 9
SELECT *
FROM customers
WHERE phone NOT LIKE '%9';

-- field can be anywhere in the names 
SELECT *
FROM customers
WHERE last_name LIKE '%field%';

-- Regular Expression REGEXP for complex fetching
SELECT *
FROM customers
WHERE last_name REGEXP 'field'; -- similar to 'WHERE last_name LIKE '%field%' 

SELECT *
FROM customers
WHERE last_name REGEXP '^field'; -- last name must start with field

-- last name must end with field 
SELECT *
FROM customers
WHERE last_name REGEXP 'field$';

-- last name ends with field or mac
SELECT *
FROM customers
WHERE last_name REGEXP 'field|mac'; -- we use a pipe here 

SELECT *
FROM customers
WHERE last_name REGEXP 'field|mac|rose';

-- The last name either start with field, mac or rose
SELECT *
FROM customers
WHERE last_name REGEXP '^field|mac|rose';

-- customer with e in the last name
SELECT *
FROM customers
WHERE last_name REGEXP 'e';

-- conjugation 
SELECT *
FROM customers
WHERE last_name REGEXP '[gim]e'; -- matching ge, ie, me

-- 
SELECT *
FROM customers
WHERE last_name REGEXP 'e[gmd]';

-- 
SELECT *
FROM customers
WHERE last_name REGEXP '[a-h]e';

-- Learning points: 
-- ^ beginning
-- $ end
-- | (vertical bar or pipe) logical or
-- [abcd]
-- [a-h] Hyphen for a range 

-- Get the customers whose
--      first names are ELKA or AMBUR
--      last names end with EY or ON
--      last names start with MY or contains SE
--      last names contain B followed by R & U

--      last names end with EY or ON
SELECT *
FROM customers
WHERE first_name REGEXP 'ELKA|AMBUR';

--      last names end with EY or ON
SELECT *
FROM customers
WHERE last_name REGEXP 'EY$|ON$';

--      last names start with MY or contains SE\
SELECT *
FROM customers
WHERE last_name REGEXP '^my|se';

--      last names contain B followed by R & U
SELECT *
FROM customers
WHERE last_name REGEXP 'b[ru]';

SELECT *
FROM customers
WHERE last_name REGEXP 'br|bu'; -- the same as the previous one

-- The NULL Operator
-- How to get the record or row with missing values 

-- How to find a record that misses an attribute
SELECT *
FROM customers 
WHERE phone IS NULL; 

-- Finding the customers with phone numbers
SELECT *
FROM customers 
WHERE phone IS NOT NULL;

-- ### Get the orders that are not shipped yet

-- #### 1.14.08   















































      

















































 

























      


















 