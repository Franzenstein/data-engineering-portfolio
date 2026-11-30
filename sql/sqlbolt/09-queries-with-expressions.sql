-- SQLBolt Lesson 9: Queries with expressions
-- Completed: 2026-11-30

-- Selects all columns from the movies table
SELECT * 
FROM movies;

-- List all movies and their combined sales in millions of dollars 
SELECT Title, (domestic_sales + international_sales)/1000000 AS Sales
FROM movies
LEFT JOIN Boxoffice 
    ON Movies.ID = Boxoffice.Movie_ID;

-- List all movies and their ratings in percent
SELECT Title, Rating*10 AS Rate
FROM movies
LEFT JOIN Boxoffice 
    ON Movies.ID = Boxoffice.Movie_ID;    

-- List all movies that were released on even number years
SELECT Title, Year, Year%2 AS EVEN
FROM movies
WHERE EVEN = 0;