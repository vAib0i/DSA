# Write your MySQL query statement below
select request_at as Day,
round(
    (count(case when t.status like 'cancelled_by_%' then 1 end))
    /(count(*))
    ,2)
    as 'Cancellation Rate'
from Trips t
join Users c
on t.client_id=c.users_id
join Users d
on t.driver_id= d.users_id
where c.banned='No'
and d.banned='No'and
t.request_at between "2013-10-01" and "2013-10-03"
group by t.request_at