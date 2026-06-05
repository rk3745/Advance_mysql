create database window_function;

use window_function;

create table wn_func(
new_id int,
new_cat varchar(10)
);

insert into wn_func(new_id,new_cat)values
(100,'Agni'),
(200,'Agni'),
(500,'Dharti'),
(700,'Dharti'),
(200,'Vayu'),
(300,'Vayu'),
(500,'Vayu');

select * from wn_func;

# Sum:-
select new_id,new_cat,
sum(new_id)over(partition by new_cat) as 'Total' from wn_func;

# Min:-
select new_id,new_cat,
min(new_id)over(partition by new_cat) as 'Total' from wn_func;

# Max:-
select new_id,new_cat,
max(new_id)over(partition by new_cat) as 'Total' from wn_func;

# Avg:-
select new_id,new_cat,
avg(new_id)over(partition by new_cat) as 'Total' from wn_func;

# Count:-
select new_id,new_cat,
count(new_id)over(partition by new_cat) as 'Total' from wn_func;

# Partition by:-
select new_id,new_cat,
sum(new_id)over(partition by new_cat) as 'Total',
min(new_id)over(partition by new_cat) as 'Min',
max(new_id)over(partition by new_cat) as 'Max',
avg(new_id)over(partition by new_cat) as 'Average',
count(new_id)over(partition by new_cat) as 'Count'
from wn_func;

# Order by:-
select new_id,new_cat,
sum(new_id) over(order by new_id) as 'Total',
min(new_id) over(order by new_id) as 'Min',
max(new_id) over(order by new_id) as 'Max',
avg(new_id) over(order by new_id) as 'Average',
count(new_id) over(order by new_id) as 'Count'
from wn_func;

# Ranking_Function:-

# Row number:-
select new_id,
row_number() over(order by new_id) as 'ROW_NUMBER' from wn_func;

# Rank:-
select new_id,
row_number() over(order by new_id) as 'ROW_NUMBER',
rank() over(order by new_id) as 'RANK' from wn_func;

# Dense Rank:-
select new_id,
row_number() over(order by new_id) as 'ROW_NUMBER',
dense_rank() over(order by new_id) as 'RANK' from wn_func;

# Percent Rank:-
select new_id,
row_number() over(order by new_id) as 'ROW_NUMBER',
rank() over(order by new_id) as 'RANK',
dense_rank() over(order by new_id) as 'DENSE_RANK',
percent_rank() over(order by new_id) as 'PERCENT_RANK' from wn_func;

## Analytic Functions:-
# FIRST VALUE :
select new_id,
first_value(new_id) over(order by new_id) as 'FIRST_VALUE' from wn_func;

# LEAD VALUE :
select new_id,
lead(new_id) over(order by new_id) as 'LEAD' from wn_func;

# LAG VALUE :
select new_id,
lag(new_id) over(order by new_id) as 'FIRST_VALUE' from wn_func;

# LAST VALUE :
select new_id,
last_value(new_id) over(order by new_id) as 'LAST_VALUE' from wn_func;

