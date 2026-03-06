create table menu10(

                     m_no number(3) primary key,
                     m_name varchar2 (20 char) not null,
                     m_price number (6) not null,
                     m_place number (3) not null,
                    constraint menu_res    --제약 조건
                   foreign key (m_place) references RESTAURANT10 (r_no)
                -- 가르키는 키 (레스토랑이 상위 개념이 됨)
                    on delete cascade
                   -- 레스토랑이 하나 사라질때 그 레스토랑의 메뉴도 자동으로 사라지게
);
insert into RESTAURANT10 values (10, 'res1', '종각');
insert into RESTAURANT10 values (20, 'res20', '혜화');
select  *from RESTAURANT10;


insert into MENU10 values (1,'menu1', 1000,20);
select *
from MENU10;
select *
from RESTAURANT10;

delete  RESTAURANT10 where r_no =20;

create table restaurant10(
                           r_no number(3) primary key,
                           r_name varchar2 (30 char) not null,
                           r_place varchar2 (20 char) not null

);

create table human10(
    h_no number (2)primary key,
    h_name varchar2(20 char)not null,
    h_birth date not null
);

create table owner10(
    o_no number (2)primary key,
    o_ceo number (2)not null,
    o_restaurant number(3) not null,
    constraint o_c_r
    foreign key (o_ceo) references human10 (h_no)
                    on delete cascade,
    foreign key (o_restaurant) references RESTAURANT10(r_no)
        on delete cascade -- 남겨야하는 경우가 필요
);

insert into  human10 values (50, '김',to_date('1998-06-02'));
insert into  OWNER10 values (1,50,10);

select *from OWNER10;

--레스토랑이 날라가면 owner 정리 되나?
delete  RESTAURANT10 where r_no =10;
-- 휴먼이 날라가면 owner 정리 되나?
delete  human10 where h_no =50;

create sequence menu_seq;
create sequence restaurant_seq;
create sequence human_seq increment by 1 start with 1;
create sequence owner_seq increment by 1 start with 1;
--1부터 시작해서 1씩 증가시키겠다

select * from menu;
select * from RESTAURANT;

--menu
insert into menu
values (menu_seq.nextval, '돼지곱창', 10000, 1);
insert into menu
values (menu_seq.nextval, '소곱창', 15000, 1);
insert into menu
values (menu_seq.nextval, '야채곱창', 9000, 2);
insert into menu
values (menu_seq.nextval, '카페라떼', 6000, 3);
insert into menu
values (menu_seq.nextval, '아메리카노', 4000, 3);
insert into menu
values (menu_seq.nextval, '돌체라떼', 7000, 4);
-- RESTAURANT

insert into RESTAURANT
values (RESTAURANT_seq.nextval, '황소곱창', '종로');
insert into RESTAURANT
values (RESTAURANT_seq.nextval, '동대문곱창', '동대문');
insert into RESTAURANT
values (RESTAURANT_seq.nextval, '황소곱창', '동대문');
insert into RESTAURANT
values (RESTAURANT_seq.nextval, '스타벅스', '종로');
insert into RESTAURANT
values (RESTAURANT_seq.nextval, '스타벅스', '강남');
insert into RESTAURANT

values (500, '스타벅스', '광화문');

--HUMAN
insert into HUMAN
values (human_seq.nextval, '김', to_date('1980-05-05', 'YYYY-MM-DD'));
insert into HUMAN
values (human_seq. nextval, '나', to_date('1985-06-05', 'YYYY-MM-DD'));
insert into HUMAN
values (human_seq. nextval, '박', to_date('1980-07-05', 'YYYY-MM-DD'));
insert into HUMAN
values (human_seq. nextval, '이', to_date('1985-08-05', 'YYYY-MM-DD'));
insert into HUMAN
values (20, '최', to_date('1985-08-05', 'YYYY-MM-DD'));

--owner
insert into owner
values (OWNER_seq.nextval, 1, 1);
insert into owner
values (OWNER_seq.nextval, 2, 2);
insert into owner
values (OWNER_seq.nextval, 3, 3);
insert into owner
values (OWNER_seq.nextval, 4, 4);
insert into owner
values (OWNER_seq.nextval, 20, 4);
--  무슨의미?
insert into owner
values (OWNER_seq.nextval, 4, 500);

select * from menu;
select *from RESTAURANT;
select * from human;
select *from owner;

-- 내가 알고 있는 맛집의 이름, 위치 (매장조회)- 이름 가나다 순으로.
   select r_name, r_place
   from RESTAURANT
   order by r_name
   ;

-- 제일 비싼 메뉴 정보
    select * from menu
        where m_price = (
            select max(m_price)from menu
            );

-- 최연장자 정보
select * from human
where h_birth =(
    select min(h_birth)
    from human
    )
;

-- 곱창 시리즈 평균 가격
select avg(m_price)
from menu
where m_name like '%곱창%';

-- 종로 가게들 정보

    select * from RESTAURANT
where r_place like '%종로%'
    ;

-- 제일 싼 메뉴를 파는 식당의 이름
    select r_name, r_place
    from RESTAURANT
    where r_no = (select m_place
                  from menu
                  where m_place =(
                      select min(m_price)
                      from menu
                      )
                        );

-- 동대문에서 먹을수 있는 음식의 이름과 가격

    select m_name, m_price
    from menu
    where m_place in (select r_no
                     from RESTAURANT
                     where r_place = '동대문'
                     )
    ;
-- test
--  곱창 시리즈는 어디지역가면 먹을수 있나(어느 가게? 가게 이름과 장소가 궁금)
select r_name, r_place
from RESTAURANT
where r_no in (select m_place from menu
                                  where m_name like '%곱창%')

