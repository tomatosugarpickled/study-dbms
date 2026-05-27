create database ddl;
use ddl;

/*
 * 회원 테이블
 * 
 * 회원 번호
 * 회원 이메일
 * 회원 비밀번호
 * 회원 나이
 * 
 * */

create table tbl_member(
	id bigint primary key,
	member_email varchar(255),
	member_password varchar(255),
	member_age int
);

/*
 * 동물원 테이블
 * 
 * 고유 번호
 * 동물원 이름
 * 동물원 주소
 * 동물원 상세 주소
 * 동물 최대 수용치
 * */

create table tbl_zoo(
	id bigint primary key,
	zoo_name varchar(255),
	zoo_address varchar(255),
	zoo_Detailed_address varchar(255),
	zoo_Maximum int
);


/*
 * 
 * 동물 테이블
 * 
 * 고유 번호
 * 동물 이름
 * 동물 종류
 * 동물 나이
 * 동물 키
 * 동물 몸무게
 * 
 * */

create table tbl_animal(
   id bigint primary key,
   animal_name varchar(255) not null,
   animal_type varchar(255) not null,
   animal_age int default 0,
   animal_height decimal(3, 2) check(animal_height > 0),
   animal_weight decimal(3, 2) check(animal_weight > 0),
   zoo_id bigint not null,
   constraint fk_animal_zoo foreign key(zoo_id)
   references tbl_zoo(id)
);

/*
 * 회사
 * 번호
 * 회사 이름
 * 회사 주소
 * */

create table tbl_company(
	id bigint primary key,
	company_name varchar(255) not null,
	company_address varchar(255) not null
	);

/*
 * 직원
 * 번호
 * 이름
 * */
create table tbl_employee(
	id bigint primary key,
	employee_name varchar(255) not null,
	company_id bigint not null, 
	constraint fk_employee_company foreign key(company_id)
   	references tbl_company(id)
	);
	



/*
 * 1. 요구사항 분석
 *     꽃 테이블과 화분 테이블 2개가 필요하고,
 *     꽃을 구매할 때 화분도 같이 구매합니다.
 *     꽃은 이름과 색상, 가격이 있고
 *     화분은 제품번호, 색상, 모양이 있습니다.
 *     화분은 모든 꽃을 담을 수 없고 정해진 꽃을 담아야 합니다.

 * 2. 개념적 설계
 *		꽃		화분
 *		이름		제품번호
 *		색상		색상
 *		가격		모양
 *
 *3. 논리적 설계
 *		꽃		화분
 *------------------------
 *		이름P		제품번호P
 *------------------------
 *		색상	NN	색상 NN
 *		가격	NN	모양 NN
 *				정해진 꽃 이름 F
 *
 *
 *4. 물리적 설계
 *	tbl_flower
 *--------------------------
 *flower_name varchar(255) primarykey
 *-----------------------------
 *flower_color varchar(255) not null
 *flower_price bigint unsigned not null
 *
 *
 *	tbl_pot 
 *---------------------------------
 *pot_id bigint unsigned primary
 *------------------------------
 *pot_color varchar(255) not null
 *pot_shape varchar(255) not null
 *flower_name varchar(255) not null
 *constraint fk_pot_flower foreign key(flower_name)
   	references tbl_flower(name)
 *
 *  */

/*create table tbl_flower(
   id bigint unsigned primary key,
   flower_name varchar(255) not null,
   flower_color varchar(255) not null,
   flower_price int default 0
);

create table tbl_pot(
   id bigint unsigned primary key,
   pot_color varchar(255) not null,
   pot_shape varchar(255) not null,
   flower_id bigint unsigned not null,
   constraint fk_pot_flower foreign key(flower_id)
   references tbl_flower(id)
);*/


create table tbl_flower(
   id bigint unsigned primary key,
   flower_name varchar(255) not null,
   flower_color varchar(255) not null,
   flower_price int default 0
);

create table tbl_pot(
   id bigint unsigned primary key,
   pot_color varchar(255) not null,
   pot_shape varchar(255) not null
);

create table tbl_flower_pot(
   id bigint unsigned primary key,
   flower_id bigint unsigned not null,
   pot_id bigint unsigned not null,
   constraint fk_flower_pot_flower foreign key(flower_id)
   references tbl_flower(id),
   constraint fk_flower_pot_pot foreign key(pot_id)
   references tbl_pot(id)
);

