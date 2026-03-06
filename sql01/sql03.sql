select *
from STUDENT2;

-- 과자를 저장 하고 싶음
-- 하나의 테이블에 pk 하나 있는게 좋음

-- 이름, 회사, 중량, 가격, 유통기한
-- DDL
create table snack
(
    s_no      number(3) primary key,
    s_name    varchar2(20 char) not null,
    s_company varchar2(20 char) not null,
    s_weight  number(4, 1)      not null,
    s_price   number(5)         not null,
    s_exp     date              not null
);

-- DML (CRUD)

-- insert (C rud)
insert into snack
values (1, '홈런볼',
        '농심', 50.6, 3000, sysdate);
insert into snack
values (0, '홈런볼',
        '농심', 50.6, 6000, sysdate + 4);
insert into snack
values (50, '홈런볼',
        '농심', 50.6, 6000, sysdate);

select *
from snack;

-- sysdate: 현재 날짜 시간
-- 특정 날짜 시간 :
-- to date('값', 패턴)
-- YYY MM DD HH : MI : SS
-- 오라클 시스템상 대문자로 치환 된다 (데이터는 대소문자 구분 가능)

insert into snack
values (80, '홈런볼',
        '농심', 50.6, 3000, to_date('07-03-2026', 'DD-MM-YYYY'));

insert into snack
values (7, '홈런볼',
        '농심', 50.6, 3000, to_date('2026-04-15'));
insert into snack
values (6, '홈런볼',
        '농심', 50.6, 3000, to_date('2026/04/15'));
insert into snack
values (6, '홈런볼',
        '농심', 50.6, 3000, to_date('2026~04~10'));

-- 년 월일 을 순서대로 쓰면 패턴 필요 x
select *
from snack;