DROP TABLE IF EXISTS books;

CREATE TABLE books(
        Book_ID SERIAL PRIMARY KEY,
		Title VARCHAR(100),
		Author VARCHAR(50),
		Genre VARCHAR(50),
		Published_Year INT,
		Price NUMERIC(10,2),
		Stock INT
);


DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
        Customer_ID	SERIAL PRIMARY KEY,
		Name VARCHAR(100),
		Email VARCHAR(85),
		Phone VARCHAR(20),
		City VARCHAR(51),
		Country VARCHAR(58)
);


DROP TABLE IF EXISTS orders;

CREATE TABLE orders(
        Order_ID SERIAL PRIMARY KEY,	
		Customer_ID	INT REFERENCES customers(Customer_ID),
		Book_ID	INT REFERENCES books(Book_ID),
		Order_Date DATE,	
		Quantity INT,
		Total_Amount NUMERIC(10,2)
);

                                                                                                                                                                                                                                             
SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


copy Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'C:\SQL DATA\Books.csv'
CSV HEADER;


copy Customers( Customer_ID, Name, Email, Phone, City, Country)
FROM 'C:\SQL DATA\Customers.csv'
CSV HEADER;


copy orders( Order_ID,Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'C:\SQL DATA\Orders.csv'
CSV HEADER;



--Q1 Retrieve all books in the "Fiction" genre:
SELECT * FROM Books
WHERE Genre='Fiction';


--Q2 Find books published after the year 1950:
SELECT * FROM Books
WHERE Published_Year>1950;


--Q3 List all customers from the Canada:
SELECT * FROM Customers 
WHERE City='Canada';


--Q4 Show orders placed in November 2023:
SELECT *FROM orders
WHERE DATE_PART('year', Order_Date) = 2023
  AND DATE_PART('month', Order_Date) = 11;

--OR

SELECT *FROM orders
WHERE Order_Date >= '2023-11-01'
  AND Order_Date < '2023-12-01';


--Q5 Retrieve the total stock of books available:
SELECT SUM(Stock) AS Total_Stock
FROM Books;


--Q6 Find the details of the most expensive book:
SELECT MAX(Price) AS Expensive_book
FROM Books;

--OR

SELECT Title, Author, Price AS Expensive_book
FROM Books
WHERE Price = (SELECT MAX(Price) FROM Books);


--Q7 Show all customers who ordered more than 1 quantity of a book:
SELECT * FROM orders 
WHERE Quantity>1;


--Q8 Retrieve all orders where the total amount exceeds $20:
SELECT * FROM orders
WHERE Total_Amount>20;


--Q9 List all genres available in the Books table:
SELECT DISTINCT Genre
FROM Books
ORDER BY Genre;


--Q10 Find the book with the lowest stock:
SELECT Title, Author, Price, Stock AS lowest_stock
FROM Books
WHERE Stock = (SELECT MIN(Stock) FROM Books);


--Q11  Calculate the total revenue generated from all orders:
SELECT SUM(Total_Amount) AS Total_Revenue
FROM orders;

                                                                                                                                                                                                                                             
SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;


-- ADVANCED QUESTIONS

--Q1  Retrieve the total number of books sold for each genre:
SELECT b.Genre, SUM(o.Quantity) AS Total_book_sold
FROM Books b
JOIN Orders o
   ON b.Book_ID= o.Book_ID
GROUP BY b.Genre
ORDER BY Total_book_sold DESC;


--Q2 Find the average price of books in the "Fantasy" genre:
SELECT AVG(Price) AS AVG_PRICE
FROM Books
WHERE Genre='Fantasy';


--Q3 List customers who have placed at least 2 orders:
SELECT c.Name, c.Customer_ID, COUNT(*) AS LEAST_NAME
FROM Orders o
JOIN Customers c
   ON o.Customer_ID= c.Customer_ID
GROUP BY c.Name,c.Customer_ID
HAVING COUNT(*)>=2
ORDER BY LEAST_NAME;


--Q4 Find the most frequently ordered book:
SELECT b.Title, b.Book_ID, b.Genre, COUNT(*) AS FREQUENTLY_ORDERED
FROM Books b 
JOIN Orders o
   ON o.Book_ID= b.Book_ID
GROUP BY b.Title, b.Book_ID, b.Genre
ORDER BY FREQUENTLY_ORDERED DESC LIMIT 1;


--Q5 Show the top 3 most expensive books of 'Fantasy' Genre :
SELECT * FROM books
WHERE genre ='Fantasy'
ORDER BY price DESC LIMIT 3;


--Q6 Retrieve the total quantity of books sold by each author:
SELECT b.Author, SUM(o.Quantity) AS Total_quantity_book
FROM Books b
JOIN Orders o
   ON b.Book_ID= o.Book_ID
GROUP BY b.Author
ORDER BY Total_quantity_book DESC;


--Q7 List the cities where customers who spent over $30 are located:
SELECT c.Name, c.Customer_ID, Total_amount
FROM Orders o
JOIN Customers c
   ON o.Customer_ID= c.Customer_ID
WHERE Total_amount>30;


--Q8 Find the customer who spent the most on orders:
SELECT c.Name, c.Customer_ID, SUM(o.Total_amount) AS TOTAL_ORDER_SPENT
FROM Orders o
JOIN Customers c
   ON o.Customer_ID= c.Customer_ID
GROUP BY c.Name,c.Customer_ID
ORDER BY TOTAL_ORDER_SPENT DESC LIMIT 1;


--Q9 Calculate the stock remaining after fulfilling all orders:
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;