/*
 * 1. 요구사항 분석
 *    안녕하세요, 동물병원을 곧 개원하는 원장입니다.
 *    동물은 보호자랑 항상 같이 옵니다. 가끔 보호소에서 오는 동물도 있습니다.
 *    보호자가 여러 마리의 동물을 데리고 올 수 있습니다.
 *    보호자는 이름, 나이, 전화번호, 주소 정보를 알려줘야 하고
 *    동물은 병명, 이름, 나이, 몸무게 정보가 필요합니다.
 * 
 * 
 * 2. 개념적 설계
 * 
 * 	 보호자	동물		동물병원	
 * 	회원번호	동물번호	병원번호	
 * 	이름		병명		
 * 	나이		이름		
 * 	전화번호  나이
 * 	주소		몸무게
 * 
 * 3. 논리적 설계
 * 
 * 		보호자		동물
 * ------------------------
 * 		회원번호P		동물번호P
 * -----------------------
 * 		이름	NN			이름 NN
 * 		나이	NN			나이 NN
 * 		전화번호 U NN		병명 NN
 * 		주소	NN			몸무게 NN
 * 
 * 
 * 
 *  4. 물리적 설계
    tbl_owner
    -------------------------
    id bigint unsigned primary key
    ------------------------- 		
    owner_name varchar(255) not null
	owner_age int
	owner_phone varchar(255) not null
	owner_address varchar(255) not null
	owner_address_detail varchar(255) not null
	

 	tbl_pet
    -------------------------
    id bigint unsigned primary key
    ------------------------- 		
    pet_ill_name varchar(255) not null
    pet_name varchar(255) not null
    pet_age int
    pet_weight decimal(3, 2) not null
    owner_id bigint unsigned
    constraint fk_pet_owner foreign key(owner_id)
    references tbl_owner(id)
	    
 */


create table tbl_owner(
   id bigint unsigned primary key,
   owner_name varchar(255) not null,
   owner_age int,
   owner_phone varchar(255) not null,
   owner_address varchar(255) not null,
   owner_address_detail varchar(255) not null
);

create table tbl_pet(
   id bigint unsigned primary key,
   pet_ill_name varchar(255) not null,
   pet_name varchar(255) not null,
   pet_age int,
   pet_weight decimal(3, 2) not null,
   owner_id bigint unsigned,
   constraint fk_pet_owner foreign key(owner_id)
   references tbl_owner(id)
);

/*
1. 요구 사항
    커뮤니티 게시판을 만들고 싶어요.
    게시판에는 게시글 제목과 게시글 내용, 작성한 시간, 작성자가 있고,
    게시글에는 댓글이 있어서 댓글 내용들이 나와야 해요.
    작성자는 번호, 이메일, 이름이 있다.
    댓글에도 작성자가 필요해요.
    
    목적 커뮤니티 게시판
    게시판
    게시글은 글제목,내용, 시간, 작성자, 댓글 
    댓글 -> 내용, 작성자
    작성자 -> 번호 , 이메일, 이름
    
    
    2. 
    개념적 설계
    
 게시판   	게시글1	작성자N	댓글N
  id	  	id		id		num
    		title	이메일	coment detail
    		detail	이름		작성자
    		time
    		작성자
    		댓글
    		
    3. 논리적 설계		
게시판	    게시글1	게시글작성자N 	댓글N 
------	    ----------------------
idP	  		  idP		idP		numP
	  	  -------------------
	  		  title 	이메일	comment detail f
	  		  detail	이름		댓글 작성자
	    	time 
	    	게시글작성자 
	    	댓글내용
    
    4. 물리적 설계
    tbl_notice_board
    -------------------------
    id bigint unsigned primary key
    ------------------------- 		
    notice_board 게시판
    
*/

create table tbl_notice_board(
	id bigint unsigned primary key
);

create table tbl_author(
	id bigint unsigned primary key,
	author_email varchar(255) not null,
	author_name varchar(255) not null
);


create table tbl_post(
	id bigint unsigned primary key,
	post_title varchar(255) not null,
	post_content varchar(255), /*text 사용하기*/
	post_time datetime default current_timestamp(),
	author_id bigint unsigned not null,
	constraint fk_post_author foreign key(author_id)
   references tbl_author(id)
);

create table tbl_comment(
	id bigint unsigned primary key,
	comment_content varchar(255) not null, /*text 사용하기*/
	post_id bigint unsigned not null,
	author_id bigint unsigned,
	constraint fk_comment_post foreign key(post_id)
   references tbl_post(id),
	constraint fk_comment_author foreign key(author_id)
   references tbl_author(id)
);

