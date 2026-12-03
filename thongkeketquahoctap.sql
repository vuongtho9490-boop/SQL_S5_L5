create database KetQuaHocTap;
use KetQuaHocTap;
create table scores(
student_id varchar(10),
subject varchar (100) not null,
score decimal (3,1) not null,
primary key (student_id,subject)
);
select student_id, avg(score) as diem_tb
from scores
group by student_id
;

select student_id, avg(score) as diem_tb
from scores
group by student_id
having avg(score)>=7.0
;
select student_id, avg(score) as diem_tb 
from scores
group by student_id
having avg (score) >= all(
select avg(score)
from scores
group by student_id
);
select student_id,avg(score) as diem_tb
from scores
group by student_id
having avg(score)> (select avg(score) from scores);