-- You have a table and want to see all of the data in it.
-- USe the * symbol in order to retrieve all the data within the table
SELECT * 
    FROM emp;

-- You have a table and want to see only rows that satisfy a specific condition.
-- Use the where clause when you want to filter for certain conditions like id's names, price etc
select * 
	from emp
 where empno = 7788;

-- You want to return rows that satisfy multiple conditions.
-- If you want to find rows that satisfy multiple conditions you need to utilize clauses like AND or OR.
select * 
    FROM emp
WHERE deptno = 10 or comm is not null OR (deptno = 20 and sal <= 2000);

--You have a table and want to see values for specific columns rather than for all the columns.
-- In this situation instead of using * you type out the specific columns you wish to see
select ename, comm
    from emp;

-- You would like to change the names of the columns that are returned by your query
-- so they are more readable and understandable. Consider this query that returns the
-- salaries and commissions for each employee:
-- Use alias
select sal as salary, comm as commissions
    from emp;

-- You have used aliases to provide more meaningful column names for your result set
-- and would like to exclude some of the rows using the WHERE clause. However, your
-- attempt to reference alias names in the WHERE clause fails:
-- By wrapping query as an inline view you can reference alliased columns

select *
    from (
        select sal as salary, comm as commissions
            from emp
    ) x
    where salary < 5000;