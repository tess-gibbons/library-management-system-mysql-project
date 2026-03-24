CREATE DATABASE library;
USE library;

CREATE TABLE Branch
(
Branch_no VARCHAR(10) PRIMARY KEY,
Manager_id VARCHAR(10),
Branch_address VARCHAR(50),
Contact_no VARCHAR(15)
);
DESC branch;

CREATE TABLE Employee
(
Emp_id VARCHAR(10) PRIMARY KEY,
Emp_name VARCHAR(30),
Position VARCHAR(30),
Salary DECIMAL(10,2),
Branch_No VARCHAR(10)
);
DESC employee;

CREATE TABLE Patron
(
Patron_Id VARCHAR(10) PRIMARY KEY,
Patron_name VARCHAR(30),
Patron_address Varchar(30),
Reg_date DATE
);
DESC patron;

CREATE TABLE IssueStatus
(
Issue_Id VARCHAR(10) PRIMARY KEY,
Issued_patron VARCHAR(30),
Issued_book_name VARCHAR(50),
Issue_date DATE,
Isbn_book VARCHAR(15),
FOREIGN KEY (Issued_patron) REFERENCES patron(Patron_Id) on DELETE CASCADE,
FOREIGN KEY (Isbn_book) REFERENCES books(ISBN) on DELETE CASCADE
);
DESC issuestatus;
ALTER TABLE issuestatus MODIFY COLUMN Issued_book_name VARCHAR(80);
ALTER TABLE issuestatus MODIFY COLUMN Isbn_book VARCHAR(25);

CREATE TABLE ReturnStatus
(
Return_id VARCHAR(10) PRIMARY KEY,
Return_patron VARCHAR(30),
Return_book_name VARCHAR(50),
Return_date DATE,
isbn_book2 VARCHAR(15),
FOREIGN KEY (isbn_book2) REFERENCES books(ISBN) on DELETE CASCADE
);
DESC returnstatus;
ALTER TABLE returnstatus MODIFY COLUMN Return_book_name VARCHAR(80);
ALTER TABLE returnstatus MODIFY COLUMN isbn_book2 VARCHAR(25);

CREATE TABLE Books
(
ISBN VARCHAR(25) PRIMARY KEY,
Book_title VARCHAR(80),
Category VARCHAR(30),
Available ENUM('Yes','No'),
Author VARCHAR(30),
Publisher VARCHAR(30)
);
DESC books;
ALTER TABLE books MODIFY COLUMN ISBN VARCHAR(25);
ALTER TABLE books MODIFY COLUMN Book_title VARCHAR(80);

SHOW TABLES;

INSERT INTO branch VALUES
('B001', 'M101', '138 East Black St', '8039815858'),
('B002', 'M102', '107 Knox St', '8032223474'),
('B003', 'M103', '1818 2nd Baxter Crossing', '8035474114'),
('B004', 'M104', '185 Blucher Circle', '8038317774'),
('B005', 'M105', '21 East Liberty St', '8036843751');

INSERT INTO employee VALUES
('E101', 'Gina Vance', 'Manager', '60000', 'B001'),
('E102', 'Paolo Georgine', 'Clerk', '45000', 'B001'),
('E103', 'Stan Raluca', 'Librarian', '55000', 'B001'),
('E104', 'Emily Davis', 'Assistant', '40000', 'B001'),
('E105', 'Diane Boyle', 'Manager', '62000', 'B002'),
('E106', 'Juan Ruiz', 'Assistant', '43000', 'B002'),
('E107', 'Emmy Stanford', 'Manager', '62000', 'B003'),
('E108', 'Rodney Lucas', 'Clerk', '46000', 'B003'),
('E109', 'Catherine Bailey', 'Librarian', '57000', 'B002'),
('E110', 'Dana Quinn', 'Assistant', '41000', 'B004'),
('E111', 'Marcelo Tarben', 'Manager', '65000', 'B004');

INSERT INTO patron VALUES
('P101', 'Alice Johnson', '204 Main St', '2018-05-15'),
('P102', 'Bob Smith', '456 White St', '2018-06-20'),
('P103', 'Carol Davis', '789 Spruce St', '2019-07-10'),
('P104',  'Dave Wilson', '567 Flint St', '2020-08-05'),
('P105', 'Eve Brown', '890 Rose St', '2020-09-25'),
('P106', 'Frank Thomas', '234 Chestnut St', '2021-10-15'),
('P107', 'Grace Taylor', '345 Walnut St', '2021-11-20'),
('P108', 'Henry Anderson', '867 Baker St', '2021-12-10'),
('P109', 'Ivy Martinez', '594 Maple St', '2022-01-05'),
('P110', 'Jack Wilson', '678 Poplar St', '2022-02-25');