/*
   1. 요구 사항
       마이페이지에서 회원 프로필을 구현하고 싶습니다.
       회원당 프로필을 여러 개 설정할 수 있고,
       대표 이미지로 선택된 프로필만 화면에 보여주고 싶습니다.
       - 회원, 프로필사진파일, 대표이미지
       회원1	 : 프로필사진 N
       파일N : 프로필사진 1
       파일N : 회원1
       
       
       *파일 테이블
       *경로
       *이름
       *크기
       *
       *
       *2. 개념적 설계
       *
       *	회원			프로필사진		파일
       *	id			id			id
       *	이메일		경로			경로
       *	비번			이름			이름
       *	대표이미지		크기			크기
       *				회원f			프로필사진f
       *							회원f
       *3. 논리적 설계
       *	회원			프로필사진		파일
       *--------------------------------------
       *	id	p		id	p		id p
       *-------------------------------------
       *	이메일UNN		경로NN		경로NN
       *	비번	NN		이름NN		이름NN
       *				크기NN		크기NN
       *							프로필사진f
       *				회원idf		회원f
       *
       *4. 물리적 설계
       *
       *	tbl_member
       *--------------------------------
       *id : bigint unsigned primary key
       *-------------------------------
       *member_email : varchar(255) unique not null
       *member_password : varchar(255 not null
       *
       *	tbl_profile
       *--------------------------------
       *id : bigint unsigned primary key
       *-------------------------------
       *profile_channel  varchar(255) unique not null
       *profile_name  varchar(255) unique not null
       *profile_size  varchar(255) not null
       *member_id  bigint unsigned primary key
*/



create table tbl_member(
   id bigint unsigned primary key,
   member_email varchar(255) unique not null,
   member_name varchar(255) default '익명'
);

create table tbl_file(
   id bigint unsigned primary key,
   file_path varchar(255) not null,
   file_name varchar(255) not null,
   file_size varchar(255) not null
);

create table tbl_member_file(
   id bigint unsigned primary key,
   member_id bigint unsigned not null,
   member_file_check enum('selected', 'none') default 'selected',
   constraint fk_member_file_file foreign key(id)
   references tbl_file(id),
   constraint fk_member_file_member foreign key(member_id)
   references tbl_member(id)
);

/*
1. 요구 사항
    회원들끼리 좋아요를 누를 수 있습니다.
    좋아요를 *받은* 사람과 *준* 사람 둘 다 저장해야 한다.
    
    	
    2. 개념적 설계
    회원		좋아요
    id		id
    이메일	주는사람
    비밀번호	받는사람
    
    3. 논리적 설계
     회원		좋아요
     -------------
    id		id
    -------------
    이메일	주는사람
    비밀번호	받는사람
    
    *4. 물리적 설계
       *
       *	tbl_member
       *--------------------------------
       *id : bigint unsigned primary key
       *-------------------------------
       *member_email : varchar(255) unique not null
       *member_password : varchar(255 not null
       *		
*/			

create table tbl_member(
   id bigint unsigned primary key,
   member_email varchar(255) unique not null,
   member_name varchar(255) not null
);

create table tbl_likek(
	id bigint unsigned primary key,
	sender_id bigint unsigned not null,
	receiver_id bigint unsigned not null,
	constraint fk_like_sender_member foreign key(sender_id)
   references tbl_member(id),
   constraint fk_receiver_id_member foreign key(receiver_id)
   references tbl_member(id)
);

/*
    1. 요구사항 분석
        안녕하세요 중고차 딜러입니다.
        이번에 자동차와 차주를 관리하고자 방문했습니다.
        자동차는 여러 명의 차주로 히스토리에 남아야 하고,
        차주는 여러 대의 자동차를 소유할 수 있습니다.
        그래서 우리는 항상 등록증(Registration)을 작성합니다.
        자동차는 브랜드, 모델명, 가격, 출시날짜가 필요하고
        차주는 이름, 전화번호, 주소가 필요합니다.
        
        자동차N : 차주N
        
        
     2.  개념적 설계
     
      자동차		차주		등록
      id		id		id
      브랜드		이름		차주id
      모델명		전화번호	자동차id
      가격		주소
      출시날짜 
        
     3. 논리적 설꼐 
      자동차		차주		등록
      -----------------------
      idP		idP		idP
      -----------------------
      브랜드NN	이름NN	차주id f
      모델명NN	전화번호NN	자동차id f
      가격D0		주소NN
      출시날짜D(CT) 
      
      4. 물리적 설계
      tbl_cars
      -----------------------------------
      id: bigint unsigned primary key
      -----------------------------------
      car_brand : varchar(255) not null
      car_model : varchar(255 not null
      car_price : bigint default 0
      car_date : datetime current_timestamp()
      
      tbl_owner
      ----------------------------------
        id: bigint unsigned primary key
      ----------------------------------
      owner_name : varchar(255) not null
      owner_phone : varchar(255) not null
      owner_address : varchar(255) not null
      
      tbl_register
      ------------------------------------
      id: bigint unsigned primary key
      ------------------------------------
      register_car_id : bigint unsigned not null
      register_owner_id : bigint unsigned not null
*/

