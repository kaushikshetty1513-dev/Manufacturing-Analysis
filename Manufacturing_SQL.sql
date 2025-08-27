create database manufacturing;
use manufacturing;

-- Q1) Total Manufactured Qty
select sum(`Manufactured Qty`) as Manufactured_Qty
from manufacturing_data;

-- Q2) Total Rejected Qty
select sum(`Rejected Qty`) as Rejected_Qty
from manufacturing_data;

-- Q3) Total Processed Qty
select sum(`Processed Qty`) as Processed_Qty
from manufacturing_data;

-- Q4) Total Wastage Qty
select  SUM(`Manufactured Qty` - (`Processed Qty`- `Rejected Qty`)) as Wastage_Qty
from manufacturing_data;

-- Q5) Employee Wise Rejected Qty
SELECT 
   `Emp Name`, 
   SUM(`Rejected Qty`) AS Total_Rejected
FROM manufacturing_data
GROUP BY `Emp Name`
ORDER BY Total_Rejected DESC;

-- Q6) Machine Wise Rejected Qty
SELECT 
   `Machine Name`, 
   SUM(`Rejected Qty`) AS Total_Rejected
FROM manufacturing_data
GROUP BY `Machine Name`
ORDER BY Total_Rejected DESC;


-- Q7) Manufactured Vs rejected
SELECT
    SUM(`Manufactured Qty`) AS total_manufactured,
    SUM(`Rejected Qty`) AS total_rejected
FROM manufacturing_data;

-- Q8) department wise Manufactured vs rejected
SELECT `Department Name`,
       SUM(`Manufactured Qty`) AS manufactured_total,
       SUM(`Rejected Qty`) AS rejected_total
FROM manufacturing_data
GROUP BY `Department Name`
ORDER BY manufactured_total DESC;


