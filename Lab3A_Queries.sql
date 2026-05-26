-- Lab 3A: Pure SQL Chinook
-- Database: Chinook SQLite database

-- Query 1: Sort Tracks Alphabetically
-- Write a query that displays track name and milliseconds sorted alphabetically by track name.
SELECT
    Name AS track_name,
    Milliseconds
FROM Track
ORDER BY Name ASC;

-- Query 2: First 10 Albums
-- Write a query that displays only the first 10 album titles.
SELECT
    Title
FROM Album
LIMIT 10;

-- Query 3: Most Expensive Tracks
-- Display track name and unit price sorted highest to lowest. Limit the results to 10 rows.
SELECT
    Name AS track_name,
    UnitPrice
FROM Track
ORDER BY UnitPrice DESC
LIMIT 10;

-- Query 4: Artists Starting with A
-- Display artist names that start with A.
SELECT
    Name AS artist_name
FROM Artist
WHERE Name LIKE 'A%';

-- Query 5: Tracks Containing Love
-- Display track names containing the word Love.
SELECT
    Name AS track_name
FROM Track
WHERE Name LIKE '%Love%';

-- Query 6: Customers Whose Last Name Starts with S
-- Display first name, last name, and country for customers whose last name starts with S.
SELECT
    FirstName,
    LastName,
    Country
FROM Customer
WHERE LastName LIKE 'S%';

-- Query 7: Count Customers
-- Count the total number of customers using alias total_customers.
SELECT
    COUNT(*) AS total_customers
FROM Customer;

-- Query 8: Count Tracks
-- Count the total number of tracks using alias total_tracks.
SELECT
    COUNT(*) AS total_tracks
FROM Track;

-- Query 9: Average Track Length
-- Calculate the average track length using alias average_track_length.
SELECT
    AVG(Milliseconds) AS average_track_length
FROM Track;

-- Query 10: Customers by Country
-- Display country and customer count sorted highest to lowest.
SELECT
    Country,
    COUNT(*) AS customer_count
FROM Customer
GROUP BY Country
ORDER BY customer_count DESC;

-- Query 11: Tracks by Genre ID
-- Display genre ID and track count sorted highest to lowest.
SELECT
    GenreId,
    COUNT(*) AS track_count
FROM Track
GROUP BY GenreId
ORDER BY track_count DESC;

-- Query 12: Invoices by Billing Country
-- Display billing country and invoice count sorted highest to lowest.
SELECT
    BillingCountry,
    COUNT(*) AS invoice_count
FROM Invoice
GROUP BY BillingCountry
ORDER BY invoice_count DESC;

-- Query 13: Albums with Artist Names
-- Display album title and artist name using an INNER JOIN.
SELECT
    Album.Title AS album_title,
    Artist.Name AS artist_name
FROM Album
INNER JOIN Artist
    ON Album.ArtistId = Artist.ArtistId;

-- Query 14: Invoices with Customer Names
-- Display customer first name, last name, invoice date, and invoice total sorted highest to lowest.
SELECT
    Customer.FirstName,
    Customer.LastName,
    Invoice.InvoiceDate,
    Invoice.Total
FROM Invoice
INNER JOIN Customer
    ON Invoice.CustomerId = Customer.CustomerId
ORDER BY Invoice.Total DESC;

-- Query 15: Tracks with Album Titles
-- Display track name and album title using an INNER JOIN.
SELECT
    Track.Name AS track_name,
    Album.Title AS album_title
FROM Track
INNER JOIN Album
    ON Track.AlbumId = Album.AlbumId;

-- Query 16: Total Money Spent per Customer
-- Display customer first name, last name, and total spent using SUM().
SELECT
    Customer.FirstName,
    Customer.LastName,
    SUM(Invoice.Total) AS total_spent
FROM Customer
INNER JOIN Invoice
    ON Customer.CustomerId = Invoice.CustomerId
GROUP BY Customer.CustomerId, Customer.FirstName, Customer.LastName
ORDER BY total_spent DESC;

-- Query 17: Number of Albums per Artist
-- Display artist name and number of albums sorted highest to lowest.
SELECT
    Artist.Name AS artist_name,
    COUNT(Album.AlbumId) AS album_count
FROM Artist
INNER JOIN Album
    ON Artist.ArtistId = Album.ArtistId
GROUP BY Artist.ArtistId, Artist.Name
ORDER BY album_count DESC;

-- Query 18: Tracks Longer Than Average
-- Display track name and milliseconds for tracks longer than average.
SELECT
    Name AS track_name,
    Milliseconds
FROM Track
WHERE Milliseconds > (
    SELECT AVG(Milliseconds)
    FROM Track
)
ORDER BY Milliseconds DESC;

-- Query 19: Invoices Above Average Total
-- Display invoice ID, invoice date, and total for invoices greater than average.
SELECT
    InvoiceId,
    InvoiceDate,
    Total
FROM Invoice
WHERE Total > (
    SELECT AVG(Total)
    FROM Invoice
)
ORDER BY Total DESC;