INSERT INTO books VALUES
('978-0-099-57807-9', 'A Game of Thrones', 'Fantasy', 'No', 'George R.R. Martin', 'Bantam'),
('978-0-140-44930-3', 'The Histories', 'History', 'Yes', 'Herodotus', 'Penguin Classics'),
('978-0-671-02734-6', 'The Perks of Being a Wallflower', 'Young Adult', 'Yes', 'Stephen Chbosky', 'MTV Books'),
('978-0-141-18776-1', 'One Hundred Years of Solitude', 'Literary Fiction', 'Yes', 'Gabriel Garcia Marquez', 'Penguin Books'),
('978-0-141-44171-6', 'Jane Eyre', 'Classic', 'No', 'Charlotte Bronte', 'Penguin Classics'),
('978-0-192-80551-1', 'The Guns of August', 'History', 'Yes', 'Barbara W. Tuchman', 'Oxford University Press'),
('978-0-593-33682-3', 'The Love Hypothesis', 'Romance', 'No', 'Ali Hazelwood', 'Penguin Books'),
('978-0-307-37840-1', 'The Alchemist', 'Fiction', 'Yes', 'Paulo Coelho', 'HarperOne'),
('978-0-307-58837-1', 'Sapiens: A Brief History of Humankind', 'History', 'No', 'Yuval Noah Harari', 'Harper Perennial'),
('978-0-330-25864-8', 'Animal Farm', 'Classic', 'Yes', 'George Orwell', 'Penguin Books'),
('978-0-545-79900-3', 'The Lightning Thief', 'Young Adult', 'No', 'Rick Riordan', 'Scholastic'),
('978-0-375-41398-8', 'The Diary of a Young Girl', 'History', 'Yes', 'Anne Frank', 'Bantam'),
('978-0-765-31178-8', 'Mistborn: The Final Empire', 'Fantasy', 'No', 'Brandon Sanderson', 'Macmillan'),
('978-0-393-91257-8', 'Guns, Germs, and Steel: The Fates of Human Societies', 'History', 'Yes', 'Jared Diamond', 'W. W. Norton & Company'),
('978-0-525-47535-5', 'The Great Gatsby', 'Classic', 'No', 'F. Scott Fitzgerald', 'Scribner'),
('978-0-593-53655-1', 'Never Let Me Go', 'Literary Fiction', 'Yes', 'Kazuo Ishiguro', 'National Geographic Books'),
('978-0-553-29698-2', 'The Catcher in the Rye', 'Classic', 'Yes', 'J.D. Salinger', 'Little, Brown and Company'),
('978-1-501-11036-8', 'It Ends With Us', 'Romance', 'Yes', 'Colleen Hoover', 'Simon and Schuster'),
('978-0-743-27357-1', '1491: New Revelations of the Americas Before Columbus', 'History', 'No', 'Charles C. Mann', 'Vintage Books'),
('978-0-062-43959-8', 'The Hating Game', 'Romance', 'Yes', 'Sally Thorne', 'HarperCollins'),
('978-0-439-02352-8', 'The Hunger Games', 'Young Adult', 'Yes', 'Suzanne Collins', 'Scholastic'),
('978-1-250-07696-0', 'Six Of Crows', 'Fantasy', 'Yes', 'Leigh Bardugo', 'Square Fish'),
('978-1-451-67331-9', 'Farenheit 451', 'Classics', 'No', 'Ray Bradbury', 'Simon and Schuster'),
('978-0-735-21909-0', 'Where the Crawdads Sing', 'Fiction', 'No', 'Delia Owens', 'Penguin Books'),
('978-0-143-13184-7', 'Frankenstein: The 1818 Text', 'Classics', 'Yes', 'Mary Shelley', 'Penguin Books'),
('978-1-501-16193-3', 'The Seven Husbands of Evelyn Hugo', 'Fiction', 'No', 'Taylor Jenkins Reid', 'Atria Books'),
('978-0-316-01584-4', 'Twilight', 'Young Adult', 'Yes', 'Stephanie Meyer', 'Little, Brown and Company'),
('978-1-400-03271-6', 'The Curious Incident of the Dog in the Night-Time', 'Fiction', 'Yes', 'Mark Haddon', 'National Geographic Books'),
('978-1-984-80675-8', 'People We Meet On Vacation', 'Romance', 'No', 'Emily Henry', 'Penguin Books'),
('978-0-525-55947-4', 'The Midnight Library', 'Fiction', 'Yes', 'Matt Haig', 'Penguin Books'),
('978-1-250-31677-6', 'Red. White & Royal Blue', 'Romance', 'Yes', 'Casey McQuiston', 'St. Martin\'s Publishing Group'),
('978-1-984-82218-5', 'Normal People', 'Literary Fiction', 'Yes', 'Sally Rooney', 'Crown'),
('978-0-525-47881-2', 'The Fault In Our Stars', 'Young Adult', 'No', 'John Green', 'Penguin Books'),
('978-1-639-73095-7', 'Throne of Glass', 'Fantasy', 'No', 'Sarah J. Maas', 'Bloomsbury USA'),
('978-0-735-22431-5', 'Little Fires Everywhere', 'Literary Fiction', 'Yes', 'Celeste Ng', 'Penguin Books');

