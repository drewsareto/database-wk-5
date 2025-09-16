-- answers.sql
-- Database Indexing and Optimization Assignment

/* 
Question 1 🗑️
Drop an index named IdxPhone from customers table.
*/
DROP INDEX IdxPhone ON customers;
-- Alternatively (MySQL):
-- ALTER TABLE customers DROP INDEX IdxPhone;


/* 
Question 2 👤
Create a user named bob with the password 'S$cu3r3!',
restricted to the localhost hostname.
*/
CREATE USER 'bob'@'localhost' IDENTIFIED BY 'S$cu3r3!';


/* 
Question 3 🔑
Grant the INSERT privilege to the user bob on the salesDB database.
*/
GRANT INSERT ON salesDB.* TO 'bob'@'localhost';


/* 
Question 4 🔐
Change the password for the user bob to 'P$55!23'.
*/
ALTER USER 'bob'@'localhost' IDENTIFIED BY 'P$55!23';


/* 
Optional: Index Performance Testing 🚀
Use EXPLAIN to analyze query execution with and without indexes.
*/

/* Example: Check performance before adding an index */
EXPLAIN SELECT * FROM customers WHERE phone = '123456789';

/* Add index on phone column */
CREATE INDEX IdxPhone ON customers(phone);

/* Example: Check performance after adding an index */
EXPLAIN SELECT * FROM customers WHERE phone = '123456789';
