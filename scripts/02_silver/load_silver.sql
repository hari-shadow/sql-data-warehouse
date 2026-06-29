
create or replace procedure silver.load_silver()
language plpgsql
as
$$
begin

    truncate silver.customer_info;

    insert into silver.customer_info
    select 
        customer_info.cst_id,
        customer_info.cst_key,
        trim(customer_info.cst_firstname) as cst_firstname,
        trim(customer_info.cst_lastname) as cst_lastname,
        case upper(trim(customer_info.cst_maritial_status))
        when 'M' then 'Married'
        when 'S' then 'Single'
        end as cst_maritial_status,
        case customer_info.cst_gender
        when 'M' then 'Male'
        when 'F' then 'Female'
        end as cst_gender,
        customer_info.cst_create_date 
        
        from(
            select
            *,
            row_number() over(partition by cst_id order by cst_create_date desc) as rank
            from bronze.customer_info
            where customer_info.cst_id is not null
        ) customer_info
        where rank = 1 ;

    --------------------------------------------------------------

    truncate table silver.product_info;

    insert into silver.product_info
        select
            prd_id,
            replace(substring(prd_key from 1 for 5), '-', '_') as cat_id,
            substring(prd_key from 7 for length(prd_key)) prd_key,
            prd_name,
            coalesce(prd_cost,0),
            case upper(trim(prd_line))
                when 'M' then 'Mountain'
                when 'R' then 'Road'
                when 'T' then 'Touring'
                when 'S' then 'Other Sales'
                else 'n/a'
            end,
            prd_start_date,
            (lead(prd_start_date) over(partition by prd_key order by prd_id) - interval '1 day')::date  as prd_end_date

        from bronze.product_info;

    --------------------------------------------------------------------

    truncate table silver.sales_info;

    insert into silver.sales_info
        select
            sales_order_id,
            sales_prd_key,
            sales_cst_id,
            case when cast(sales_order_date as int) <= 0  or length(sales_order_date) < 8 then null
                else cast(sales_order_date as date)
                end as sales_order_date_new,
            case when cast(sales_ship_date as int) <= 0  or length(sales_ship_date) < 8 then null
                else cast(sales_ship_date as date)
                end as sales_ship_date_new,
            case when cast(sales_due_date as int) <= 0  or length(sales_due_date) < 8 then null
                else cast(sales_due_date as date)
                end as sales_due_date_new,
            
            case when (sales_amount is null or sales_amount <= 0 or (sales_amount != sales_qty * sales_unit_price))
                then sales_qty * abs(sales_unit_price) 
                else sales_amount
                end,
            sales_qty,
            case when sales_unit_price is null or sales_unit_price <= 0 
                then sales_amount / nullif(sales_qty, 0) 
                else sales_unit_price
                end
        from bronze.sales_info;

    ------------------------------------------------------

    truncate silver.erp_loc_a101;

    insert into silver.erp_loc_a101
        select 
            replace(cid,'-',''),
            case 
                when trim(cntry) = 'DE' then 'Germany'
                when trim(cntry) = 'USA'then 'United States'
                when trim(cntry) = 'US' then 'United States'
                when trim(cntry) is null or trim(cntry) = '' then 'n/a'
                else trim(cntry)
                end
        from bronze.erp_loc_a101;

    -------------------------------------------------------------

    truncate table silver.erp_px_cat_g1v2;

    insert into silver.erp_px_cat_g1v2
        select
            id,
            cat,
            subcat,
            maintenance
        from bronze.erp_px_cat_g1v2;

    -------------------------------------------------------

    truncate silver.erp_cust_az12;

    insert into silver.erp_cust_az12
        select
            case when cst_id like 'NAS%' then substring(cst_id from 4 for length(cst_id))
                else cst_id
            end,
            case when birth_date >= current_date then null
                else birth_date
            end,
            case 
                when lower(trim(gender)) in('f','female') then 'Female'
                when lower(trim(gender)) in('m','male') then 'Male'
                else 'n/a' 
            end
        from bronze.erp_cust_az12;

end;
$$;




