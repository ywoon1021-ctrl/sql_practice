-- select


-- 필드명 맘에 안들거나 필요한 경우 as OO 으로 바꿔 쓸 수 있다.
select S_NAME, S_COMPANY as s_maker, S_PRICE as s_cost
from SNACK;

-- 이름, 가격
select S_NAME, S_PRICE
from SNACK;

-- 부가세 처리 하고 싶음 (10%)
select S_NAME, S_PRICE, S_PRICE * 0.1 as s_vat
from SNACK;

-- test
-- 전체 과자의 이름, 제조사, 가격, g당 얼마?(s_gram)
select *
from SNACK;

select S_NAME, S_COMPANY, S_PRICE, round(S_PRICE / S_WEIGHT, 2) as s_gram
from SNACK
;

delete
from snack
where s_name = '홈런볼';

-- vat, gram 래코드(행) 연산
-- 지금은 열 연산이 필요한 상황
-- 함수 :avg, max, min, sum, count

-- 모든 과자들의 평균가
select avg(S_PRICE)
from SNACK;


-- 제일 싼 과자의 가격??
select min(S_PRICE)
from SNACK;

-- 유통기한이 제일 오래 남은것??
select max(S_EXP)
from SNACK;

-- 과자의 갯수
select count(S_NO)
from SNACK;

-- 전체 과자의 이름과 가격, 회사
--과자의 이름이 양파링 인것만

select S_NAME, S_PRICE, S_COMPANY
from SNACK
where S_NAME = '새우깡';

select *
from SNACK;

-- 농심 과자의 평균 가격

select avg(S_PRICE)
from SNACK
where S_COMPANY = '농심';

-- 먹으면 안되는 과자들의 이름, 가격
select S_NAME, S_PRICE
from SNACK
where S_EXP < sysdate;

---------------------------------------------
-- '%z' : z로 끝나는것
-- 'z%' : z로 시작하는것
-- '%z%' : z가 포함 된것
---------------------------------------------


select *
from SNACK;
-- 깡으로 끝나는 과자들의 이름, 가격
--  =은 동일 값 like 쓰십쇼
select S_NAME, S_PRICE
from SNACK
where S_NAME like '%깡'
;

-- 홈런볼 시리즈의 모든 정보가 궁금
select *
from SNACK
where S_NAME like '홈런볼%'
;

--쉐이크 (딸기맛), 쉐이크 (초코)쉐이크 (딸기맛)쉐이크 (딸기맛)
select *
from SNACK
where S_NAME like '%쉐이크%';

-- --test
-- 빼빼로 시리즈의 과자 이름, 가격
select S_NAME, S_PRICE
from SNACK
where S_NAME like '%빼빼로%';

-- 깡 시리즈 과자중 최고 가격
select max(S_PRICE)
from SNACK
where S_NAME like '%깡';

-- 제일 비싼 과자의 모든 정보
select *
from SNACK
where S_PRICE = (select max(S_PRICE) from SNACK);

------------------------------------------------------
-- subquery(쿼리 속에 쿼리)

-- 평균가 보다 비싼 과자의 이름과 가격
select S_NAME, S_PRICE
from SNACK
where S_PRICE > (select avg(S_PRICE)
                 from SNACK);

select avg(S_PRICE)
from SNACK;

-- 제일 무거운 과자의 이름과 가격??

select S_NAME, S_PRICE
from SNACK
where S_WEIGHT = (select max(S_WEIGHT) from SNACK)
;
select max(S_WEIGHT)
from SNACK;

-- 농심 과자의 평균가 보다 비싼 과자의 전체정보

select *
from SNACK
where S_PRICE > (select avg(S_PRICE) from SNACK where S_COMPANY = '농심')
;
-- 해태 과자중 제일 비싼 과자들 보가 싼 나머지 과자들의 전체정보
select *
from SNACK
where S_PRICE < (select max(S_PRICE)
                 from SNACK
                 where S_COMPANY = '해태')
;

----------------------------------------------------------
-- 농심, 해태, 과자 정보 전체

select *
from SNACK
where S_COMPANY = '농심'
   or S_COMPANY = '해태'
;


-- 가격이 300 ~ 1000 인 과자들의 전체 정보
select *
from SNACK
where S_PRICE >= 300
  and S_PRICE <= 1000
;

select *
from SNACK
where S_PRICE between 300 and 1000
;

-----------------------------------------------
-- 정렬   order by 컬럼
-- desc (역순, 내림차순 ) asc(정순, 오름 차순)
-- 해태 과자 전체를 이름순 정렬
select *from SNACK
where  S_COMPANY = '해태'
order by S_NAME desc
;

--과자 전체정보를 가격 순으로 (오름차순)
-- , 쿼리명 => 후열 정리
select * from SNACK
order by S_PRICE asc, S_NAME desc
;

-- 2000원이 전재산
-- 내가 사먹을수 있는 과자 리스트 (전체 정보)
-- 유통기한이 제일 긴 순서대로 보고싶음

select * from SNACK
where S_PRICE  <= 2000
order by S_EXP desc
;

-- 자료형
--      10글짜 까지~  가변
-- varchar2(10 char)
-- 글자 가남으면 retrun => 계산 필요

-- 불변형
--  aaa char(5char) - 무존건 5글자.   폰번, 주민번호, 성별(남/ 여)
select *
from SNACK