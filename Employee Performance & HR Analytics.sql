-- employee performance and hr analytics sql project
-- database creation, data insertion, and analytical queries

create database Employee_Performance_and_HR_Analytics;

use Employee_Performance_and_HR_Analytics;


create table departments(
  dept_id int primary key,
  dept_name varchar(25) not null,
  location varchar(25),
  manager_id int
);


create table employees(
  emp_id int primary key,
  fname varchar(25),
  lname varchar(25),
  gender varchar(10),
  hire_date date not null,
  dept_id int not null,
  job_role varchar(30) not null,
  emp_type varchar(15) not null,
  emp_status varchar(15) not null,
  salary int,
  bonus int,
  foreign key (dept_id) references departments(dept_id)
);


create table performance_reviews(
  review_id int primary key,
  emp_id int not null,
  review_date date not null,
  performance_score int check (performance_score between 1 and 5),
  foreign key (emp_id) references employees(emp_id)
);


show tables;

insert into departments (dept_id, dept_name, location, manager_id) 
values
(1, 'hr', 'chennai', 101),
(2, 'finance', 'bangalore', 102),
(3, 'engineering', 'hyderabad', 103),
(4, 'sales', 'mumbai', 104),
(5, 'marketing', 'pune', 105),
(6, 'operations', 'chennai', 106),
(7, 'support', 'kochi', 107),
(8, 'data', 'bangalore', 108),
(9, 'quality', 'coimbatore', 109),
(10, 'admin', 'delhi', 110);

select * from departments;

insert into employees
(emp_id, fname, lname, gender, hire_date, dept_id, job_role, emp_type, emp_status, salary, bonus)
values
(1001,'arun','kumar','male','2021-01-15',1,'hr executive','full-time','active',450000,20000),
(1002,'priya','sharma','female','2021-02-10',2,'accountant','full-time','active',550000,30000),
(1003,'rahul','verma','male','2021-03-05',3,'software engineer','full-time','active',750000,50000),
(1004,'neha','singh','female','2021-04-12',4,'sales executive','contract','active',450000,200),
(1005,'vijay','nair','male','2021-05-20',5,'marketing analyst','full-time','active',500000,25000),

(1006,'anita','roy','female','2021-06-18',6,'operations lead','full-time','active',650000,40000),
(1007,'suresh','patel','male','2021-07-22',7,'support engineer','contract','active',450000,40000),
(1008,'meena','das','female','2021-08-14',8,'data analyst','full-time','active',700000,45000),
(1009,'ravi','menon','male','2021-09-09',9,'qa engineer','full-time','active',520000,20000),
(1010,'kavya','iyer','female','2021-10-30',10,'admin officer','full-time','active',480000,15000),

(1011,'ajay','reddy','male','2022-01-11',3,'software engineer','full-time','active',760000,52000),
(1012,'pooja','mehta','female','2022-02-19',8,'data analyst','full-time','active',720000,48000),
(1013,'manoj','gupta','male','2022-03-08',4,'sales manager','full-time','active',680000,35000),
(1014,'rekha','pillai','female','2022-04-16',1,'hr manager','full-time','active',700000,50000),
(1015,'deepak','joshi','male','2022-05-25',2,'finance analyst','full-time','active',600000,30000),

