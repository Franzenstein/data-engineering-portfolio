-- pgexercises.com: Joins and Subqueries 
-- Completed: 2026-12-

-- Produce a list of all members who have used a tennis court
-- How can you produce a list of all members who have used a tennis court? Include in your output the name of the court, and the name of the member formatted as a single column. Ensure no duplicate data, and order by the member name followed by the facility name.
select 
	DISTINCT CONCAT(firstname, ' ', surname) AS member,
	fac.name AS facility
from cd.members mem
join cd.bookings boo
	on mem.memid = boo.memid
join cd.facilities fac
	on fac.facid = boo.facid
where fac.name LIKE 'Tennis Court%'	
;

-- Produce a list of costly bookings
-- How can you produce a list of bookings on the day of 2012-09-14 which will cost the member (or guest) more than $30? Remember that guests have different costs to members (the listed costs are per half-hour 'slot'), and the guest user is always ID 0. Include in your output the name of the facility, the name of the member formatted as a single column, and the cost. Order by descending cost, and do not use any subqueries.
select CONCAT(firstname, ' ', surname) AS member,
	fac.name AS facility,
	case 
		when mem.memid = 0 then
			boo.slots*fac.guestcost
		else
			boo.slots*fac.membercost
	end as cost
from cd.members mem
join cd.bookings boo
	on mem.memid = boo.memid
join cd.facilities fac
	on fac.facid = boo.facid
where 
	boo.starttime >= '2012-09-14'
	and boo.starttime < '2012-09-15'
	and((mem.memid = 0 and boo.slots*fac.guestcost > 30) 
		or (mem.memid != 0 and boo.slots*fac.membercost > 30))
order by cost DESC
	;

-- Produce a list of all members, along with their recommender, using no joins.
-- How can you output a list of all members, including the individual who recommended them (if any), without using any joins? Ensure that there are no duplicates in the list, and that each firstname + surname pairing is formatted as a column and ordered.
select distinct CONCAT(firstname, ' ', surname) AS member,
	(select CONCAT(firstname, ' ', surname) as recommender
	 from cd.members rec
	 where rec.memid = mem.recommendedby)
from cd.members mem
order by member asc
;

-- Produce a list of costly bookings, using a subquery

