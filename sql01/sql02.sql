-- 주석

-- 실행 : ctrl + enter (커서 위치 실행 문장에)

-- row,행 , record, 데이터 1개를 의미, data object라고 함.
-- column, 열, field, 속성
----------------------------------------------------------------
-- DBA : 서버 전원 관리, 백업/ 복구, 계정관리
-- DBP : CRUD (Create, Read, Update, Delete) <= 수업 목표
-- DBU : db 사용 User
----------------------------------------------------------------
-- SQL :  db랑 소통 하는 언어
-- DDL, DML, DCL (중요!!)

----------------------------------------------------------------
-- 1) 테이블 생성
-- 학생   이름, 나이, 국, 영, 일

create table student
(
    s_name varchar2(20 char),
    s_age  number(2),
    s_kor  number(3),
    s_eng  number(3),
    s_jp   number(3)
);

-- 2) 조회 (Read)
select *
from student;

-- 3) 삽입/추가/생성 (Create)
insert into student
values ('yw', 90, 94, 80, 88);

insert into student (s_name, s_eng)
values ('cw', 88);

insert into student (s_name, s_age, s_eng, s_kor, s_jp)
values ('km', 81, 95, 48, 84);

select *
from student;

-- null 안쓴거
-- 필드 순서를 왜 바꿔 씀?

-- 0점 null 계산 x 5ro
-- 테이블에 옵션 table student2


create table student2
(
    s_name varchar2(20 char) primary key,
    s_age  number(2) not null,
    s_kor  number(3) not null,
    s_eng  number(3) not null,
    s_jp   number(3) not null
);

insert into student2
values ('dm', 20, 60, 80, 80);

insert into student2
values ('dm2', 20, 60, 80, 80);
-- pk 중복 안됨
insert into student2 (s_name, s_age, s_eng, s_kor, s_jp)
values ('dm2', 60, 80, 84, 40);

select *
from student2;


-- not null : null 불허 / 사실상 기본, 필수
-- primary key(pk) : not null + 중복 불허
-- 그테이블을 대표하는 값 => 테이블 하나에는 pk 하나 있는게 좋음.
-- pk => id

-- 데이터 수정(Update)
-- 변경 / 수정/ 업데이트

-- st1 tb1 에서 ky 국어점수를 99점으로 수정 / 변경
select *
from student;
update student
set s_kor = 99
where s_name = 'yw';

-- 데이터 삭제
-- st1 tb1 cw 삭제
delete student
where s_name = 'cw';