(1016,'swathi','rao','female','2022-06-12',6,'operations analyst','contract','active',450000,40000),
(1017,'naveen','shetty','male','2022-07-21',7,'support lead','full-time','active',550000,20000),
(1018,'aishwarya','kulkarni','female','2022-08-30',5,'seo specialist','full-time','active',480000,18000),
(1019,'harish','bansal','male','2022-09-17',9,'qa lead','full-time','active',600000,35000),
(1020,'divya','malik','female','2022-10-05',10,'office admin','full-time','active',420000,12000),
(1021,'rohit','aggarwal','male','2023-01-09',3,'backend developer','full-time','active',780000,55000),
(1022,'sneha','kapoor','female','2023-02-14',8,'business analyst','full-time','active',740000,50000),
(1023,'amit','tandon','male','2023-03-18',4,'regional sales','contract','active',450000,40000),
(1024,'nisha','chatterjee','female','2023-04-22',1,'hr analyst','full-time','active',520000,20000),
(1025,'lokesh','yadav','male','2023-05-11',2,'cost analyst','full-time','active',580000,25000),
(1026,'sonal','gupta','female','2024-01-07',8,'data scientist','full-time','active',900000,70000),
(1027,'imran','khan','male','2024-02-15',3,'ml engineer','full-time','active',880000,65000),
(1028,'keerthi','n','female','2024-03-19',6,'process manager','full-time','active',720000,45000),
(1029,'tarun','saxena','male','2024-04-23',5,'brand strategist','full-time','active',620000,30000),
(1030,'pallavi','deshmukh','female','2024-05-29',7,'support analyst','contract','active',450000,40000),
(1031,'vikas','pandey','male','2025-01-05',3,'full stack dev','full-time','active',820000,60000),
(1032,'shruti','joshi','female','2025-02-12',8,'senior analyst','full-time','active',780000,55000),
(1033,'ankit','mishra','male','2025-03-10',4,'sales consultant','contract','active',450000,40000),
(1034,'renuka','s','female','2025-04-01',1,'hr partner','full-time','active',650000,40000),
(1035,'karthik','v','male','2025-05-08',2,'finance lead','full-time','active',750000,50000),
(1036,'sandeep','malhotra','male','2021-11-12',3,'software developer','full-time','resigned',720000,30000),
(1037,'lakshmi','narayanan','female','2021-12-03',1,'hr coordinator','full-time','active',480000,15000),
(1038,'mohit','jain','male','2022-01-27',2,'financial analyst','full-time','resigned',600000,25000),
(1039,'anjali','kulkarni','female','2022-02-16',8,'data analyst','full-time','active',710000,40000),
(1040,'pradeep','choudhary','male','2022-03-22',4,'sales executive','contract','active',450000,40000),

(1041,'kiran','mathew','male','2022-04-11',6,'operations executive','full-time','active',540000,20000),
(1042,'shilpa','hegde','female','2022-05-09',5,'content strategist','full-time','resigned',520000,18000),
(1043,'ramesh','iyengar','male','2022-06-14',9,'qa analyst','full-time','active',500000,15000),
(1044,'poornima','r','female','2022-07-28',7,'support specialist','contract','active',450000,40000),
(1045,'arvind','kapoor','male','2022-08-19',10,'admin supervisor','full-time','active',460000,12000),

(1046,'deepthi','menon','female','2022-09-07',8,'business analyst','full-time','resigned',680000,35000),
(1047,'sunil','awasthi','male','2022-10-21',3,'java developer','full-time','active',770000,50000),
(1048,'megha','bhatt','female','2022-11-30',1,'talent partner','full-time','active',620000,30000),
(1049,'vinod','naik','male','2022-12-18',6,'logistics planner','full-time','resigned',580000,22000),
(1050,'ritu','shah','female','2023-01-06',2,'accounts executive','full-time','active',530000,20000),

(1051,'akash','singhania','male','2023-02-17',4,'key account manager','full-time','active',690000,35000),
(1052,'pavithra','gowda','female','2023-03-25',8,'reporting analyst','full-time','active',650000,28000),
(1053,'nilesh','desai','male','2023-04-14',5,'digital marketer','contract','resigned',450000,40000),
(1054,'sarika','mahajan','female','2023-05-09',7,'customer success','full-time','active',480000,16000),
(1055,'rohan','bhargava','male','2023-06-18',9,'test engineer','full-time','active',510000,18000),

(1056,'monica','fernandes','female','2023-07-03',10,'office coordinator','full-time','resigned',450000,12000),
(1057,'harpreet','singh','male','2023-08-22',3,'devops engineer','full-time','active',820000,60000),
(1058,'kavitha','selvam','female','2023-09-15',1,'hr operations','full-time','active',500000,20000),
(1059,'gautam','roy','male','2023-10-10',6,'process analyst','full-time','resigned',600000,25000),
(1060,'isha','bose','female','2023-11-29',8,'product analyst','full-time','active',720000,45000),

