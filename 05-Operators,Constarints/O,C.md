Operators: will used to perform operation between the operands.
            arithmetic,relational,logical,membership,identify

Arithmetic: will used to perform mathmetical operations.
             +,-,*,/,%            

Relational: will used to compare the two values
             =,<,>,<=,>=,!= or <>

Logical: will check the condition is true or false
           AND,OR,NOT

Membership: will check the value is present or not in group of values
             in,notin

Identify: will used to comapre address
          is,isnot


Constraints: will check the conditions before enter data  into table. or
            will send the data into table after checking the condtion
            unique,not null, check, deafault,auto_increment,

UNIQUE: will not accepts the duplicates
        will accepts the null values
syntax: create table table_name(
        column_name datatype unique
);

NOT NULL: will not accepts the null values
          will accepts the duplicates
syntax:   create table table_name(
        column_name datatype not null
);        


"""unique, not null are fixed constraints or pre-defined constraints
check,default,auto-increment are user defined constraints"""


CHECK: will send the data into column after validating the condition
syntax:   create table table_name(
        column_name datatype check(condition)
);


DEFAULT: will send value automatically when cell is null;
syntax:   create table table_name(
        column_name datatype default "value"
);  


AUTO-INCREMENT: will assign numbers to row by default 1 to no.of rows
syntax:   create table table_name(
        column_name datatype unique auto_increment
); 

