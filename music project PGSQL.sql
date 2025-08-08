
-- Q:1 who is the senior most employee based on job titile ?

select * from employee
ORDER by levels desc
LIMIT 1

-- Q:2 WHICH COUNTRIES HAVE THE MOST INVOICES?

SELECT COUNT(*), BILLING_COUNTRY 
FROM invoice
GROUP BY BILLING_COUNTRY 
ORDER BY COUNT DESC

-- Q:3 what are top 3 values of total invoice ?

select total from invoice 
order by total desc
limit 3

--Q :4 Which city has the best customers? We would like to throw a promotional Music Festival
-- in the city we made the most money. 
-- Write a query that returns one city that has the highest sum of invoice totals. 
-- Return both the city name & sum of all invoice totals

select sum(total) as invoice_total , billing_city
from invoice
group by billing_city
order by invoice_total desc

-- Q:5 who is the best customer ? the customer who has spent the most money will be declared
-- the best customer . write query that returns the person who has spent the most money.

select customer.customer_id, customer.first_name, customer.last_name, sum(invoice.total) as total
from customer 
join invoice on customer.customer_id = invoice.customer_id
group by customer.customer_id
order by total desc
limit 1
-- Q6: write a query to return to email, first name , last name , genre of all rock music listeners. return
-- your list ordered alphabtically by email starting with A.

select distinct  email, first_name, last_name
from customer
join invoice on customer.customer_id = invoice.customer_id
join invoice_line on invoice.invoice_id = invoice_line.invoice_id
where track_id in(
      select track_id from track
      join genre on track.genre_id = genre.genre_id
      where genre.name like 'Rock'
)
order by email;

-- Q:7 lets invite the artist who have written the most rock music in our dataset. write a query that returns 
-- the name and total track count of the top 10 rock bands .

select artist.artist_id , artist.name, count (artist.artist_id) as num_of_songs 
from track
join album on album.album_id = track.album_id
join artist on artist.artist_id = album.artist_id
join genre on genre.genre_id = track.genre_id
where genre.name like 'Rock'
group by artist.artist_id 
order by num_of_songs desc 
limit 10;

-- Q:8 return all the track name that have a song length longer than the average song length . return the name 
-- and milliseconds for each track . order by the song length with the longest songs listed first.

select name, milliseconds
 from track 
 where milliseconds > (
       select avg(milliseconds) as avg_track_length
	   from track)
order by milliseconds desc 	   

-- Q:9 find ho much artist spent by each customer on artist?write a query to return customer name , artist
-- name  and total spent .

WITH best_selling_artist as (
      select artist.artist_id as artist_id , artist.name as artist_name ,
      sum(invoice_line.unit_price*invoice_line.quantity)  as total_sales
      from invoice_line 
      join track on track.track_id = invoice_line.track_id
      join album on album.album_id = track.album_id
      join artist on artist.artist_id = album.artist_id 
      group by 1 
      order  by 3 desc
      limit 1
)

 select c.customer_id,c.first_name, c.last_name, bsa.artist_name,sum(il.unit_price*il.quantity)
 as amount_spent
 from invoice i
 join customer c on c.customer_id = i.customer_id
 join invoice_line il on il.invoice_id = i.invoice_id
 join track t on t.track_id = il.track_id
 join album alb on alb.album_id = t.album_id
 join best_selling_artist bsa on bsa.artist_id = alb.artist_id 
 group by 1,2,3,4
 order by 5 desc
	 
 -- Q: 10 we want to find out most popular genre for each country.we determind the most popular genre
 -- as the genre with highest amount of purchasse. write a query that returns each country along with the
 -- top genre. for countries where the maximum number of purchase is shared returns all genres.


 WITH RECURSIVE 
      sales_per_country as(
          select count (*) purchase_per_genre,customer.country,genre.name,genre.genre_id
		  from invoice_line
		  join invoice on invoice.invoice_id = invoice_line.invoice_id
		  join customer on customer.customer_id =invoice.customer_id
		  join track on track.track_id = invoice_line.track_id
		  join genre on genre.genre_id =  track.genre_id
		  group by 2,3,4
		  order by 2
	  ),
	   max_genre_per_country as (select max(purchase_per_genre) as max_genre_num,country
	   from sales_per_country
	   group by 2
	   order by 2)
select sales_per_country.*
from sales_per_country
join max_genre_per_country on sales_per_country.country = max_genre_per_country.country
where sales_per_country.purchase_per_genre = max_genre_per_country.max_genre_num

		--- Q: 11 write a query that determine the customer that has spent the most music for each country . 
		--- write a query that returns the country along with the top customer and how much they spent. for
		--- countries where the top amount spent is shared , provide all customer who spent this amount.

WITH RECURSIVE 
       customer_with_country as(
           select customer.customer_id, first_name, last_name,billing_country,sum(total) as total_spending
		   from invoice
		   join customer on customer.customer_id = invoice.customer_id
		   group by 1,2,3,4
		   order by 1,5 desc
	   ),
	    country_max_spending as(
              select billing_country, max(total_spending) as max_spending
			  from customer_with_country
			  group by billing_country)

SELECT  cc.billing_country, cc.total_spending, cc.first_name, cc.last_name, cc.customer_id 
from customer_with_country cc
join country_max_spending ms on cc.billing_country = ms.billing_country
where cc.total_spending = ms.max_spending
order by 1;

-- SOLVE QUERY BY CTE METHOD

with customer_with_country as (
        select customer.customer_id, first_name,last_name, billing_country, sum(total) as total_spending,
		ROW_NUMBER () OVER(PARTITION BY billing_country  ORDER BY SUM (TOTAL) DESC) AS ROWNO 
		from invoice
		join customer on customer.customer_id = invoice.customer_id
		group by 1,2,3,4
		order by 4 asc, 5 desc)
select * from 	customer_with_country where ROWNO <= 1	
		