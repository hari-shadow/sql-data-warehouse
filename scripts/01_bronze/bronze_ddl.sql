

drop table if exists bronze.customer_info;
create table bronze.customer_info(
    cst_id int,
    cst_key varchar(50),
    cst_firstname varchar(50),
    cst_lastname varchar(50),
    cst_maritial_status varchar(50),
    cst_gender varchar(50),
    cst_create_date date
);

drop table if exists bronze.product_info;
create table bronze.product_info(
    prd_id int,
    prd_key varchar(50),
    prd_name varchar(50),
    prd_cost float,
    prd_line varchar(50),
    prd_start_date date,
    prd_end_date date
);

drop table if exists bronze.sales_info;
create table bronze.sales_info(
    sales_order_id varchar(50),
    sales_prd_key  varchar(50),
    sales_cst_id int,
    sales_order_date varchar(50),
    sales_ship_date varchar(50),
    sales_due_date varchar(50),
    sales_amount int,
    sales_qty int,
    sales_unit_price int

);

drop table if exists bronze.erp_cust_az12;
create table bronze.erp_cust_az12(
    cst_id varchar(50),
    birth_date date,
    gender varchar(50)
);

drop table if exists bronze.erp_loc_a101;
create table bronze.erp_loc_a101(
    cid varchar(50),
    cntry varchar(50)
);

drop table if exists bronze.erp_px_cat_g1v2;
create table bronze.erp_px_cat_g1v2(
    id varchar(50),
    cat varchar(50),
    subcat varchar(50),
    maintenance varchar(50)
);






