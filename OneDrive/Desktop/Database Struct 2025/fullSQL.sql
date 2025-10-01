-- References: :contentReference[oaicite:0]{index=0}  :contentReference[oaicite:1]{index=1}

-- Q1.2: Show contents of each table in sakila_mini
use sakila_mini; 

-- Q1.2
select * from film;

-- Q1.2
select * from store;

-- Q1.2
select * from staff;

-- Q1.2
select * from customer;

-- Q1.2
select * from rental;

-- Q1.2
select * from payment;

-- Q2.1: Film titles released after 2010 with PG-13
select title from film where rating = "PG-13" and release_year > 2010;

-- Q2.2: Active customers whose last name starts with “S”
select customer_id, last_name, first_name, email from customer where active = "1" and last_name like "S%";

-- Q2.3: Number of customers per store
select store_id as store, count(customer_id) as customer_count from customer group by store_id;

-- Q2.4: Number of rentals handled by each staff_id
select staff_id as staff, count(rental_id) as rental from rental group by staff_id;

-- Q2.5: Total revenue by store_id
select 
	sum(payment.amount) as revenue,
    rental.store_id as store_id
from payment
inner join rental on payment.rental_id = rental.rental_id
group by rental.store_id;

-- Q2.6: Customers who never rented
select
	customer.customer_id, customer.first_name, customer.last_name
from customer
left join rental on customer.customer_id = rental.customer_id
where rental.customer_id is null;

-- Q2.7: Average rental_rate per category
select
	category as catergory,
    avg(rental_rate) as rate
from film
group by category;

-- Q2.8: Films above overall average rental_rate
select
	film_id, title, rental_rate,
    (select avg(rental_rate) from film) as avg_rate
from film
where rental_rate > (select avg(rental_rate) from film);

-- Q2.9: All films with rental rate and length
select 
	film_id, title, rental_rate, length
from film
order by rental_rate desc;

-- Q2.10: All customers from USA
select 
	customer_id, first_name, last_name, city
from customer
where country = "USA";

-- Q2.11: All staff and the store_id they work in
select
	staff_id, first_name, last_name, store_id
from staff;

-- Q2.12: Count of films per language
select
	language as language, count(film_id)
from film
group by language;

-- Q2.13 (extra): Top 5 films by rental count
select
	film.title as title, 
    film.film_id as film_id,
    count(rental.rental_id) as rental_count
from film
inner join rental on film.film_id = rental.film_id
group by film.film_id, film.title
order by rental_count;

-- Q2.14 (extra): Frequent renters with (≥ 1 rentals)
select
	customer.first_name as first,
    customer.last_name as last,
    count(rental.rental_id) as rental_count
from customer
inner join rental on customer.customer_id = rental.customer_id
group by customer.first_name, customer.last_name
having rental_count >= 1;

-- Q3.1: Create view for store revenue + example usage
create or replace view store_revenue as 
select
	rental.store_id as store_id,
    sum(payment.amount) as payment_total
from store
inner join rental on store.store_id = rental.store_id
inner join payment on rental.rental_id = payment.rental_id
group by rental.store_id;

-- Q3.1 example
select * from store_revenue;

-- Q3.2: Create view for film with categories + example usage
create or replace view film_cat as
select
	title, category
from film
group by category, title;

-- Q3.2 example
select * from film_cat;

-- Q3.3: Define a function that calculates late fees + example usage
drop function if exists calculate_late_fee;
DELIMITER $$
CREATE FUNCTION calculate_late_fee(
    rental_date DATETIME,
    return_date DATETIME,
    daily_fee DECIMAL(5,2)
) RETURNS DECIMAL(5,2)
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE days_late INT DEFAULT 0;
    DECLARE late_fee DECIMAL(5,2) DEFAULT 0.00;
    
    -- Calculate days late (assuming 3-day rental period)
    SET days_late = DATEDIFF(return_date, rental_date) - 3;
    
    -- Calculate late fee only if returned late
    IF days_late > 0 THEN
        SET late_fee = days_late * daily_fee;
    END IF;
    
    RETURN late_fee;
END$$
DELIMITER ;

-- Q3.3 example
select
	r.rental_id,
    r.rental_date,
    r.return_date,
    f.rental_duration,
    calculate_late_fee(r.rental_date, r.return_date, 1.50) as late_fee
from rental r
inner join film f on r.film_id = f.film_id
where r.return_date is not null;

-- Q3.4: Define a procedure that lists rentals per each customer + example call
drop procedure if exists getCustomerRentals;
delimiter $$
create procedure getCustomerRentals(in customer_id_param int)
begin
	select
		customer.customer_id,
        customer.first_name,
        customer.last_name,
        count(rental.rental_id) as total_rentals
	from customer
    left join rental on customer.customer_id = rental.customer_id
    group by customer.customer_id, customer.first_name, customer.last_name
    order by total_rentals desc;
end $$
delimiter ;

-- Q3.4 example call
call getCustomerRentals(5);

