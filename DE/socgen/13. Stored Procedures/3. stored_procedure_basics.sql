create database st_prc;

CREATE TRANSIENT TABLE CUSTOMER as select * from  "SNOWFLAKE_SAMPLE_DATABASE"."TPCH_SF1"."CUSTOMER";


--In statement snowflake.createStatement snowflake is object and createstatement is the function

create or replace procedure column_fill_rate_1(TABLE_NAME varchar)
  returns varchar
  language javascript
  as     
  $$  
    var my_sql_command = "select count(*) from "+ TABLE_NAME +";"
    
    
    var statement1 = snowflake.createStatement( {sqlText: my_sql_command} ); 
    var result_set1 = statement1.execute();
    result_set1.next()
    
    row_count = result_set1.getColumnValue(1);
    
       
  return row_count; 
  $$
  ;
  
 call column_fill_rate_1('CUSTOMER')
 select count(*) from CUSTOMER

--Return as 'NUMBER' is not recognized in snowflake procedure, instead we can use FLOAT 
-- Also getColumnValue(colIdx|colName) This method returns the value of a column in the current row (i.e. the row most recently retrieved by next()). 


create or replace procedure column_fill_rate_1(TABLE_NAME varchar)
  returns FLOAT
  language javascript
  as     
  $$  
    var my_sql_command = "select count(*) from "+ TABLE_NAME +";"
    
    var statement1 = snowflake.createStatement( {sqlText: my_sql_command} );
    var result_set1 = statement1.execute();
    result_set1.next()
    
    row_count = result_set1.getColumnValue(1);
 
       
  return row_count; 
  $$
  ;
  
call column_fill_rate_1('CUSTOMER');

Doc Link : https://docs.snowflake.com/en/sql-reference/stored-procedures-api.html#object-snowflake