(1061,'sachin','kuldeep','male','2024-01-08',4,'territory manager','full-time','active',710000,38000),
(1062,'anusha','mishra','female','2024-02-14',2,'budget analyst','full-time','resigned',590000,24000),
(1063,'rahul','sengupta','male','2024-03-27',9,'quality auditor','full-time','active',560000,20000),
(1064,'swetha','krishnan','female','2024-04-19',5,'campaign manager','full-time','active',630000,30000),
(1065,'amitabh','tripathi','male','2024-05-31',7,'support manager','full-time','resigned',610000,26000),

(1066,'nithya','prakash','female','2024-06-12',1,'employee relations','full-time','active',540000,22000),
(1067,'vikram','sood','male','2024-07-24',3,'ui developer','full-time','active',760000,52000),
(1068,'preethi','nair','female','2024-08-16',8,'insights analyst','full-time','active',700000,40000),
(1069,'alok','mukherjee','male','2024-09-09',6,'supply planner','full-time','resigned',640000,30000),
(1070,'shraddha','patil','female','2024-10-28',10,'admin executive','full-time','active',470000,14000),

(1071,'yogesh','bhonde','male','2024-11-18',4,'sales trainer','contract','active',450000,40000),
(1072,'sowmya','ranganathan','female','2024-12-07',2,'compliance analyst','full-time','active',610000,26000),
(1073,'manish','arora','male','2025-01-13',3,'cloud engineer','full-time','active',850000,65000),
(1074,'harini','subramanian','female','2025-02-21',8,'senior data analyst','full-time','active',780000,55000),
(1075,'keshav','pandit','male','2025-03-11',5,'growth marketer','full-time','resigned',640000,30000),
(1076,'neelima','varma','female','2025-04-04',1,'hr business partner','full-time','active',690000,42000),
(1077,'arjun','malik','male','2025-05-19',9,'automation tester','full-time','active',600000,28000),
(1078,'meenakshi','iyer','female','2025-06-07',6,'operations manager','full-time','active',750000,50000),
(1079,'saurabh','mittal','male','2025-07-15',7,'technical support','contract','resigned',450000,40000),
(1080,'pallav','joshi','male','2025-08-26',10,'facility admin','full-time','active',480000,15000),
(1081,'nandini','chopra','female','2025-09-03',2,'risk analyst','full-time','active',670000,32000),
(1082,'ashok','balan','male','2025-10-14',3,'system architect','full-time','active',920000,75000),
(1083,'ritika','sehgal','female','2025-11-22',4,'channel sales','full-time','active',660000,30000),
(1084,'senthil','kumar','male','2025-12-05',6,'warehouse lead','full-time','resigned',580000,22000),
(1085,'tanvi','kulshreshtha','female','2025-12-20',8,'analytics consultant','full-time','active',800000,60000),
(1086,'prasanna','venkatesh','male','2021-02-08',3,'application developer','full-time','active',740000,42000),
(1087,'madhuri','kulkarni','female','2021-06-17',1,'hr generalist','full-time','resigned',520000,20000),
(1088,'siddharth','mehra','male','2022-03-29',2,'tax consultant','contract','active',450000,40000),
(1089,'anjana','menon','female','2022-08-11',8,'data quality analyst','full-time','active',660000,30000),
(1090,'roopesh','hegde','male','2023-01-23',6,'operations supervisor','full-time','resigned',610000,25000),

(1091,'bhavana','joshi','female','2023-05-14',5,'social media manager','full-time','active',540000,22000),
(1092,'karthikeyan','subramaniam','male','2023-09-06',9,'manual tester','full-time','active',500000,18000),
(1093,'sheetal','agrawal','female','2024-02-27',4,'inside sales','contract','active',450000,40000),
(1094,'anirudh','basu','male','2024-07-18',7,'customer support lead','full-time','resigned',580000,24000),
(1095,'revathi','raman','female','2024-11-09',10,'administration officer','full-time','active',490000,16000),

(1096,'shyam','krishnan','male','2025-01-20',3,'software tester','full-time','active',620000,28000),
(1097,'pooja','saxena','female','2025-03-04',8,'analytics specialist','full-time','active',760000,52000),
(1098,'manjunath','gowda','male','2025-04-16',6,'supply chain analyst','full-time','resigned',650000,30000),
(1099,'radhika','naidu','female','2025-06-02',1,'learning coordinator','full-time','active',510000,19000),
(1100,'vivek','chatterjee','male','2025-08-21',2,'financial controller','full-time','active',820000,60000);


