select *
from SNACK;

delete SNACK;

drop table SNACK;

-- 숫자 자동으로 올리기 : sequnece (테이블 무관, 별도의 존재) - 테이블과 엮어씀
-- create sequence 시퀀스명

create sequence snack_seq;
-- 시퀀스명, nextval

insert into snack
values (snack_seq.nextval, '홈런볼',
        '농심', 50.6, 5500, sysdate + 4);
insert into snack
values (snack_seq.nextval, '새우깡', '농심', 90, 1500, sysdate);
insert into snack
values (snack_seq.nextval, '포카칩 오리지널', '오리온', 66, 1700, sysdate);
insert into snack
values (snack_seq.nextval, '꼬북칩 초코츄러스', '오리온', 80, 2000, sysdate);
insert into snack
values (snack_seq.nextval, '허니버터칩', '해태', 60, 1800, sysdate);
insert into snack
values (snack_seq.nextval, '칸쵸', '롯데', 54, 1500, sysdate);
insert into snack
values (snack_seq.nextval, '초코송이', '오리온', 50, 1400, sysdate);
insert into snack
values (snack_seq.nextval, '마이쮸 딸기', '크라운', 44, 1000, sysdate);
insert into snack
values (snack_seq.nextval, '빼빼로 오리지널', '롯데', 54, 1500, sysdate);
insert into snack
values (snack_seq.nextval, '감자깡', '농심', 75, 1500, sysdate);
insert into snack
values (snack_seq.nextval, '고래밥 볶음양념맛', '오리온', 56, 1200, sysdate);
insert into snack
values (snack_seq.nextval, '콘칩', '크라운', 70, 1500, sysdate);
insert into snack
values (snack_seq.nextval, '에이스', '해태', 121, 3000, sysdate);
insert into snack
values (snack_seq.nextval, '홈런볼 초코', '해태', 46, 1500, sysdate);
insert into snack
values (snack_seq.nextval, '초코파이', '오리온', 468, 4800, sysdate);
insert into snack
values (snack_seq.nextval, '몽쉘', '롯데', 384, 4500, sysdate);
insert into snack
values (snack_seq.nextval, '카스타드', '롯데', 276, 4000, sysdate);
insert into snack
values (snack_seq.nextval, '칙촉', '롯데', 168, 3500, sysdate);
insert into snack
values (snack_seq.nextval, '오징어땅콩', '오리온', 98, 2000, sysdate);
insert into snack
values (snack_seq.nextval, '쌀로별', '오리온', 78, 1600, sysdate);
insert into snack
values (snack_seq.nextval, '죠리퐁', '크라운', 74, 1500, sysdate);

select *
from SNACK;

-- 모든 과자 이름, 제조사 , 가격
select S_NAME, S_COMPANY, S_PRICE
from SNACK;


