# Report 2 pt 2
use report2;


DROP TABLE IF EXISTS friendship;
DROP TABLE IF EXISTS likes;
DROP TABLE IF EXISTS comments;
DROP TABLE IF EXISTS post;
DROP TABLE IF EXISTS users;

-- Create tables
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
    
    
    
    
select * from friendship;