-- Q3.5 (extra): Trigger to ensure return_date is never before rental_date
drop trigger if exists trg_rental_return_date_check;
delimiter $$
create trigger trg_rental_return_date_check
before insert on rental
for each row
begin
	if new.return_date is not null and new.return_date < new.rental_date then
		signal sqlstate '45000'
			set message_text = "Return Date cannot be before rental date";
	end if;
end $$
delimiter ;

-- Q3.6 (extra): Function that returns total payments given a customer_id + example usage
drop function if exists GetCustomerTotalPayments;
delimiter $$
create function GetCustomerTotalPayments(customer_id_param int)
returns decimal(8,2)
reads sql data
deterministic
begin
	declare total_payments decimal(8,2) default 0.00;
    select coalesce(sum(p.amount), 00) into total_payments
    from payment p 
    inner join rental r on p.rental_id = r.rental_id
    where r.customer_id = customer_id_param;
	return total_payments;
end $$
delimiter ;

-- Q3.6 example
select
	customer_id,
    first_name,
    last_name,
    GetCustomerTotalPayments(customer_id) as total_payments
from customer
order by total_payments desc;

-- Q4.1: Create your own database tables based on your E-R diagram (Report 1)
# Report 2 pt 2
use report2;

-- Q4.1 cleanup
DROP TABLE IF EXISTS friendship;
DROP TABLE IF EXISTS likes;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS post;
DROP TABLE IF EXISTS users;

-- Q4.1 create tables
CREATE TABLE users (
	user_id int,
    username varchar(255),
    email varchar(255) unique,
    primary key (user_id)
);

CREATE TABLE post (
	post_id int,
    user_id int,
    content varchar(255),
    post_date datetime,
    primary key (post_id),
    foreign key (user_id) references users(user_id)
);

CREATE TABLE comments (
	comment_id int,
    post_id int,
    user_id int,
    content varchar(255),
    primary key (comment_id),
    foreign key (post_id) references post(post_id),
    foreign key (user_id) references users(user_id)
);

CREATE TABLE likes (
	like_id int,
    post_id int,
    user_id int,
    primary key (like_id),
    foreign key (post_id) references post(post_id),
    foreign key (user_id) references users(user_id)
);

CREATE TABLE friendship (
	user_id1 int,
    user_id2 int,
    friend_status bool,
    foreign key (user_id1) references users(user_id),
    foreign key (user_id2) references users(user_id)
);

-- Q5.1: Materialize tables (insert tuples)
# Report 2 pt 2
use report2;

-- Q5.1 users
-- Insert sample data into users table (ignore duplicates)
INSERT IGNORE INTO users (user_id, username, email) VALUES
(1, 'john_doe', 'john@email.com'),
(2, 'jane_smith', 'jane@email.com'),
(3, 'bob_wilson', 'bob@email.com'),
(4, 'alice_brown', 'alice@email.com'),
(5, 'charlie_davis', 'charlie@email.com'),
(6, 'diana_miller', 'diana@email.com'),
(7, 'eve_jones', 'eve@email.com'),
(8, 'frank_taylor', 'frank@email.com'),
(9, 'grace_lee', 'grace@email.com'),
(10, 'henry_garcia', 'henry@email.com');

-- Q5.1 posts
insert ignore into post (post_id, user_id, content, post_date) values
(1, 1, 'Just had an amazing day at the beach!', '2024-01-15 10:30:00'),
(2, 2, 'Working on a new project, excited about the results!', '2024-01-15 14:20:00'),
(3, 3, 'Coffee and coding - perfect combination', '2024-01-16 09:15:00'),
(4, 1, 'Beautiful sunset today', '2024-01-16 18:45:00'),
(5, 4, 'Just finished reading an amazing book', '2024-01-17 20:30:00'),
(6, 5, 'Weekend plans: hiking and relaxation', '2024-01-17 16:00:00'),
(7, 2, 'New recipe turned out great!', '2024-01-18 19:15:00'),
(8, 6, 'Learning a new programming language', '2024-01-18 11:30:00'),
(9, 3, 'Movie night with friends', '2024-01-19 21:00:00'),
(10, 7, 'Gym session completed successfully', '2024-01-19 17:45:00');

-- Q5.1 likes
insert ignore into likes (like_id, post_id, user_id) values
(1, 1, 2), (2, 1, 3), (3, 1, 4),
(4, 2, 1), (5, 2, 5), (6, 2, 6),
(7, 3, 1), (8, 3, 2), (9, 3, 7),
(10, 4, 2), (11, 4, 3), (12, 4, 5),
(13, 5, 1), (14, 5, 2), (15, 5, 3);

-- Q5.1 friendships
insert ignore into friendship (user_id1, user_id2, friend_status) values
(1, 2, 1), (1, 3, 0), (1, 4, 0),
(2, 3, 1), (2, 5, 1), (2, 6, 1),
(3, 4, 1), (3, 7, 1), (3, 8, 1),
(4, 5, 1), (4, 9, 0), (4, 10, 1),
(5, 6, 1), (5, 7, 1), (5, 8, 1);

