
select
sales_order_id,
sales_prd_key
from bronze.sales_info
where sales_prd_key not in 
(select prd_key from silver.product_info)



select 
sales_order_date

from bronze.sales_info
where cast(sales_order_date as int) <= 0  or length(sales_order_date) < 8


select 
sales_order_id,
sales_amount,
sales_qty,
sales_unit_price

from bronze.sales_info 
where sales_amount is null or sales_qty is null or sales_unit_price is null
    or sales_amount <= 0 or sales_qty <= 0 or sales_unit_price <= 0
    or sales_amount != sales_qty * sales_unit_price

 
------------------------------
--bronze.erp_loc_a101

select
cid,
count(*)
from bronze.erp_loc_a101
group by cid
having count(*) >1

------------

select distinct cntry
from bronze.erp_loc_a101

select distinct trim(cntry)
from bronze.erp_loc_a101
-----------


select 
id,
count(*)
from bronze.erp_px_cat_g1v2
group by id


----------------------

select cat
from bronze.erp_px_cat_g1v2
where cat != trim(cat)
-----------------------------------------


select 
    cst_id,
    count(*)

from bronze.erp_cust_az12
group by cst_id
having count(*) >1

--------------------------------------

select 
    cst_id,
    birth_date

from bronze.erp_cust_az12
where birth_date >= current_date or birth_date is null

-----------------------------------

select distinct
    gender

from bronze.erp_cust_az12

-----------------------------------

select 
    prd_key,
    count(*)

from gold
group by prd_key
having count(*) > 1





