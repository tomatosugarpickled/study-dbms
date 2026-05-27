

create table tbl_company(
   id bigint unsigned auto_increment primary key,
   company_name varchar(255) not null,
   company_address varchar(255) not null,
   company_address_detail varchar(255) not null,
   company_tel varchar(255) not null,
   company_type enum('스타트업', '중소기업', '중견기업', '대기업') default '스타트업',
   company_status enum('disable', 'enable') default 'enable',
   created_datatime datetime default current_timestamp(),
	updated_datatime datetime default current_timestamp()
);


