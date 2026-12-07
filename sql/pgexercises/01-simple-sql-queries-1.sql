-- pgexercises.com: Simple SQL Queries
-- Completed: 2026-12-07

-- Retrieve everything from a table
-- How can you retrieve all the information from the cd.facilities table?
select * from cd.facilities;  

-- Retrieve specific columns from a table
-- You want to print out a list of all of the facilities and their cost to members. How would you retrieve a list of only facility names and costs?
select name, membercost from cd.facilities;    

-- Control which rows are retrieved
-- How can you produce a list of facilities that charge a fee to members?
select * from cd.facilities where membercost > 0;          

-- Control which rows are retrieved - part 2
-- How can you produce a list of facilities that charge a fee to members, and that fee is less than 1/50th of the monthly maintenance cost? Return the facid, facility name, member cost, and monthly maintenance of the facilities in question.
select facid, name, membercost, monthlymaintenance 
	from cd.facilities 
	where membercost > 0 and (membercost < monthlymaintenance/50.0);  

-- Basic string searches
-- How can you produce a list of all facilities with the word 'Tennis' in their name?
select *
from cd.facilities
where name LIKE '%Tennis%';

-- Matching against multiple possible values
-- How can you retrieve the details of facilities with ID 1 and 5? Try to do it without using the OR operator.
select *
from cd.facilities
where facid IN ('1', '5');



