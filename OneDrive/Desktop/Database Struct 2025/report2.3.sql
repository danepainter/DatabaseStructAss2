# Report 2 pt 2
use report2;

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


insert ignore into likes (like_id, post_id, user_id) values
(1, 1, 2), (2, 1, 3), (3, 1, 4),
(4, 2, 1), (5, 2, 5), (6, 2, 6),
(7, 3, 1), (8, 3, 2), (9, 3, 7),
(10, 4, 2), (11, 4, 3), (12, 4, 5),
(13, 5, 1), (14, 5, 2), (15, 5, 3);

insert ignore into friendship (user_id1, user_id2, friend_status) values
(1, 2, 1), (1, 3, 0), (1, 4, 0),
(2, 3, 1), (2, 5, 1), (2, 6, 1),
(3, 4, 1), (3, 7, 1), (3, 8, 1),
(4, 5, 1), (4, 9, 0), (4, 10, 1),
(5, 6, 1), (5, 7, 1), (5, 8, 1);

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



-- show tables;
/*-- Display table contents
SELECT 'USERS TABLE' as table_name;
SELECT * FROM users;

SELECT 'POST TABLE' as table_name;
SELECT * FROM post;

SELECT 'COMMENTS TABLE' as table_name;
SELECT * FROM comments;

SELECT 'LIKES TABLE' as table_name;
SELECT * FROM likes;

SELECT 'FRIENDSHIP TABLE' as table_name;
SELECT * FROM friendship; */
-- Drop existing table if it exists
DROP TABLE IF EXISTS users_with_checks;

-- Create table with CHECK constraints
CREATE TABLE users_with_checks (
    user_id int PRIMARY KEY,
    username varchar(255) CHECK (LENGTH(username) >= 3),
    email varchar(255) UNIQUE CHECK (email LIKE '%@%.%'),
    age int CHECK (age >= 13 AND age <= 120),
    status varchar(20) CHECK (status IN ('active', 'inactive', 'banned'))
);
INSERT INTO users_with_checks (user_id, username, email, age, status) 
VALUES (2, 'ab', 'invalid-email', 5, 'invalid_status');