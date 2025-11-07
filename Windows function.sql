use exampledb;
select * from myemp;
select EMP_ID, FIRST_NAME, LAST_NAME, HIRE_DATE, DEP_ID, MIN(HIRE_DATE) OVER (partition by dep_id) first_person
from myemp order by dep_id;

with t as (select * from myemp)
select emp_id, first_name, dep_id from t;

select emp_id, first_name, last_name, salary, dep_id, avg(salary) over(partition by	dep_id) as avg_sal from myemp limit 10;
with t as(select emp_id, first_name, last_name, salary, dep_id, avg(salary) over(partition by dep_id) as avg_sal from myemp)
select * from t where salary > avg_sal;

select * from t;
select val, rank() over(order by val) as rnk from t;
select val, dense_rank() over(order by val) as rnk from t;

create table marks(id integer, name varchar(20), marks integer);
insert into marks values(1,'Tom',53),(2,'Sam', 67),(3,'Jan',34),(4,'Mary', 72),(5,'Harry',42),(6,'Larry',51);
select * from marks;
select id, name, marks, dense_rank() over(order by marks desc) as rnk from marks;

with t as(select emp_id, first_name, last_name, salary, dep_id, dense_rank() over(partition by dep_id order by salary desc) as rnk from myemp limit 20)
select * from t where rnk = 2;

select * from sales;
with CTE as(select sales_employee, fiscal_year, sale, lag(sale) over(partition by sales_employee order by fiscal_year) as prev_sales from sales)
select sales_employee, fiscal_year, sale, sale - prev_sale as difference from cte;

select * from trains;
with CTE as(select train_id, station, time, lead(time) over(partition by train_id order by time) as next_time from trains)
select train_id, station, subtime(next_time, time) as next_stop from CTE;

-- min and maximum salary for each department
select emp_id, first_name, last_name, salary, dep_id, min(salary) over(partition by dep_id) min_sal, max(salary) over(partition by dep_id) as max_sal 
from myemp limit 20;
select emp_id, first_name, last_name, salary, dep_id, min(salary) over w as min_sal, max(salary) over w as max_sal 
from myemp window w as(partition by dep_id);