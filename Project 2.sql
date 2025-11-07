use assignment;
create table employee (empid integer, fname varchar(30), lname varchar(30), deptno tinyint, salary decimal(10,2));

insert into employee values(100,'Jon','Hamm',10,2000);
insert into employee values(200,'Tom','Cruise', 10, 3000),(300,'Hugh','Laurie',20,7500),(400,'Tom','Hanks',30,750);      
insert into employee values(500,'Johnny','Depp', 20, 1300),(600,'Hugh','Grant',30,850),(700,'Ben','Affleck',30,75),(800,'George','Clooney',10,10000);
insert into employee values(900,'Henry',Null, 10, 3000),(1000,'Gregory','House',20,3500);
insert into employee values(1100,'Jean','Hackman',10,2700);
select * from employee where deptno = 10 and salary > 3000;

-- Number of students graduated from first class and distinction;
select * from students;
select count(marks) from students where marks between 50 and 60;
select count(marks) from students where marks between 80 and 100;

-- List of city names from station with evenID numbers
select * from station;
select distinct city from station where mod(id,2) = 0;

-- Difference between total number of city entries
select count(city) as N1 from station;
select count(distinct city) as N2 from station;
select count(city) - count(distinct city) as difference from station;

-- List of city names regarding vowels
select distinct city from station where left(city,1) in ('a','e','i','o','u');
select distinct city from station where right(city,1) in ('a','e','i','o','u');

select distinct city from station where city like 'a%a' or city like 'a%e' or city like 'a%i' or city like 'a%o' or city like 'a%u'  
or city like 'e%a' or city like 'e%e' or city like 'e%i'or city like 'e%o' or city like 'e%u'
or city like 'i%a' or city like 'i%e' or city like 'i%i' or city like 'i%o' or city like 'i%u' 
or city like 'o%a' or city like 'o%e' or city like 'o%i' or city like 'o%o' or city like 'o%u' 
or city like 'u%a' or city like 'u%e' or city like 'u%i' or city like 'u%o' or city like 'u%u';

select distinct city from station where city not like 'a%' or city not like 'e%'
or city not like 'i%' or city not like 'o%' or city not like 'u%';

select distinct city from station where city not like '(aeiou)%' or city not like '%(aeiou)';

select * from emp;
Select concat(first_name, ' ', last_name) as name, salary, hire_date from emp
where salary > 2000
order by salary desc;

-- Company spend every month on salaries for each department
select * from employee;
select deptno, sum(salary)
from employee
group by deptno;


-- CITY table have a Population larger than 100000. 
CREATE TABLE `city` (
  `id` int(11) DEFAULT NULL,
  `name` varchar(17) DEFAULT NULL,
  `countrycode` varchar(3) DEFAULT NULL,
  `district` varchar(30) DEFAULT NULL,
  `population` int(11) DEFAULT NULL
);
INSERT INTO `city` VALUES (6,'Rotterdam','NLD','Zuid-Holland',593321),(3878,'Scottsdale','USA','Arizona',202705),(3965,'Corona','USA','California',124966),(3973,'Concord','USA','California',121780),(3977,'Cedar Rapids','USA','Iowa',120758),(3982,'Coral Springs','USA','Florida',117549),(4054,'Fairfield','USA','California',92256),(4058,'Boulder','USA','Colorado',91238),(4061,'Fall River','USA','Massachusetts',90555),(1613,'Neyagawa','JPN','Osaka',257315),(1630,'Ageo','JPN','Saitama',209442),(1661,'Sayama','JPN','Saitama',162472),(1681,'Omuta','JPN','Fukuoka',142889),(1739,'Tokuyama','JPN','Yamaguchi',107078);
select count(population) from city
where population > 100000;

select * from city;
select sum(population) 
from city
where district = "california";

select avg(population)
from city
where countrycode ='NLD' or 'USA' OR 'JPN'
group by district;


-- 11. Find the ordernumber, status, customernumber, customername and comments for all orders that are ‘Disputed = [table: orders, customers]
Select * from orders;
Select * from customers;
select O.orderNumber, O.status, C.customerName, C.customerNumber, O.Comments 
from orders as O
Left join Customers C
on O.customerNumber = C.customerNumber;



select * from employee order by salary desc limit 2,1;

select * from employee;
select empid, fname, salary, rank() over( order by (salary) desc) "rank" from employee;