create table tbl_cars(
	id bigint unsigned primary key,
	car_brand varchar(255) not null,
	car_moder varchar(255) not null,
	car_price bigint unsigned default 0,
	car_date date
);

create table tbl_owner(
	id bigint unsigned primary key,
	owner_name varchar(255) not null,
	owner_phone varchar(255) not null,
	owner_address varchar(255) not null
);

create table tbl_register(
	id bigint unsigned primary key,
	car_id bigint unsigned not null,
	owner_id bigint unsigned not null,
	constraint fk_register_cars foreign key(car_id)
   references tbl_cars(id),
   constraint fk_register_owner foreign key(owner_id)
   references tbl_owner(id)
);


/*
1. 요구사항
    대카테고리, 소카테고리가 필요해요.
   
    대카테고리1 : 소카테고리N
      
  2. 개념모델링
  		대카테고리		소카테고리
  		id			id
  		카테고리이름	카테고리이름
  					대카테고리id
  
  3. 논리 모델링
  		대카테고리		소카테고리
  		--------------------
  		idP			idP
  		--------------------
  		카테고리이름NN	카테고리이름 U NN
  					대카테고리idf
  4. 물리 모델링
  		tbl_bigcategory
  		----------------------
  		id bigint unsigned primary key
  		----------------------
  		bigcategory_name varchar(255) not null
  		
  		tbl_smallcategory
  		------------------------
  		id bigint unsigned primary key
  		------------------------
  		smallcategory_name varchar(255) unique not null
  		bigcategory_id bigint unsigned not null
  		
*/

	create table tbl_bigcategory(
	id bigint unsigned primary key,
	bigcategory_name varchar(255) not null
);

	create table tbl_smallcategory(
	id bigint unsigned primary key,
	smallcategory_name varchar(255) unique not null,
	bigcategory_id bigint unsigned not null,
	constraint fk_smallcategory_bigcategory foreign key(bigcategory_id)
    references tbl_bigcategory(id)
);



/*
1. 요구사항
   회의실 예약 서비스를 제작하고 싶습니다.
   회원별로 등급이 존재하고 사무실마다 회의실이 여러 개 있습니다.
   회의실 이용 가능 시간은 파트 타임으로서 여러 시간대가 존재합니다.
   enum(,,none) default '',
   
   회원n----1등급		사무실1---n회의실n---1예약서비스		
   
   2. 개념 모델링
   
   회원		등급		사무실		회의실		파트타임이용시간
   회원번호	등급		사무실번호		회의실번호		사용시간
   이름				회의실번호		이용시간		파트타임시간
   나이
   번호
   등급
   
   3. 논리 모델링
   
   회원		등급		사무실		회의실		예약
   -------------------------------------------------
   회원번호p	등급p		사무실번호p	회의실번호p	예약번호p
   -------------------------------------------------
   이름NN		등급d0				회의실호수		
   나이d0		회원번호f				사무실번호f
   번호UNN						예약번호f
   
   
   4.물리적 설계
   tbl_member
   ------------------------------------
   id: bigint unsigned primary key
   ------------------------------------
   member_name : varchar(255) not null,
   member_age : int default 0,
   member_phone : varchar(255) unique not null
   member_grade_id unsigned not null
   
   tbl_grade
   -----------------------------------
   id int unsigned primary key
   ----------------------------------
   grade_rating int unsigned default 0
   
   tbl_office
   ----------------------------------
   id: bigint unsigned primary key
   ----------------------------------
   office_name varchar(255) not null
   
   tbl_meetingroom
   ----------------------------------
   id: bigint unsigned primary key
   ----------------------------------
   meetingroom_number varchar(255) not null
   office_id bigint unsigned not null
   
   tbl_reservation
   ----------------------------------
   id : bigint unsigned primary key
   ----------------------------------
   reservation_timetable datetime 
   
*/

create table tbl_office(
   id bigint unsigned primary key,
   office_name varchar(255) not null,
   office_location varchar(255) not null
);

