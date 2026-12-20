Clauses: will used to extract the data from table based on condition
         where,orderby,limit,distinct,group by, having
             offset-->not clause

wHERE: will used to filter or grouping data based on condtion
syntax: select* from table_name where condition;

ORDER BY: will set the data into specific order i.e either asc or desc
syntax: select* from table_name order by column_name desc;

LIMIT: will select no. of rows from table top;
syntax: select* from table_name limit no.of records;

OFFSET:will skip the no.of records from top;
syntax: select * from table_name limit no.of records,offset no.of records_skip;

DISTINCT: distinct is used to remove duplicates values from the result and display only unique records
syntax: select distinct column_name from table_name;

GROUP BY:will used to group the data without condition also can perform extra operation in aggregate function
syntax: select column_name from table_name group by column_name;

HAVING:will used to perform the condition on grouping data
syntax: select column_name from table_name group by column_name having condition;

        