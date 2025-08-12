Verify that the consumer resources being used by running below query on Consumer account


--Suspend all VW's on both provider and consumer, then goto consumer and run the below query

-- Run this on the consumer to select one row
SELECT * FROM CUSTOMER WHERE NAME LIKE '%John%';

--Verify above that the consumers  VW will start, and not the producers

Also-- note that the Post Code is 2099

-- On the producer let's update the data 
UPDATE CUSTOMER SET PostCode = 2100 WHERE NAME LIKE '%John%';

-- Run this on the consumer to select one row
SELECT * FROM CUSTOMER WHERE NAME LIKE '%John%';
-- note that the Post Code changed