create table tbl_conference_room(
   id bigint unsigned primary key,
   office_id bigint unsigned not null,
   constraint fk_conference_room_office foreign key(office_id)
   references tbl_office(id)
);

create table tbl_part_time(
   id bigint unsigned primary key,
   start_time time not null,
   end_time time not null,
   conference_room_id bigint unsigned not null,
   constraint fk_part_time_conference_room foreign key(conference_room_id)
   references tbl_conference_room(id)
);

create table tbl_client(
   id bigint unsigned primary key,
   client_name varchar(255) not null,
   client_level int check(client_level between 1 and 3) default 1
);

create table tbl_reservation(
   id bigint unsigned primary key,
   part_time_id bigint unsigned not null,
   client_id bigint unsigned not null,
   constraint fk_reservation_part_time foreign key(part_time_id)
   references tbl_part_time(id),
   constraint fk_reservation_client foreign key(client_id)
   references tbl_client(id)
);

/*
1. 요구사항
   유치원을 하려고 하는데, 아이들이 체험학습 프로그램을 신청해야 합니다.
   아이들 정보는 이름, 나이, 성별이 필요하고 학부모는 이름, 나이, 주소, 전화번호, 성별이 필요해요
   체험학습은 체험학습 제목, 체험학습 내용, 이벤트 이미지 여러 장이 필요합니다.
   아이들은 여러 번 체험학습에 등록할 수 있어요.
    enum(,,none) default '',
   
   프로그램신청, 아이들, 부모, 체험학습, 이미지
   	아이들1 ---- n프로그램 신청n---학부모	, 체험학습1 ---- n이미지, 
*/

create table tbl_member(
   id bigint unsigned primary key,
   member_name varchar(255) not null,
   member_email varchar(255) unique not null,
   member_password varchar(255) not null
);

create table tbl_kindergarten(
   id bigint unsigned primary key,
   kindergarten_name varchar(255) not null,
   kindergarten_address varchar(255) not null,
   kindergarten_address_detail varchar(255) not null,
   member_id bigint unsigned not null,
   constraint fk_kindergarten_member foreign key(member_id)
   references tbl_member(id)
);

create table tbl_parent(
   id bigint unsigned primary key,
   parent_name varchar(255) not null,
   parent_age int,
   parent_phone varchar(255) not null,
   parent_gender enum('M', 'W', 'N') default 'N'
);

create table tbl_child(
   id bigint unsigned primary key,
   child_name varchar(255) not null,
   child_age int not null,
   child_gender enum('M', 'W'),
   parent_id bigint unsigned,
   constraint fk_child_parent foreign key(parent_id)
   references tbl_parent(id)
);

create table tbl_field_trip(
   id bigint unsigned primary key,
   field_trip_title varchar(255) not null,
   field_trip_content varchar(255) not null,
   member_id bigint unsigned not null,
   constraint fk_field_trip_member foreign key(member_id)
   references tbl_member(id)
);

create table tbl_file(
   id bigint unsigned primary key,
   file_path varchar(255) not null,
   file_name varchar(255) not null,
   file_size varchar(255) not null,
   field_trip_id bigint unsigned,
   constraint fk_file_field_trip foreign key(field_trip_id)
   references tbl_field_trip(id)
);

create table tbl_apply(
   id bigint unsigned primary key,
   child_id bigint unsigned not null,
   field_trip_id bigint unsigned not null,
   constraint fk_apply_child foreign key(child_id)
   references tbl_child(id),
   constraint fk_apply_field_trip foreign key(field_trip_id)
   references tbl_field_trip(id)
);





/*
1. 요구사항
   안녕하세요, 광고 회사를 운영하려고 준비중인 사업가입니다.
   광고주는 기업이고 기업 정보는 이름, 주소, 대표번호, 기업종류(스타트업, 중소기업, 중견기업, 대기업)입니다.
   광고는 제목, 내용이 있고 기업은 여러 광고를 신청할 수 있습니다.
   기업이 광고를 선택할 때에는 카테고리로 선택하며, 대카테고리, 중카테고리, 소카테고리가 있습니다.
   
   광고회사, 광고신청 ,광고주 = 기업, 광고, 기업->광고, 광고 -> 카테고리 카테고리--> 대 중 소
   기업1 --- n광고
   
   2. 개념 모델링
   
   		광고회사		광고신청		기업			광고		카테고리대		중			소
   		회사번호		신청번호		광고주번호		광고번호	카테고리번호	카테고리번호	카테고리번호
   		이름			기업id		스타트업		제목		카테고리내용	카테고리내용	카테고리내용
   		주소			광고id		중소기업		내용					카데고리대id	카테고리중id
   		신청id					중견기업
   								대기업
   		
*/

