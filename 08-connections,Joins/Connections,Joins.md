
To check connection between tables which methods are used and how?
 drop
 insert
 DROP: it is performed on main table
       [if main table is deleted than there is no connection]
 INSERT: is is performed on sub table
        [if data is insertes in sub table without referance column of main table, then there is no connection]      


Joins: will used to extract the data from two or more tables   
        inner join,left join,right join,outer join,cross join,self join,natural join

INNER JOIN: will return comman values from both tables
syntax: select * from table1 inner join table2 on table1.column_name=table2.column_name;

LEFT JOIN: will resturn all values from left table and common values from right table
syntax: select * from table1 left join table2 on table1.column_name=table2.column_name;

RIGHT JOIN: will return all values from right table and common values from left table
syntax: select * from table1 right join table2 on table1.column_name=table2.column_name;

OUTER JOIN: will return all values from both tables 
            left join+ union+ right join
syntax: select * from table1 left join table2 on table1.column_name=table2.column_name
        union
        select * from table1 right join table2 on table1.column_name=table2.column_name;

"" union -remove all duplicate data
   union all -it returns all values including duplicate values"""

CROSS JOIN: will assign each and every row in the first table with each and every in second table i.e cartisian product
syntax: select * from table1 cross join table2;

SELF JOIN:it has two cases, keywoard= join
with-condition: By default returns inner join
syntax:select * from table1  join table2 on table1.column_name=table2.column_name;
without-condition: By default return cross join
syntax: select * from table1 cross join table2;
--> self join used mainly perform on single table
select * from table1 as name join table1;

Natural Join:By deafult inner join, but it will remove duplicate columns automatically
Syntax: select* from table1 natural join table2;



