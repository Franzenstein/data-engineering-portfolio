-- SQLBolt Lesson 12: Order of execution of a Query
-- Completed: 2026-12-01

-- Complete SELECT query with placeholders
SELECT DISTINCT column, AGG_FUNC(column_or_expression), …
FROM mytable
    JOIN another_table
      ON mytable.column = another_table.column
    WHERE constraint_expression
    GROUP BY column
    HAVING constraint_expression
    ORDER BY column ASC/DESC
    LIMIT count OFFSET COUNT;

-- Selects all columns from the movies table
SELECT * 
FROM movies;

-- Find the number of movies each director has directed
SELECT Director, COUNT(Director) AS NUM_movies_directed
FROM movies
GROUP BY Director;

-- Find the total domestic and international sales that can be attributed to each director in millions
SELECT Director, 
    SUM((domestic_sales + international_sales)/1000000) AS all_sales_mio
FROM movies
JOIN boxoffice
      ON movies.ID = boxoffice.movie_ID
GROUP BY Director;

-- Find the total domestic and international sales that can be attributed to each director
SELECT Director, 
    SUM(domestic_sales + international_sales) AS all_sales
FROM movies
JOIN boxoffice
      ON movies.ID = boxoffice.movie_ID
GROUP BY Director;