-- Q5.1 comments
insert ignore into comments (comment_id, post_id, user_id, content) values
(1, 1, 2, 'Sounds amazing! I love the beach too'),
(2, 1, 3, 'Wish I could join you next time'),
(3, 2, 1, 'Good luck with your project!'),
(4, 2, 4, 'What kind of project is it?'),
(5, 3, 5, 'Coffee and coding is the best combo'),
(6, 4, 2, 'Beautiful photo!'),
(7, 5, 6, 'What book did you read?'),
(8, 6, 3, 'Have fun hiking!'),
(9, 7, 1, 'Share the recipe please!'),
(10, 8, 7, 'Which language are you learning?');

-- Q5.2.I.1: FROM with more than one table — posts with author username
select p.post_id, p.content, u.username as author
from post p, users u
where p.user_id = u.user_id;

-- Q5.2.I.2: FROM with more than one table — likes with liker and post content
select l.like_id, u.username as liker, p.content as post_content
from likes l, users u, post p
where l.user_id = u.user_id and l.post_id = p.post_id;

-- Q5.2.II.1: WITH temporary table — posts with usernames
with all_users as (
	select user_id, username from users
)
select p.post_id, p.content, au.username
from post p, all_users au
where p.user_id = au.user_id;

-- Q5.2.II.2: WITH temporary table — likes with usernames
with user_names as (
	select user_id, username from users
)
select l.like_id, un.username
from likes l, user_names un
where l.user_id = un.user_id;

-- Q5.2.III.1: Aggregate + GROUP BY — post count per user
select u.username, count(p.post_id) as post_count
from users u, post p
where u.user_id = p.user_id
group by u.user_id, u.username;

-- Q5.2.III.2: Aggregate + GROUP BY — like count per post
select p.post_id, p.content, count(l.like_id) as like_count
from post p, likes l
where p.post_id = l.post_id
group by p.post_id, p.content;

-- Q5.2.IV.1: SUBQUERY — posts by users who have at least one friend
select p.post_id, p.content, u.username
from post p, users u
where p.user_id = u.user_id
and u.user_id in (
	select user_id1 from friendship
    );

-- Q5.2.IV.2: SUBQUERY — posts that have received at least one like
select p.post_id, p.content, u.username
from post p, users u
where p.user_id = u.user_id
and p.post_id in (
	select post_id from likes
    );

-- Q5.3.1: Update with condition — change email for user 1 + show results
update users
set email = 'john.doe@newemail.com'
where user_id = 1;
select * from users;

-- Q5.3.2: Update with condition — change pending friendships to rejected for user 1 + show results
update friendship
set friend_status = 0
where user_id1 = 1 and friend_status = 1;
select * from friendship;

-- Q5.4.1: Count how many users are in the database
select count(*) as total_users
from users;

-- Q5.4.2: Count how many posts are in the database
select count(*) as total_posts
from post;

-- Q5.4.3: Display all posts with content and dates, most recent first
select content, post_date
from post
order by post_date desc;

-- Q5.4.4: Display all accepted friendships (status = 1)
select user_id1, user_id2
from friendship
where friend_status = 1;

-- Q5.4.5: (as written) Additional query block
select user_id1, user_id2
from friendship
where friend_status = 1; select post_id, content, post_date
from post
where user_id = 1;

-- Q5.4.6: Display all likes for post ID 1
select like_id, user_id
from likes
where post_id = 1;

-- Q5.5.I (extra): Use OUTER JOIN
select u.username, p.content, p.post_date
from users u
left outer join post p on u.user_id = p.user_id;

-- Q5.5.II (extra): Create a view and use it
create or replace view post_summary as
select
	p.post_id,
    p.content,
    p.post_date,
    u.username as author,
    count(l.like_id) as like_count
from post p
left join users u on p.user_id = u.user_id
left join likes l on p.post_id = l.post_id
group by p.post_id, p.content, p.post_date, u.username;

-- Q5.5.II example usage
select post_id, content, author, like_count
from post_summary
where like_count > 2;

-- Q5.5.III (extra): Use CHECK in a table
DROP TABLE IF EXISTS users_with_checks;

-- Q5.5.III create table with CHECK constraints
CREATE TABLE users_with_checks (
    user_id int PRIMARY KEY,
    username varchar(255) CHECK (LENGTH(username) >= 3),
    email varchar(255) UNIQUE CHECK (email LIKE '%@%.%'),
    age int CHECK (age >= 13 AND age <= 120),
    status varchar(20) CHECK (status IN ('active', 'inactive', 'banned'))
);

-- Q5.5.III example that should pass
INSERT INTO users_with_checks (user_id, username, email, age, status) 
VALUES (1, 'john_doe', 'john@email.com', 25, 'active');

-- Q5.5.III example that should fail
INSERT INTO users_with_checks (user_id, username, email, age, status) 
VALUES (2, 'ab', 'invalid-email', 5, 'invalid_status');
