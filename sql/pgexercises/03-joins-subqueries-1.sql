-- pgexercises.com: Joins and Subqueries 
-- Completed: 2026-12-10

-- Retrieve the start times of members' bookings
-- How can you produce a list of the start times for bookings by members named 'David Farrell'?
select starttime
from cd.bookings bks
	inner join cd.members mems
		on bks.memid = mems.memid
	where mems.surname LIKE 'Farrell' AND mems.firstname LIKE 'David'
	;

-- Work out the start times of bookings for tennis courts
-- How can you produce a list of the start times for bookings for tennis courts, for the date '2012-09-21'? Return a list of start time and facility name pairings, ordered by the time.
select boo.starttime as start, fac.name
from cd.facilities fac
inner join cd.bookings boo
	on boo.facid = fac.facid
	where 
	fac.name in ('Tennis Court 2','Tennis Court 1')
	and boo.starttime >= '2012-09-21'
	and boo.starttime < '2012-09-22'
;

-- Produce a list of all members who have recommended another member
-- How can you output a list of all members who have recommended another member? Ensure that there are no duplicates in the list, and that results are ordered by (surname, firstname).
select DISTINCT rec.firstname as firstname,
	rec.surname as surname
from cd.members mem
	Inner Join cd.members rec
	on rec.memid=mem.recommendedby
Order by surname, firstname
;

-- Produce a list of all members, along with their recommender
-- How can you output a list of all members, including the individual who recommended them (if any)? Ensure that results are ordered by (surname, firstname).
select 
	mem.firstname as memfirst,
	mem.surname as memsur,
	rec.firstname as recfirst,
	rec.surname as recsur
from cd.members mem
	left outer Join cd.members rec
	on rec.memid=mem.recommendedby
Order by memsur, memfirst
;