select * from employees;

insert into performance_reviews
(review_id, emp_id, review_date, performance_score)
values
(1,1001,'2022-06-30',4),
(2,1002,'2022-06-30',3),
(3,1003,'2022-06-30',5),
(4,1004,'2022-06-30',3),
(5,1005,'2022-06-30',4),
(6,1006,'2023-01-15',3),
(7,1007,'2023-01-15',3),
(8,1008,'2023-01-15',5),
(9,1009,'2023-01-15',4),
(10,1010,'2023-01-15',3),
(11,1011,'2023-06-30',5),
(12,1012,'2023-06-30',4),
(13,1013,'2023-06-30',3),
(14,1014,'2023-06-30',5),
(15,1015,'2023-06-30',4),
(16,1016,'2024-01-10',2),
(17,1017,'2024-01-10',3),
(18,1018,'2024-01-10',4),
(19,1019,'2024-01-10',5),
(20,1020,'2024-01-10',3),
(21,1021,'2024-06-30',5),
(22,1022,'2024-06-30',4),
(23,1023,'2024-06-30',4),
(24,1024,'2024-06-30',3),
(25,1025,'2024-06-30',4),
(26,1003,'2024-12-31',5),
(27,1008,'2024-12-31',4),
(28,1011,'2024-12-31',5),
(29,1014,'2024-12-31',4),
(30,1019,'2024-12-31',5),
(31,1021,'2025-03-31',4),
(32,1022,'2025-03-31',5),
(33,1024,'2025-03-31',4),
(34,1025,'2025-03-31',3),
(35,1026,'2025-03-31',5),
(36,1030,'2025-06-30',2),
(37,1032,'2025-06-30',4),
(38,1033,'2025-06-30',3),
(39,1034,'2025-06-30',5),
(40,1035,'2025-06-30',4),
(41,1047,'2025-09-30',5),
(42,1052,'2025-09-30',4),
(43,1057,'2025-09-30',5),
(44,1060,'2025-09-30',4),
(45,1067,'2025-09-30',5),
(46,1073,'2025-12-31',5),
(47,1074,'2025-12-31',4),
(48,1082,'2025-12-31',5),
(49,1096,'2025-12-31',4),
(50,1100,'2025-12-31',5);

select * from performance_reviews;


-- Q1: Retrieve all active employees with full name, department, and job role
select emp_id,concat(fname,' ',lname) as full_name,dept_id,job_role 
from employees
where emp_status='active';

-- Q2: Employees hired after 1st January 2023
select emp_id,fname,hire_date,job_role,emp_status 
from employees
where hire_date > '2023-01-01';


-- Q3. Display employees whose salary is between 500000 and 700000 (inclusive)
select emp_id,concat(fname,' ',lname) as full_name,job_role,salary
from employees
where salary  
between 500000 and 700000;

-- Q4. Filtering contract employees in Sales and Support departments
select emp_id,concat(fname,' ',lname) as full_name ,emp_type,dept_name,salary
from employees e
join departments d on e.dept_id = d.dept_id
where e.emp_type='contract'
and d.dept_name in ('sales','support');


-- Q5. List employees ordered by salary in descending order.
select emp_id,fname,job_role,emp_type,salary
from employees
order by salary desc,emp_id;

-- Q6. Find the total number of employees in the company.
select count(*) as total_employees from employees;

-- Q7. Calculate the average salary of all active employees.
select avg(salary) as average_salary 
from employees
where emp_status ='active';

-- Q8. Find the minimum, maximum, and average salary for each department.
select d.dept_name,min(salary) as minimum_salary,max(salary) as maximum_salary,
round(avg(salary) ,2) as average_salary 
from employees e join departments d
on e.dept_id = d.dept_id
group by d.dept_name;


-- Q9. Count how many employees are Active vs Resigned.
select emp_status,count(*) as employee_count
from employees
group by emp_status;


-- Q10. Show department-wise employee count.
select d.dept_name,count(*) as employee_count 
from employees e
join departments d
on e.dept_id = d.dept_id
group by d.dept_name
order by employee_count desc;

