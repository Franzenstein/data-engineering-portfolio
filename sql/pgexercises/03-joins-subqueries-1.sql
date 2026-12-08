-- pgexercises.com: Joins and Subqueries 
-- Completed: 2026-12-

-- Retrieve the start times of members' bookings
-- How can you produce a list of the start times for bookings by members named 'David Farrell'?
select starttime
from cd.bookings bks
	inner join cd.members mems
		on bks.memid = mems.memid
	where mems.surname LIKE 'Farrell' AND mems.firstname LIKE 'David'
	;

