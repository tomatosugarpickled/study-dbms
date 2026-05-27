use jdbc;

drop table tbl_books;
create table tbl_books(
	id Bigint unsigned auto_increment primary key,
	book_title varchar(255) not null,
	book_author varchar(255) not null,
	book_price int not null,
	book_stock int not null,
	book_status enum('disable', 'enable') default 'enable',
	book_type enum('과학', '소설', '철학', '인문학') default '인문학'
);

drop table tbl_rent;
create table tbl_rent(
	id Bigint unsigned auto_increment primary key,
	rent_renter varchar(255) not null,
	rent_rent_date datetime default current_timestamp(),
	rent_return_date date,
	book_id bigint unsigned not null,
	constraint fk_rent_books foreign key(book_id)
   	references tbl_books(id)
);