-- Q11. Find departments where the average salary is greater than 600000.
select d.dept_name,avg(e.salary) as average_salary
from employees e join departments d
on e.dept_id = d.dept_id
group by d.dept_name
having avg(e.salary) >600000;


-- Q12 Display job roles that have more than 5 employees.
select job_role,count(*) as employee_count 
from employees
group by job_role
having count(*) >5;


-- Q13. Display employee full name, department name, job role, and location.
select concat(e.fname,' ',e.lname) as full_name,d.dept_name,e.job_role,d.location
from employees e join departments d
on e.dept_id = d.dept_id;

-- q14. list all employees along with their latest performance score (if available)
select
    e.emp_id,
    concat(e.fname, ' ', e.lname) as full_name,
    e.job_role,
    p.performance_score
from employees e
left join performance_reviews p
  on e.emp_id = p.emp_id
 and p.review_date = (
        select max(pr.review_date)
        from performance_reviews pr
        where pr.emp_id = e.emp_id
 );


-- Q15 show department-wise average performance score
select d.dept_name,round(avg(p.performance_score),2) as avg_performance_score
from performance_reviews p join employees e
on p.emp_id= e.emp_id
join departments d
on e.dept_id =d.dept_id 
group by d.dept_name;


-- Q16 find employees whose salary is higher than the overall average salary
select emp_id,concat(fname,' ',lname) as full_name,salary
from employees
where salary>(select avg(salary) from employees);


-- Q17 list employees who have the highest salary in their department
select e.emp_id,d.dept_name,e.salary
from employees e join departments d
on e.dept_id = d.dept_id
where e.salary=(select max(e1.salary) 
from employees e1 
where e1.dept_id=e.dept_id);


-- Q18 find departments that have at least one employee with a performance score of 5
select distinct d.dept_name
from employees e join performance_reviews p
on e.emp_id= p.emp_id
join departments d
on e.dept_id = d.dept_id
where performance_score=5;


-- Q19 classify employees into salary bands (low, medium, high) using case
select emp_id,concat(fname,' ',lname) as full_name,salary,
case
	when salary <500000 then 'Low'
    when salary between 500000 and 700000 then 'Medium'
    when salary > 700000 then 'High'
    else null
end as salary_band
from employees;


-- Q20 categorize performance scores as excellent, good, average, or poor using case
select e.emp_id,concat(e.fname,' ',e.lname) as full_name,e.job_role,p.performance_score,
case
	when p.performance_score =1 then 'Poor'
    when p.performance_score in (2,3) then 'Average'
    when p.performance_score =4 then 'Good'
    when p.performance_score=5 then 'Excellent'
    else null
end as performance_category
from employees e left join performance_reviews p
on e.emp_id =p.emp_id;


-- Q21 create a bonus eligibility flag based on performance score and employee status
select e.emp_id,p.performance_score,
case
	when p.performance_score >= 4 then 'eligible'
    else 'not eligible'
end as bonus_eligibility
from employees e left join performance_reviews p
on e.emp_id = p.emp_id
where emp_status='active';


-- Q22 rank employees by salary within each department using window functions
select e.emp_id , d.dept_name,e.salary,
rank () over(partition by d.dept_name order by e.salary desc) as salary_rank
from employees e join departments d
on e.dept_id=d.dept_id;


-- Q23 identify all top performance review records (score = highest) within each department
select dept_name,emp_id,performance_score
from (
select d.dept_name,e.emp_id,p.performance_score,
rank() over(partition by d.dept_name order by p.performance_score desc) as perf_rank
from employees e join performance_reviews p 
on  e.emp_id=p.emp_id
join departments d
on e.dept_id= d.dept_id)t
where perf_rank=1;


-- Q24 calculate the running average salary ordered by hire date
select emp_id,job_role,hire_date,
avg(salary) over(order by hire_date
rows between unbounded preceding and current row
) as running_average_salary 
from employees;


-- Q25 compare each employee’s salary with the department average salary using window functions
select emp_id,dept_id,salary,
avg(salary) over(partition by dept_id) as department_average_salary
from employees;