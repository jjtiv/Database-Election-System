-- B.1 List the name, city, and email (any single email suffices) of all folks.
select CONCAT(f.first_name, ' ', COALESCE(f.nickname, ''), ' ', f.last_name) as name, p.city, MIN(e.email_address) AS email_address
from folks f
join residences r on f.xcord = r.xcord and f.ycord = r.ycord
join places p on r.xcord = p.xcord and r.ycord = p.ycord
join emails e on f.person_id = e.person_id
group by name, p.city;

-- B.2 List the city, state, and the number of residents of each city in Wonderland 
-- (skip cities with no residents) in decreasing order of number of residents.
select p.city, p.state, COUNT(*) as residents
from places p
join residences r on p.xcord = r.xcord and p.ycord = r.ycord
join folks f on r.xcord = f.xcord and r.ycord = f.ycord
group by city, state
order by residents desc;

-- B.3 List each center together with its number of currently registered folks (include
-- states with no inhabited places) in increasing alphabetical order of their zipcode.
select vc.acronym, count(vr.registration_id) as registered_folks, p.state, p.zipcode
from voting_centers vc
left join voting_registry vr on vc.acronym = vr.acronym
left join places p on p.xcord = vc.xcord and p.ycord = vc.ycord
group by vc.acronym
order by p.zipcode asc;

-- B.4 Find the distinct identifiers and names of folks registered at a given voting
-- center within a given time period.
SET @x = "AAAA";
SET @y = "2024-11-22 00:00:00";
SET @z = "2024-11-22 23:59:59";
select f.person_id, CONCAT(f.first_name, ' ', COALESCE(f.nickname, ''), ' ', f.last_name) as name
from folks f
join voting_registry vr on vr.person_id = f.person_id
where vr.date >= @y
and vr.date < @z
and vr.acronym = @x;

-- B.5 Find for a given month, the number of unique registrations at any voting
-- center which is within 5 miles from the center of Megapolis, except for voting
-- centers in a given (exclusion) list of voting centers. 
SET @x = "11";
select vr.date, vr.acronym, count(vr.registration_id) as registrations
from voting_registry vr
join voting_centers vc on vr.acronym = vc.acronym
where @x = extract(month from vr.date)
and (abs((vc.xcord * vc.xcord) + (vc.ycord * vc.ycord)) <= 25 or vr.acronym in ("DDDD", "CCCC"))
group by vr.acronym, vr.date;

-- B.6 Find the most popular voting center(s) (in terms of total number of
-- registrations) in a given time period among those in a given city.
SET @x = "2024-11-22 00:00:00";
SET @y = "2024-11-29 00:00:00";
SET @z = "Leonardtown";

/*
select vc.acronym, count(vr.registration_id) as registrations
from voting_centers vc
join voting_registry vr on vc.acronym = vr.acronym
join places p on vc.xcord = p.xcord and vc.ycord = p.ycord
where p.city = @z
and vr.date between @x and @y
group by vc.acronym
order by registrations desc;
*/

drop view if exists regi_count;
create view regi_count as
select vc.acronym, p.city, vr.date ,count(vr.registration_id) as registrations
from voting_centers vc
join voting_registry vr on vc.acronym = vr.acronym
join places p on vc.xcord = p.xcord and vc.ycord = p.ycord
group by vc.acronym, p.city, vr.date
order by registrations desc;

select rc.acronym, max(rc.registrations) as max_registrations
from regi_count rc
where rc.city = @z
and rc.date between @x and @y
group by rc.acronym;

drop view regi_count;

-- B.7 Find the unique folk that have valid registrations with every voting center on a given state. 


-- B.8
-- B.9
-- B.10