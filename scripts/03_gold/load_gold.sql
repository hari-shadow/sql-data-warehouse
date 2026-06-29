create or replace procedure gold.load_gold() 
language plpgsql
as
$$
begin

    drop materialized view if exists gold.dim_customers cascade;
    create materialized view gold.dim_customers as
        select
            row_number() over(order by ci.cst_id) as customer_key,
            ci.cst_id as customer_id,
            ci.cst_key as customer_number,
            ci.cst_firstname as customer_firstname,
            ci.cst_lastname as customer_lastname,
            concat(ci.cst_firstname, ' ', ci.cst_lastname) as customer_fullname,
            ci.cst_maritial_status as customer_maritial_status,
            ci.cst_gender as customer_gender,
            cl.cntry as customer_country,
            cb.birth_date as customer_birth_date,
            ci.cst_create_date as customer_created_on

        from silver.customer_info as ci
        left join silver.erp_loc_a101 as cl
        on ci.cst_key = cl.cid
        left join silver.erp_cust_az12 cb
        on ci.cst_key = cb.cst_id ;

    -------------------------------------------------
    drop materialized view if exists gold.dim_products cascade;
    create materialized view gold.dim_products as
        select
            row_number() over(order by pi.prd_start_date, pi.prd_id) as product_key,
            pi.prd_id as product_id,
            pi.prd_name as product_name,
            pi.prd_key as product_number,
            pi.prd_cost as product_cost,
            pi.prd_line as product_line,
            pi.cat_id as category_id,
            pc.cat as product_category_name,
            pc.subcat as product_subcategory_name,
            pc.maintenance as product_maintenance,
            pi.prd_start_date as product_start_date

        from silver.product_info pi
        left join silver.erp_px_cat_g1v2 pc
        on pi.cat_id = pc.id
        where pi.prd_end_date is null;
    -------------------------------------------------------------
    drop materialized view if exists gold.fact_orders;
    create materialized view gold.fact_orders as
        select 
            row_number() over(order by si.sales_order_date , si.sales_order_id) as order_key,
            si.sales_order_id as order_id,
            c.customer_key as customer_key,
            p.product_key as product_key,
            si.sales_order_date as order_date,
            si.sales_ship_date as ship_date,
            si.sales_due_date as due_date,
            si.sales_amount as total_amount,
            si.sales_qty as order_qty,
            si.sales_unit_price as product_unit_price

        from silver.sales_info si
        left join gold.dim_customers c
        on si.sales_cst_id = c.customer_id
        left join gold.dim_products p
        on si.sales_prd_key = p.product_number;


end;
$$;





