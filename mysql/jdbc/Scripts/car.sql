use jdbc;

drop table tbl_cars ;
create table tbl_cars(
	id bigint unsigned auto_increment primary key,
	car_brand varchar(255) not null,
	car_model varchar(255) not null,
	car_price bigint unsigned default 0,
	car_date date,
	car_status enum('disable', 'enable') default 'enable',
  	created_datatime datetime default current_timestamp(),
	updated_datatime datetime default current_timestamp()
);


drop table tbl_register ;
create table tbl_register(
	id bigint unsigned auto_increment primary key,
	car_id bigint unsigned not null,
	register_status enum('disable', 'enable') default 'enable',
  	created_datatime datetime default current_timestamp(),
	updated_datatime datetime default current_timestamp(),
	constraint fk_register_cars foreign key(car_id)
   	references tbl_cars(id)
);
