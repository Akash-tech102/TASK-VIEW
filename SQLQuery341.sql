CREATE TABLE Author
(
    AuthorID INT PRIMARY KEY,
    AuthorName VARCHAR(50),
    Country VARCHAR(50)
);

CREATE TABLE Book
(
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Price DECIMAL(10,2),
    AuthorID INT
);
INSERT INTO Author VALUES
(1, 'R.K. Narayan', 'India'),
(2, 'George Orwell', 'UK');

INSERT INTO Book VALUES
(101, 'Malgudi Days', 250.00, 1),
(102, 'Animal Farm', 300.00, 2),
(103, '1984', 350.00, 2);
GO

CREATE VIEW vw_BookAuthorDetails
AS
SELECT
    B.BookID,
    B.Title,
    B.Price,
    A.AuthorID,
    A.AuthorName,
    A.Country
FROM Book B
INNER JOIN Author A
    ON B.AuthorID = A.AuthorID;
    GO
SELECT * FROM vw_BookAuthorDetails;
GO
