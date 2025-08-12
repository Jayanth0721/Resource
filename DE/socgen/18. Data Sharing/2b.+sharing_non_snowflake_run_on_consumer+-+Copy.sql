//Login to new Reader URL https://vn99742.us-east-2.aws.snowflakecomputing.com
//using cliffincadmin & ShinyNewP@ssword123

Click "I am a Data Provider" or "Dismiss", it does not matter any option

--Next change to ACCOUNTADMIN in worksheet to create a user account

-- next we must login into the target reader account and set it up
CREATE USER john PASSWORD = 'Test123!' MUST_CHANGE_PASSWORD = FALSE;

-- create a database in reader snowflake instance based on the share.
CREATE DATABASE MYCUSTOMER FROM SHARE <provider_account_number>.SHARE_CUSTOMER_DATA;
CREATE DATABASE MYCUSTOMER FROM SHARE vu69962.SHARE_CUSTOMER_DATA;

-- grant privileges on MYCUSTOMER database to the public role. This is ensure that user JOHN is given PUBLILC role and able to see the database
GRANT IMPORTED PRIVILEGES ON DATABASE MYCUSTOMER TO ROLE public;

-- create virtual warehouse
CREATE WAREHOUSE miniVWH WITH WAREHOUSE_SIZE = 'XSMALL' WAREHOUSE_TYPE = 'STANDARD' AUTO_SUSPEND = 600 AUTO_RESUME = TRUE;

--This above VW will NOT be visible in VW Tab. However if we give next command, we can see it.

GRANT USAGE ON WAREHOUSE miniVWH TO ROLE public;

Logoff from cliffadmin account and re-login as john / Test123!

--Click I am Data Consumer
select * from "MYCUSTOMER"."PUBLIC"."CUSTOMER";