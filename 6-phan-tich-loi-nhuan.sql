create table "Xuat sac 2".departments (
    dept_id serial primary key,
    dept_name varchar(100)    
);

INSERT INTO "Xuat sac 2".departments (dept_name)
VALUES
('Sales'),
('Marketing'),
('Human Resources'),
('IT'),
('Finance'),
('Research and Development');


create table "Xuat sac 2".employees (
    emp_id serial primary key,
    emp_name varchar(100),
    dept_id int references "Xuat sac 2".departments(dept_id),
    salary numeric(10, 2),
    hire_date date
);

INSERT INTO "Xuat sac 2".employees (emp_name, dept_id, salary, hire_date)
VALUES
('Nguyen Van A', 1, 1500.00, '2021-03-15'),
('Tran Thi B', 1, 1800.00, '2022-06-10'),
('Le Van C', 2, 2000.00, '2020-11-05'),
('Pham Thi D', 2, 2200.00, '2023-02-18'),
('Hoang Van E', 3, 1700.00, '2021-08-23'),
('Vu Thi F', 3, 1650.00, '2019-04-01'),
('Doan Van G', 4, 2500.00, '2022-01-12'),
('Nguyen Thi H', 4, 2700.00, '2023-09-05'),
('Bui Van I', 5, 2300.00, '2020-07-20'),
('Pham Van K', 5, 2450.00, '2024-01-17'),
('Tran Thi L', 6, 2600.00, '2022-05-09'),
('Le Van M', 6, 2750.00, '2023-03-14');

create table "Xuat sac 2".projects (
    project_id serial primary key,
    project_name varchar(100),
    dept_id int references "Xuat sac 2".departments(dept_id)
);

INSERT INTO "Xuat sac 2".projects (project_name, dept_id)
VALUES
('CRM System Upgrade', 1),
('Customer Outreach Campaign', 2),
('Employee Onboarding Portal', 3),
('Cloud Migration Initiative', 4),
('Annual Financial Audit', 5),
('AI Product Research', 6),
('Market Analysis 2025', 2),
('Cybersecurity Enhancement', 4),
('Budget Optimization', 5),
('Prototype Development', 6);


select e.emp_name as "Tên nhân viên", d.dept_name as "phòng ban", e.salary as "Lương"
from "Xuat sac 2".employees as e 
    left join "Xuat sac 2".departments as d on e.dept_id = d.dept_id

---------

select sum(salary) as "Tổng quỹ lương toàn công ty", avg(salary) as "Mức lương trung bình", max(salary) as "Lương cao nhất", min(salary) as "Lương thấp nhất", count(emp_id) as "Số nhân viên"
from "Xuat sac 2".employees 

---------

select d.dept_name as "Phòng ban", round(avg(e.salary), 2) as "Lương trung bình của từng phòng ban"
from "Xuat sac 2".employees as e 
    left join "Xuat sac 2".departments as d on e.dept_id = d.dept_id
group by d.dept_name
having avg(e.salary) > 15000000

----------

select p.project_name as "Danh sách dự án", d.dept_name as "Phòng ban phụ trách", e.emp_name as "Nhân viên"
from "Xuat sac 2".projects p
    join "Xuat sac 2".departments d on p.dept_id = d.dept_id
        join "Xuat sac 2".employees e on e.dept_id = d.dept_id

----------

select e.emp_name as "Tên nhân viên", d.dept_name as "Phòng ban", e.salary as "Lương"
from "Xuat sac 2".employees e 
    join "Xuat sac 2".departments d on e.dept_id = d.dept_id
where salary = (
    select max(e.salary) 
    from "Xuat sac 2".employees e2
    where e2.dept_id = e.dept_id
)

-------------

select dept_id 
from "Xuat sac 2".employees
union
select dept_id 
from "Xuat sac 2".projects

select dept_id 
from "Xuat sac 2".employees
intersect
select dept_id 
from "Xuat sac 2".projects

