-- 데이터베이스 생성하기 - users

create database test_db;

use test_db;

create table `users` (
`id` bigint unsigned not null auto_increment primary key,
`email` varchar(200) not null unique,
`password` varchar(100) not null,
`username` varchar(50) not null,
`role` enum('ADMIN', 'MANAGER', 'USER') default 'USER',
`active` tinyint not null default 1,
`deleted` tinyint not null default 0,
`created_at` datetime not null default current_timestamp(),
`updated_at` datetime not null default current_timestamp() on update current_timestamp()
);

alter table `users`
modify column `active` tinyint(1) not null default 1,
modify column `deleted` tinyint(1) not null default 0;

select * from users;

update `users`
set `password`='5678'
where id=3;

/*
id: auto increment, primary key
title: 문자열
todo: 문자열
category: 문자열
done: tinyint(1) 0
deleted: tinyint(1)
created_at: datetime
updated_at: datetime
*/

create table `todos`(
`id` bigint unsigned not null auto_increment primary key,
`title` varchar(100) not null,
`todo` varchar(200) not null,
`category` varchar(50) not null,
`deleted` tinyint(1) default 0,
`created_at` datetime not null default current_timestamp(),
`updated_at` datetime not null default current_timestamp() on update current_timestamp()
);

alter table `todos`
add column `done` tinyint(1) default 0;


select * from todos;

describe todos;

alter table `todos`
add column `user_id` bigint unsigned not null;

alter table `todos`
add constraint `fk_user_id` foreign key (`user_id`) references `users`(`id`);

select u.username 사용자명, 
title as 타이틀, 
todo, 
category, 
done as 완료, 
t.created_at as 작성일
from todos as t
join `users` as u on u.id = t.user_id
where t.user_id = 1
order by t.created_at desc;


select * from todos;