/*
create table tbl_advertising_agency(
	id bigint unsigned primary key,
	agency_name varchar(255) not null,
	agency_address varchar(255) not null, 
	apply_id bigint unsigned not null,
	constraint fk_advertising_apply_advertisement foreign key(apply_id)
  	references tbl_apply_advertisement(id)
);

create table tbl_apply_advertisement(
	id bigint unsigned primary key
	enterprise_id bigint unsigned not null,
	advertisement_id bigint unsigned not null,
	constraint fk_apply_advertisement_enterprise foreign key(enterprise_id)
  	references tbl_enterprise(id)
  	constraint fk_apply_advertisement_advertisement foreign key(advertisement_id)
  	references tbl_advertisement(id)
);

create table tbl_enterprise(
	id bigint unsigned primary key,
	enterprise_startup varchar(255) not null,
	enterprise_small_business varchar(255) not null,
	enterprise_mid-size_business varchar(255) not null,
	enterprise_large_business varchar(255) not null,
);

create table tbl_advertisement(
	id bigint unsigned primary key,
	advertisement_title varchar(255) not null,
	advertisement_content text not null
);
*/
create table tbl_categoryA(
   id bigint unsigned primary key,
   categoryA_name varchar(255) not null
);

create table tbl_categoryB(
   id bigint unsigned primary key,
   categoryB_name varchar(255) not null,
   categoryA_id bigint unsigned not null,
   constraint fk_categoryB_categoryA foreign key(categoryA_id)
   references tbl_categoryA(id)
);

create table tbl_categoryC(
   id bigint unsigned primary key,
   categoryC_name varchar(255) not null,
   categoryB_id bigint unsigned not null,
   constraint fk_categoryC_categoryB foreign key(categoryB_id)
   references tbl_categoryB(id)
);

create table tbl_ad(
   id bigint unsigned primary key,
   categoryC_id bigint unsigned not null,
   ad_title varchar(255) not null,
   ad_content varchar(255) not null,
   constraint fk_ad_categoryC foreign key(categoryC_id)
   references tbl_categoryC(id)
);

create table tbl_company(
   id bigint unsigned primary key,
   company_name varchar(255) not null,
   company_address varchar(255) not null,
   company_address_detail varchar(255) not null,
   company_tel varchar(255) not null,
   company_type enum('1', '2', '3', '4') default '1'
);

create table tbl_apply(
   id bigint unsigned primary key,
   company_id bigint unsigned not null,
   ad_id bigint unsigned not null,
   constraint fk_apply_company foreign key(company_id)
   references tbl_company(id),
   constraint fk_apply_ad foreign key(ad_id)
   references tbl_ad(id)
);

/*
   1. 요구사항
      안녕하세요. 저는 온라인 영화 예매 서비스를 기획하고 있는 담당자입니다. 
      저희는 고객들이 쉽고 빠르게 원하는 영화를 예매할 수 있는 시스템을 구축하려 합니다.
      회원은 아이디, 이름, 생년월일, 이메일, 휴대폰 번호, 비밀번호, 가입일이 필요하고,
      영화는 제목, 장르, 상영 시간(분), 개봉일, 배우, 관람 등급이 필요합니다.
      상영관에는 총 좌석 수가 필요하고, 하나의 상영관에는 여러 좌석이 있으며 좌석 번호가 있습니다. 
      상영 일정에는 어떤 상영관에서 어떤 영화가 언제 개봉하는지 알 수 있어야 합니다.
      회원은 좌석 여러 개를 예매할 수 있으며, 상영일정을 고르고 좌석까지 골라야 합니다.


	2. 개념, 논리 설계
		
	회원			예약			영화			상영관		좌석			일정		
	id			id			제목			id			좌석번호		일정id
	아이디		회원id		장르			좌석id					상영관id
	이름			좌석id		상영시간(분)	상영관이름		상영일정id
	생년월일					개봉일		영화id
	이메일					배우
	번호						관란등급
	비밀번호
	가입일
*/

create table tbl_member(
   id bigint unsigned primary key,
   member_id varchar(255) not null,
   member_name varchar(255) not null,
   member_birth date not null,
   member_email varchar(255) not null,
   member_phone varchar(255) not null,
   member_password varchar(255) not null,
   created_datetime datetime default current_timestamp()
);

