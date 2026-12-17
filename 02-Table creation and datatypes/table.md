
Create databse:  create databse databse_name;

Display databse: show databses;

Display Tables: show tables;

Select database: use database_name;


create table: 
create table table_name(
   column_name datatype,
   coilumn_name datatype            
)

Display table: select * from table_name;

what is datatype and types?
 -will identify the type of data 
  number,string,datatime

Explain Number datatype?
 -will accepts the numerical type of data
 int,bigint,float,double,decimal
 int: will store numbers without decimal >4bytes
 bigint: will store numbers without decimal >8bytes
 float: will store numbers with decimal >4bytes
        stores 5 values after decimal point
 double: will store numbers with decimal >8bytes
         stores 15 values after decimal point
 decimal(s,p): will store numbers with decimal
                will used to select no.of values after decimal.

Explain String datatype?
 -will accepts text type of data or collection of character
 varchar(),char(),text
 varchar(size): will store text type of data ,255
 char(size): will store text type of data ,255 but fixed size
 text: will used to store the text type of data ,more than 255

Explain date datatype?
 -will used to store date and time type of data
  date,time,datetime
  date: will store date type of data "yyyy-mm-dd"
  time: will store time type of data "hh:mm:ss"
  datetime: will store date and time type of data  "yyyy-mm-dd hh:mm:ss"

