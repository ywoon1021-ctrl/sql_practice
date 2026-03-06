create table db_test(
    d_no number(2) primary key,
    d_name varchar2(20 char) not null,
    d_age number(2) not null
);

create sequence db_test_seq;

insert into db_test values (db_test_seq.nextval,'yw',10);
select *from db_test;


-- drop table db_test;