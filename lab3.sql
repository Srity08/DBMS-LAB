create database universityDB;
use universityDB;
CREATE TABLE department (
    dept_name VARCHAR(20),
    building VARCHAR(15),
    budget NUMERIC(12 , 2 ),
    PRIMARY KEY (dept_name)
);
CREATE TABLE instructor (
    ID VARCHAR(5),
    name VARCHAR(20),
    dept_name VARCHAR(20),
    salary NUMERIC(8 , 2 ),
    PRIMARY KEY (ID),
    FOREIGN KEY (dept_name)
        REFERENCES department (dept_name)
);
CREATE TABLE course (
    course_id VARCHAR(8),
    title VARCHAR(50),
    dept_name VARCHAR(20),
    credits NUMERIC(2 , 0 ),
    PRIMARY KEY (course_id),
    FOREIGN KEY (dept_name)
        REFERENCES department (dept_name)
);
CREATE TABLE section (
    course_id VARCHAR(8),
    sec_id VARCHAR(8),
    semester VARCHAR(6),
    year NUMERIC(4 , 0 ),
    building VARCHAR(15),
    room_number VARCHAR(7),
    time_slot_id VARCHAR(4),
    PRIMARY KEY (course_id , sec_id , semester , year),
    FOREIGN KEY (course_id)
        REFERENCES course (course_id)
);
CREATE TABLE teaches (
    ID VARCHAR(5),
    course_id VARCHAR(8),
    sec_id VARCHAR(8),
    semester VARCHAR(6),
    year NUMERIC(4 , 0 ),
    PRIMARY KEY (ID , course_id , sec_id , semester , year),
    FOREIGN KEY (course_id , sec_id , semester , year)
        REFERENCES section (course_id , sec_id , semester , year),
    FOREIGN KEY (ID)
        REFERENCES instructor (ID)
);
CREATE TABLE student (
    ID VARCHAR(5),
    name VARCHAR(20),
    dept_name VARCHAR(20),
    tot_cred NUMERIC(3 , 0 ),
    PRIMARY KEY (ID),
    FOREIGN KEY (dept_name)
        REFERENCES department (dept_name)
);
CREATE TABLE takes (
    ID VARCHAR(5),
    course_id VARCHAR(8),
    sec_id VARCHAR(8),
    semester VARCHAR(6),
    year NUMERIC(4 , 0 ),
    grade VARCHAR(2),
    PRIMARY KEY (ID , course_id , sec_id , semester , year),
    FOREIGN KEY (ID)
        REFERENCES student (ID),
    FOREIGN KEY (course_id , sec_id , semester , year)
        REFERENCES section (course_id , sec_id , semester , year)
);
CREATE TABLE advisor (
    s_ID VARCHAR(5),
    i_ID VARCHAR(5),
    PRIMARY KEY (s_ID),
    FOREIGN KEY (s_ID)
        REFERENCES student (ID),
    FOREIGN KEY (i_ID)
        REFERENCES instructor (ID)
);
CREATE TABLE prereq (
    course_id VARCHAR(8),
    prereq_id VARCHAR(8),
    PRIMARY KEY (course_id , prereq_id),
    FOREIGN KEY (course_id)
        REFERENCES course (course_id),
    FOREIGN KEY (prereq_id)
        REFERENCES course (course_id)
);
-- DML: Insert Data
INSERT INTO department VALUES ('Comp. Sci.', 'Taylor', 100000);
INSERT INTO department VALUES ('Biology', 'Watson', 90000);
INSERT INTO department VALUES ('Finance', 'Painter', 120000);
INSERT INTO department VALUES ('Physics', 'Watson', 90000);
INSERT INTO department VALUES ('History', 'Watson', 90000);
INSERT INTO instructor VALUES ('10101', 'Srinivasan', 'Comp. Sci.', 65000);
INSERT INTO instructor VALUES ('12121', 'Wu', 'Finance', 90000);
INSERT INTO instructor VALUES ('22222', 'Einstein', 'Physics', 91000);
INSERT INTO instructor VALUES ('32343', 'El Said', 'History', 61000);
INSERT INTO instructor VALUES ('83821', 'Brandt', 'Comp. Sci.', 92000); -- High earner
INSERT INTO course VALUES ('CS-101', 'Intro to CS', 'Comp. Sci.', 4);
INSERT INTO course VALUES ('CS-315', 'Robotics', 'Comp. Sci.', 3);
INSERT INTO course VALUES ('BIO-101', 'Intro to Bio', 'Biology', 3);
INSERT INTO course VALUES ('FIN-201', 'Investment', 'Finance', 3);
INSERT INTO section VALUES ('CS-101', '1', 'Fall', 2024, 'Taylor', '3128', 'A');
INSERT INTO section VALUES ('CS-315', '1', 'Spring', 2025, 'Taylor', '3128', 'B');
INSERT INTO teaches VALUES ('10101', 'CS-101', '1', 'Fall', 2024);
INSERT INTO teaches VALUES ('83821', 'CS-315', '1', 'Spring', 2025);
INSERT INTO student VALUES ('00128', 'Zhang', 'Comp. Sci.', 102);
INSERT INTO student VALUES ('12345', 'Shankar', 'Comp. Sci.', 32);
INSERT INTO student VALUES ('76543', 'Brown', 'Comp. Sci.', 58);
INSERT INTO takes VALUES ('00128', 'CS-101', '1', 'Fall', 2024, 'A');
INSERT INTO takes VALUES ('12345', 'CS-315', '1', 'Spring', 2025, 'A');
INSERT INTO advisor VALUES ('00128', '10101'); -- Zhang advised by Srinivasan
INSERT INTO prereq VALUES ('CS-315', 'CS-101'); -- Robotics requires Intro to CS

--  Intermediate --
select name,salary
from instructor
where dept_name='Finance' and salary>80000;

select name
from instructor
where dept_name!='Comp. Sci.';

select i.name, d.dept_name, d.budget
from department d,instructor i
where d.dept_name=i.dept_name;

select s_ID
from advisor
where i_ID='10101';

--  Advance level ---

select s.name,t.course_id
from student s,takes t
where s.ID=t.ID;

select i.name
from instructor i
inner join teaches t
on t.ID=i.ID
inner join section s
on s.course_id=t.course_id
where  s.building='Taylor';


select c.title as course_title, co.title as prerec_title
from course c
inner join prereq p
on c.course_id=p.course_id
inner join course co
on co.course_id=p.prereq_id;


select name
from instructor 
where salary>(select salary 
               from instructor
               where name='Einstein');
               