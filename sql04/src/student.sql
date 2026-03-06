-- 학생 테이블
-- 이름, 나이, 주소
create table student_db(
                           s_no number (2) primary key,
                           s_name varchar2 (10 char)not null,
                           s_age number(3)not null,
                           s_address varchar2 (30 char)not null
);
--char 는 4000자 까지

create sequence student_db_seq;

-- 테스트 데이터 1~2개 넣고 

    insert into student_db values (student_db_seq.nextval, 'st1', 10, 'sungbook');
    insert into student_db values (student_db_seq.nextval, 'st2', 15, 'sungbook 2dong');

-- 조회

select * from student_db;

drop table student_db;

select * from student_db where s_name like '%s%';

-- update student_db
-- set s_age =33
-- where s_name =??;
