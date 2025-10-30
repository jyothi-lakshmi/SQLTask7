
select * from employees_table;

-- create a view from employees_table Table
create view v_employee_details as
select fullname,age,gender from employees_table;

-- select data from view
select * from v_employee_details;

-- drop view
drop view v_employee_details;

create view v_employee_details as
select fullname,age,gender from employees_table;

select * from v_employee_details;

-- create or replace view
create or replace view v_employee_details as
select e_id,fullname,age,gender from employees_table;
-- created view v_highsalary

create view v_highsalary as
select emp.e_id,fullname,age,gender,location,salary from employees_table emp join salary sal on emp.e_id=sal.e_id where salary>=50000;

select * from v_highsalary;
-- updated data in view
update v_highsalary set salary=56000 where e_id=2;

-- updated value reflected in original table
select * from salary;
--  add a new column in base table and checked any change in view 
create view v_emp_det as 
select * from employees_table;
alter table employees_table add column email varchar(50);
-- Newly created column is not reflected inside th view
select * from v_emp_det;

-- replace the view then the changes are seen inside the view
create or replace view v_emp_det as 
select * from employees_table;
select * from v_emp_det;

update employees_table set email='abc@gmail.com' where e_id=1;
update employees_table set email='123@gmail.com' where e_id=2;
select * from v_emp_det;

-- using with check option
create or replace view v_location as
select e_id,fullname,age,gender,location from employees_table where location='banglore'
with check option;
insert into v_location value(8,'Kiran P',40,'male','Chennai');
select * from v_location;


create view v_jointables as
select emp.fullname,emp.age,emp.gender,sal.salary,(select count(d_id) from department) as total_dep from employees_table emp join department dep on dep.d_id=emp.d_id join salary sal on sal.e_id=emp.e_id;
select * from v_jointables;

create view v_emp_per_dep as
select dep.department,COUNT(emp.e_id) as employees_per_department from department dep left join 
employees_table emp on dep.d_id = emp.d_id group by dep.department;
select * from v_emp_per_dep;
