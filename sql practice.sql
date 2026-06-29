CREATE TABLE demo.Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    experience INT
);


INSERT INTO demo.Employees (emp_id, name, department, salary, experience) VALUES
(101, 'Alice',   'HR',       50000, 2),
(102, 'Bob',     'IT',       70000, 5),
(103, 'Charlie', 'IT',       80000, 6),
(104, 'David',   'Finance',  60000, 4),
(105, 'Eva',     'HR',       55000, 3),
(106, 'Frank',   'IT',       75000, 4),
(107, 'Grace',   'Finance',  65000, 5),
(108, 'Helen',   'HR',       52000, 2),
(109, 'Ivan',    'IT',       80000, 7),
(110, 'Jack',    'Finance',  62000, 3);


-- Display all employees.
select * from demo.Employees;

-- Display only name and salary.
select name,salary from demo.Employees;

-- Find employees whose salary is greater than 60000.
select * from demo.Employees
where salary > 60000;

-- Display employees from the Finance department.
select * from demo.Employees
where department = "Finance";

-- Sort employees by salary in descending order.

select * from demo.Employees
order by Salary desc;

-- Count employees in each department.

select count(*) from demo.Employees
group by department;

-- Find the highest salary in each department.
select * from demo.Employees
group by department



-- Find the highest salary in each department.
select max(salary) from demo.Employees
group by department

-- Find employees earning more than the average salary
select * from demo.Employees
where salary > ( select avg(salary) from demo.Employees);

-- Find the second-highest salary.
select * from(
	select * ,
    dense_rank() over (
    order by salary desc
    ) as salary_rank
    from demo.employees
)t
where salary_rank =2;

-- Find departments having more than 2 employees

select count(*) as count_sal , department from demo.Employees
group by department
having count_sal > 2;



