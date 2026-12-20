Aggregate Function:will convert the multiple cell information to single cell of information
                    sum(),min(),max(),avg(),count()

syntax: select agg(column_name) from table_name;

SUM(): will add the all number(+)
min(): will return the lowest values(doesn't work for strings)
max(): will return highest values(for string it counts str(lenghth))
avg(): will used to calculate the (sum of numbers/no of numbers)
count(): will count no. of cells contains the data.

also
count(*): will count no of rows in table
syntax: select count(*) from table_name;
                             

Keys: will used to establisg the connection between two or more tables
       Primary key, Foriegin key                             

PRIMARY KEY: will mention which column is avaulable to build the connection
             --> unique and not null
syntax: create table table_name(
        column_name1 datatype primary key,
        column_name2 datatype
        );                   

FORIGEIN KEY: will used to build the connection between two tables
syntax: create table table_name(
        column_name1 datatype,
        column_name2 datatype,
        column_name3 datatype,
        foreign key(column_name) referance table_name(column_name)
        );                   
      