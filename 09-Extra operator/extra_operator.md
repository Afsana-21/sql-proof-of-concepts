
EXTRA OPERATORS: will used to perform operation between two operands.
                 like,as,between,union,union all,intersect,except

Like: will return the result based on pattern-string
syntax: select* from table_name where column_name like pattern-string;
wild card function: %,_
% - will used to read zero or more character at time.
_ - wil read only one character

AS: will used to change table or column_name temporarely

BETWEEN: will return all values in between two range of values.
syntax: select * from table_name where column_name between start and end_range;

UNION: will return all values from both table but return only once which are duplicated.
syntax:select * from table union select * from table2;

UNION ALL: will return all values from both table with duplicates.
syntax: select * from table union all select * from table2;

INTERSECT: will return common values in both tables.
syntax: select * from table intersect select * from table2;

EXCEPT: will return all values from first table except common values with second table
syntax: select * from table except select * from table2;

