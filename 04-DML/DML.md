DML-Data Manipulation Language
 -will used to perform operation on table data
 commands- insert,delete,update

INSERT: will add a new data i.e record to table data
        single record, multiple record, selected column
        single record-
             insert into table_name values(v1,v2,v3..);
        Multiple record-
             insert into table_name values(v1,v2,v3..),(v1,v2,v3..);
        selected column-
             insert into table_name(col_name1,col_name2) values(v1,v2);


"""
  Before using update or delete we need t disable secuity option
      set sql_safe_updates=0;        
"""             

UPDATE: will used to modify the existing column
        single column, multiple column, update on null column
    single column-
         update table_name set column_name=new_data where condition;
    mutiple column-
         update table_name set  column_name=new_data, column_name=new_data where condition;
    update on null column-
         update table_name set  column_name=new_data where column_name is null;        


DELETE: will used to delete the row based on condition
       delete from table_name where condiion;