;

-- 재일싼 커피를 파는 매장의 이름, 가격
    select r_name, r_place
    from RESTAURANT
    where r_no = (select m_place
                  from menu
                  where m_place = (select min(m_price)
                    from menu
                    where m_name like '%커피%'
                    )
                  );
-- 설계 오류 명확한 해결이 안됨
-- 카테고리 컬럼 , 테이블 분리
-- m_type : 1 : 음식 / 2 : 음료 / 3 : 커피
-----------------------------------------
    --join
    -- 서로 다른 테이블을 연결 [관계를 명시할 것]

    -- 메뉴 이름, 가격, 레스토랑의 이름 , 가격
select m_name, m_place, r_name, r_place
from menu, RESTAURANT
where m_place =r_no
;

-- 스벅 종로 지점의 메뉴 이름과 가격, 레스토랑 정보
-- 관계 명시 x
select  m_name, m_price ,r_no, r_name, r_place
from menu,RESTAURANT
where r_name ='스타벅스'
and r_place = '종로'
;

-- 관계 명시 o
select  m_name, m_price ,r_no, r_name, r_place
from menu,RESTAURANT
where m_place = r_no and
    r_name ='스타벅스'
  and r_place = '종로'
;


select  m.m_name, m.m_price ,r. *
from menu m,RESTAURANT r
where m_place = r_no and
    r_name ='스타벅스'
  and r_place = '종로'
;

select m_name, m_price, r_no ,r_place
from menu, RESTAURANT
where m_place = (
    select r_no
    from RESTAURANT
    where r_name = '스타벅스' and r_place = '종로'

    );

select m_name, m_price, r_no ,r_place
from menu, RESTAURANT
where  m_place = r_no and
       m_place = (
    select r_no
    from RESTAURANT
    where r_name = '스타벅스' and r_place = '종로'

);

-- 제일 젊은 사장님네 가게의 매장명, 위치 사장님의 이름, 생이르 메뉴명, 거격

    select r_name, r_place, h_name,h_birth,m_name,m_price
    from RESTAURANT, human, menu ,owner
    where r_no = m_place and h_no = o_ceo and o_restaurant = r_no and
           h_birth = (select max (h_birth) from human)
    ;
select *from owner;


-- 최연장자 아저씨네 메뉴명, 메뉴 가격

    select  m_name, m_price
    from menu, human,owner ,RESTAURANT--(메뉴랑 휴먼 바로 연결 가능)
    where r_no = m_place and h_no = o_ceo and o_restaurant =r_no and -- m-place = h_no (레스토랑 테이블 을 안쓰고 가능)
        h_birth = (select min (h_birth) from human)
    ; -- 이것이 쪼인(join)이다!



-- 이하는 틀린답이다!! why=> 관계성의 누락
select  m_name, m_price
from menu
    where m_place =(
        select  h_no from human
                         where h_birth = (select min (h_birth)from human)
        );


-- 황소 곱창가게의 전체 메뉴명, 가격, 매장 위치

    select m_place, m_name, r_place
    from menu, RESTAURANT
    where r_no = m_place and r_name = '황소곱창'
;

    -- 제일 싼거 파는 매장명 , 위치, 메뉴명 , 가격
select r_name, r_place,m_price, m_name
from menu, RESTAURANT
where  r_no = m_place and m_price =(select min(m_price)from menu)
;
----------------------------------------------------------------
--    C/R/      U/D
-- 돼지 곱창의 가격인상 (13000원 으로)
update menu
set m_price = 13000
where m_name = '돼지곱창';

select * from menu;


-- 제일 싼 메뉴로 무료 이벤트 진행!!

    update menu
    set  m_price = 0
    where m_price = (select min(m_price)from menu)
    ;

-- 메뉴 전체의 평균가 보다 비싼 메뉴를 10% 할인
update menu
 set m_price =m_price*0.9

where m_price>(select avg(m_price) from menu);

-- 동대문 지역의 메뉴를 1000원 인상

    update  menu
    set  m_price =m_price +100
    where m_place in (select  r_no
                      from RESTAURANT
                      where r_place ='동대문');

-- 커피중 라떼 종류가격을 500원 인상
update menu
set m_price =m_price +500
where m_name like '%라떼%'
;

-- CRU      D
-- '라떼' 종류의 메뉴 다 삭제
    delete from menu
    where m_name like '%라떼%';

-- 강남 스벅의 메뉴 다 삭제

delete from menu
where m_place = 5;

select * from menu;


-- 강남 스벅 폐점
delete RESTAURANT
where r_no = 5;


-- 가게 이름에 '곱창 '들어간 매장의 메뉴를 다 삭제
delete menu
where m_place in (select r_no from RESTAURANT where r_name like '%곱창%');

select * from  menu;
select * from  RESTAURANT;

-- drop table menu;
-- drop sequence menu_seq;
--
--
-- create sequence menu_seq increment by 1 start with 1;
-- create sequence restaurant_seq increment by 1 start with 1;



-- 메뉴추가
-- 스벅 광화문 점에 체리블로썸 추가
insert into menu values (menu_seq.nextval, '체리블로썸', 2000, 500);

-- 딸기 스무디 1000원 2번 레스토랑에 추가
insert into menu values (menu_seq.nextval, '딸기 스무디', 1000, 2);


-- 딸기스무디 동대문 곱창에 잘못 넣음 스벅 종로 점에

update menu
set m_place = 4
where m_no = 8;

-- 체리블로썸 메뉴삭제
delete menu
where m_no = 7;


