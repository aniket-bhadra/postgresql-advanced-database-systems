select * from person;

alter table person add column age int not null default 18;

alter table person drop column age;

alter table person rename name to fname;
alter table person rename to humans;

alter table humans rename to person;
alter table person rename fname to name;




-- modify column

alter table person alter column name set data type varchar(250);

alter table person add column age int;

-- SET DEFAULT → affects future inserts
alter table person alter column age set default 18;
alter table person alter column age drop default;

select * from person;




alter table person add column mob varchar(15) check(length(mob)>=10);

alter table person drop constraint person_mob_check;



alter table person add constraint mob_not_null check(length(mob)>=10);

alter table person drop constraint mob_not_null;
insert into person (mob) values (568);





