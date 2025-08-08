-- Task 4: Aggregate Functions and Grouping

-- 1. Count total number of books
SELECT COUNT(*) AS TotalBooks FROM Book;

-- 2. Count books per genre
SELECT Genre, COUNT(*) AS BookCount
FROM Book
GROUP BY Genre;

-- 3. Total number of members
SELECT COUNT(*) AS TotalMembers FROM Member;

-- 4. Members per membership type
SELECT MembershipType, COUNT(*) AS MemberCount
FROM Member
GROUP BY MembershipType;

-- 5. Average fine amount
SELECT AVG(FineAmount) AS AverageFine FROM Return;

-- 6. Total fine collected
SELECT SUM(FineAmount) AS TotalFine FROM Return;

-- 7. Max and Min pages of books
SELECT MAX(Pages) AS MaxPages, MIN(Pages) AS MinPages FROM Book;

-- 8. Count of issued books per member
SELECT MemberID, COUNT(*) AS BooksIssued
FROM Issue
GROUP BY MemberID;

-- 9. Count books by language and genre
SELECT Language, Genre, COUNT(*) AS TotalBooks
FROM Book
GROUP BY Language, Genre;

-- 10. Total quantity of books per author
SELECT AuthorID, SUM(Quantity) AS TotalCopies
FROM Book
GROUP BY AuthorID;

-- 11. Return count grouped by remarks
SELECT Remarks, COUNT(*) AS ReturnCount
FROM Return
GROUP BY Remarks;

-- 12. Filter groups: Show genres with more than 1 book
SELECT Genre, COUNT(*) AS BookCount
FROM Book
GROUP BY Genre
HAVING COUNT(*) > 1;

-- 13. Round average fine to 2 decimal places
SELECT ROUND(AVG(FineAmount), 2) AS RoundedAvgFine FROM Return;

-- 14. Count of distinct publishers
SELECT COUNT(DISTINCT Publisher) AS UniquePublishers FROM Book;

-- 15. Number of issues per book
SELECT BookID, COUNT(*) AS TimesIssued
FROM Issue
GROUP BY BookID;