create table tbl_film(
   id bigint unsigned primary key,
   film_title varchar(255) not null,
   film_runtime varchar(255) not null,
   film_open_date date not null,
   film_required_age int default 0
);

create table tbl_genre(
   id bigint unsigned primary key,
   genre_name varchar(255) not null
);

create table tbl_film_genre(
   id bigint unsigned primary key,
   film_id bigint unsigned not null,
   genre_id bigint unsigned not null,
   constraint fk_film_genre_film foreign key(film_id)
   references tbl_film(id),
   constraint fk_film_genre_genre foreign key(genre_id)
   references tbl_genre(id)
);

create table tbl_actor(
   id bigint unsigned primary key,
   actor_name varchar(255) not null,
   actor_birth date not null
);

create table tbl_film_actor(
   id bigint unsigned primary key,
   film_id bigint unsigned not null,
   actor_id bigint unsigned not null,
   constraint fk_film_actor_film foreign key(film_id)
   references tbl_film(id),
   constraint fk_film_actor_actor foreign key(actor_id)
   references tbl_actor(id)
);

create table tbl_screen(
   id bigint unsigned primary key,
   screen_seat_count int default 0,
   screen_location varchar(255) not null
);

create table tbl_seat(
   id bigint unsigned primary key,
   seat_number varchar(255) not null,
   screen_id bigint unsigned not null,
   constraint fk_seat_screen foreign key(screen_id)
   references tbl_screen(id)
);

create table tbl_schedule(
   id bigint unsigned primary key,
   start_time datetime,
   film_id bigint unsigned not null,
   screen_id bigint unsigned not null,
   constraint fk_schedule_film foreign key(film_id)
   references tbl_film(id),
   constraint fk_schedule_screen foreign key(screen_id)
   references tbl_screen(id)
);

create table tbl_booking(
   id bigint unsigned primary key,
   booking_payment int not null,
   booking_status enum('active', 'inactive') default 'active',
   member_id bigint unsigned not null,
   schedule_id bigint unsigned not null,
   created_datetime datetime default current_timestamp(),
   constraint fk_booking_member foreign key(member_id)
   references tbl_member(id),
   constraint fk_booking_schedule foreign key(schedule_id)
   references tbl_schedule(id)
);

create table tbl_booking_seat(
   id bigint unsigned primary key,
   booking_id bigint unsigned not null,
   seat_id bigint unsigned not null,
   constraint fk_booking_seat_booking foreign key(booking_id)
   references tbl_booking(id),
   constraint fk_booking_seat_seat foreign key(seat_id)
   references tbl_seat(id)
);

/*
   1. 요구사항
      저희는 환자들의 진료 예약부터 진료 기록까지 전 과정을 효율적으로 관리할 수 있는 시스템이 필요합니다.
      환자는 환자 번호, 이름, 생년월일, 성별, 주소, 연락처가 필요하고,
      의사는 의사 번호, 이름, 전문 분야, 연락처, 입사일이 필요합니다.
      환자는 정해진 의사에게 예약하여 진료를 받습니다.
      예약에 필요한 정보는 예약 번호, 예약 날짜, 진료 상태(완료, 취소, 대기), 예약 신청 날짜입니다.
      예약이 완료되면 진료실이 배정되고, 진료 기록이 남아야 합니다. 진료기록에는 진단 내용, 처방 약물 목록, 진료 일시가 필요합니다.
	
	2. 개념 모델링
	
	환자			의사			예약정보		진료실		진료기록			
	id			id			id			id			진단내용
	이름			이름			날짜			호실			
	생년월일		전문분야		진료상태					진료일시
	번호			연락처		신청날짜					예약id
	성별			입사일		환자id
	주소						의사id
	연락처					진료실id
*/

create table tbl_patient(
	id bigint unsigned primary key,
	patient_id varchar(255) not null,
	patient_name varchar(255) not null,
    patient_birth date not null,
    patient_gender enum('M', 'W') default 'M',
    patient_address varchar(255) not null,
    patient_address_detailed varchar(255) not null,
    patient_phone varchar(255) not null
);

create table tbl_doctor(
	 id bigint unsigned primary key,
	 doctor_id varchar(255) not null,
	 doctor_name varchar(255) not null,
	 doctor_specialist varchar(255) not null,
	 doctor_phone varchar(255) not null,
	 doctor_date date
);