INSERT INTO issuestatus VALUES
('IS101', 'P103', 'Jane Eyre', '2026-04-01', '978-0-141-44171-6'),
('IS102', 'P106', 'Animal Farm', '2026-04-02', '978-0-330-25864-8'),
('IS103', 'P110', 'Sapiens: A Brief History of Humankind', '2026-04-04', '978-0-307-58837-1'),
('IS104', 'P107', 'The Lightning Thief', '2026-04-08', '978-0-545-79900-3'),
('IS105', 'P104', 'The Great Gatsby', '2026-04-09', '978-0-525-47535-5'),
('IS106', 'P102', '1491: New Revelations of the Americas Before Columbus', '2026-04-11', '978-0-743-27357-1'),
('IS107', 'P101', 'The Seven Husbands of Evelyn Hugo', '2026-04-12', '978-1-501-16193-3'),
('IS108', 'P109', 'People We Meet On Vacation', '2026-04-14', '978-1-984-80675-8'),
('IS109', 'P107', 'The Fault In Our Stars', '2026-04-15', '978-0-525-47881-2'),
('IS110', 'P105', 'Throne of Glass', '2026-04-18', '978-1-639-73095-7');

INSERT INTO returnstatus VALUES
('RS101', 'P105', 'Mistborn: The Final Empire', '2026-04-03', '978-0-765-31178-8'),
('RS102', 'P105', 'A Game of Thrones', '2026-04-06', '978-0-099-57807-9'),
('RS103', 'P109', 'The Love Hypothesis', '2026-04-09', '978-0-593-33682-3'),
('RS104', 'P108', 'Farenheit 451', '2026-04-10', '978-1-451-67331-9'),
('RS105', 'P101', 'Where the Crawdads Sing', '2026-04-12', '978-0-735-21909-0'),
('RS106', 'P103', 'Jane Eyre', '2026-04-15', '978-0-141-44171-6'),
('RS107', 'P106', 'Animal Farm', '2026-04-16', '978-0-330-25864-8'),
('RS108', 'P110', 'Sapiens: A Brief History of Humankind', '2026-04-18', '978-0-307-58837-1'),
('RS109', 'P107', 'The Lightning Thief', '2026-04-22', '978-0-545-79900-3'),
('RS110', 'P104', 'The Great Gatsby', '2026-04-23', '978-0-525-47535-5'),
('RS111', 'P102', '1491: New Revelations of the Americas Before Columbus', '2026-04-25', '978-0-743-27357-1'),
('RS112', 'P101', 'The Seven Husbands of Evelyn Hugo', '2026-04-26', '978-1-501-16193-3'),
('RS113', 'P109', 'People We Meet On Vacation', '2026-04-28', '978-1-984-80675-8'),
('RS114', 'P107', 'The Fault In Our Stars', '2026-04-29', '978-0-525-47881-2'),
('RS115', 'P105', 'Throne of Glass', '2026-05-02', '978-1-639-73095-7');

-- Retrieve the book title, category, and author of all available books.
SELECT Book_title, category, author
FROM books
WHERE Available ='Yes'
;

-- List the employee names and their respective salaries in descending order of salary.
SELECT Emp_name, Salary
FROM employee
ORDER BY Salary DESC
;

-- Retrieve the book titles and the corresponding patron who have issued those books.
SELECT Issued_book_name, Patron_name
FROM issuestatus
INNER JOIN patron
	ON Patron_Id = Issued_patron;
    
-- Display the total count of books in each category.
SELECT category, COUNT(category)
FROM books
GROUP BY category;
    
-- Retrieve the employee names and their positions for the employees whose salaries are above $50,000.
SELECT Emp_name, Position
FROM employee
WHERE Salary > '50000';  

-- List the patron names who registered before 2022-01-01 and have not issued any books yet.
SELECT patron_name
FROM patron
WHERE Reg_date < '2022-01-01' AND patron_id NOT IN 
	(SELECT Issued_patron
	FROM issuestatus);  

-- Display the branch numbers and the total count of employees in each branch.
SELECT Branch_No, COUNT(Branch_No)
FROM employee
GROUP BY Branch_No;

-- Display the names of patrons who have been issued books in the month of April 2026.
SELECT Issued_book_name, Patron_name
FROM issuestatus
INNER JOIN patron
	ON Patron_Id = Issued_patron
    WHERE Issue_date BETWEEN '2026-04-01' AND '2026-04-30' ;

-- Retrieve book titles from the book table containing the category "History”.
SELECT Book_title
FROM books
WHERE Category ='History';

-- Retrieve the branch numbers along with the count of employees for branches having 3 or more employees
SELECT Branch_No, COUNT(Branch_No)
FROM employee
GROUP BY Branch_No
HAVING COUNT(Branch_No) >= 3 ;





