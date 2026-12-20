# Write your MySQL query statement below
(SELECT u.name AS results
FROM Users u
JOIN MovieRating r
ON u.user_id=r.user_id
group by u.user_id, u.name
order by count(r.movie_id) desc, u.name asc
limit 1)
Union all
(select m.title as results
FROM Movies m
JOIN MovieRating r
on m.movie_id=r.movie_id
where r.created_at>='2020-02-01'
and r.created_at<'2020-03-01'
group by m.movie_id, m.title
order by avg(r.rating) desc, m.title
limit 1
)