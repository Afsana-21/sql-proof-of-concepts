DDL- Data Definition Language
 -DDL is a collection of SQL commands used to create,modify,rename and delete the archetecture of database objects such as database and tables.
 -will used to perform operation on databases and table architecture.
 commands- Create,Alter,Rename,Truncate,drop

CREATE: To create table or databases
ex: create database database_name;
ex: create table table_name(
     column_name datatype,
     column_name datatype            
    )

ALTER:It can add,modify,rename and delete the columns
    add column,rename coumn,drop colum,modify column
    add column: at last,at midddle,at first 
       at last- alter table table_name add column colimn_name datatype;
       at middle- alter table table_name add column colimn_name datatype after existing column;
       at first- alter table table_name add column colimn_name datatype first;   
    rename:used to rename the column
       alter table table_name rename column old_column_name to new_column_name;
    drop column:used to delete the column
       alter table table_name drop column column_name;
    modify column:used to change the datatype of the column
        alter table table_name modify column column_name new_data_type;


RENAME: will used to to change the table name
       rename table old_table_name to new_table_name;

TRUNCATE: will used to remove all records from a table except tanle architecture
           truncate table table_name;

DROP: will used to delete permanently a databse or table including structure and all data
       drop table table_name;                  