create table tbl_reservation_info(
	id bigint unsigned primary key,
	reservation_date date not null,
	status enum('완료','취소','대기') default '대기',
	reservation_application_date datetime default current_timestamp(),
	patient_id bigint unsigned not null,
	doctor_id bigint unsigned not null,
	room_id bigint unsigned not null,
	constraint fk_reservation_info_patient foreign key(patient_id)
    references tbl_patient(id),
    constraint fk_reservation_info_doctor foreign key(doctor_id)
    references tbl_doctor(id),
     constraint fk_reservation_info_room foreign key(room_id)
    references tbl_room(id)
);

create table tbl_room(
 	id bigint unsigned primary key,
	room_number int default 1
);


create table tbl_medical_records(
	id bigint unsigned primary key,
	medical_detailed text,
	medical_datetime datetime,
	reservation_info_id bigint unsigned not null,
	constraint fk_medical_records_reservation_info foreign key(reservation_info_id)
    references tbl_reservation_info(id)
);


/*
   1. 요구사항
      저는 사용자들에게 편리하게 항공편을 검색하고 좌석을 예약하는 시스템을 구축하고자 합니다. 
      이 시스템은 다수의 공항과 항공편, 그리고 여러명의 승객을 관리할 수 있어야 합니다.
      고객은 회원 번호, 이름, 국적, 여권 번호, 이메일이 필요하고,
      공항은 공항 코드, 공항 이름, 도시, 국가가 필요합니다.
      항공편은 항공편 번호, 항공사 이름, 총 좌석 수, 출발 시각, 도착 시각, 출발 공항, 도착 공항이 필요합니다.
      항공편은 좌석등급이 있고, 등급 코드, 등급 이름, 가격 가중치(배수)가 있습니다.
      고객은 여러번 예약할 수 있으며, 하나의 예약에는 여러 승객이 포함될 수 있습니다.
      좌석 배정에는 배정 번호, 예약 번호, 승객 번호, 항공편 번호, 좌석 번호가 필요합니다.
      
      개념 모델링
      
     	좌석배정	 	고객		 예약			공항			항공편		출발도착공항		좌석 		
      	배정번호		회원번호	예약번호		공항코드		항공편번호		출발				배정번호
      	예약번호		이름		회원번호		공항이름		항공사이름		도착				좌석등급
      				국적		항공편		도시			총좌석수		공항코드			등급코드
      				여권번호				국가			출발시간						등급이름
      				이메일	좌석번호					도착시각						가격 가중치
      												공항코드
      																
*/		

create table tbl_customer(
   id bigint unsigned primary key,
   customer_name varchar(255) not null,
   customer_nation varchar(255) not null,
   customer_passport_id varchar(255) not null,
   customer_email varchar(255) not null
);

create table tbl_airport(
   id bigint unsigned primary key,
   airport_number varchar(255) not null,
   airport_name varchar(255) not null,
   airport_location varchar(255) not null,
   airport_nation varchar(255) not null
);

create table tbl_flight(
   id bigint unsigned primary key,
   flight_number varchar(255) not null,
   flight_name varchar(255) not null,
   flight_seat_count int default 0,
   departure_datetime datetime not null,
   arrival_datetime datetime not null,
   departure_airport_id bigint unsigned not null,
   arrival_airport_id bigint unsigned not null,
   constraint fk_flight_departure_airport foreign key(departure_airport_id)
   references tbl_airport(id),
   constraint fk_flight_arrival_airport foreign key(arrival_airport_id)
   references tbl_airport(id)
);

create table tbl_seat_class(
   id bigint unsigned primary key,
   seat_class_code varchar(255) not null,
   seat_class_name varchar(255) not null,
   seat_price_weight decimal(3, 2) not null
);

create table tbl_reservation(
   id bigint unsigned primary key,
   reservation_price int not null,
   customer_id bigint unsigned not null,
   constraint fk_reservation_customer foreign key(customer_id)
   references tbl_customer(id)
);

create table tbl_passenger(
   id bigint unsigned primary key,
   passenger_name varchar(255) not null,
   passenger_passport_id varchar(255) not null,
   passenger_email varchar(255) not null,
   reservation_id bigint unsigned not null,
   constraint fk_passenger_reservation foreign key(reservation_id)
   references tbl_reservation(id)
);

create table tbl_seat_assignment(
   id bigint unsigned primary key,
   flight_id bigint unsigned not null,
   seat_class_id bigint unsigned not null,
   constraint fk_seat_assignment_passenger foreign key(id)
   references tbl_passenger(id),
   constraint fk_seat_assignment_flight foreign key(flight_id)
   references tbl_flight(id),
   constraint fk_seat_assignment_seat_class foreign key(seat_class_id)
   references tbl_seat_class(id)
);