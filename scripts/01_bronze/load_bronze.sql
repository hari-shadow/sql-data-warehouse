
create or replace procedure bronze.load_bronze()
language plpgsql
as 
$$


begin
        

    truncate table bronze.customer_info;

    copy bronze.customer_info
    from 'D:\SQL learnings\Data Warehouse Project\DateWithBaara\dataset\source_crm\cust_info.csv'
    with (
        format csv,
        header true,
        null '',
        delimiter ',',
        encoding 'utf-8'
    );

    truncate table bronze.product_info;

    copy bronze.product_info
    from 'D:\SQL learnings\Data Warehouse Project\DateWithBaara\dataset\source_crm\prd_info.csv'

    with(
        format csv,
        delimiter ',',
        header true,
        null '',
        encoding 'utf-8'
    );


    truncate table bronze.sales_info;

    copy bronze.sales_info
    from 'D:\SQL learnings\Data Warehouse Project\DateWithBaara\dataset\source_crm\sales_details.csv'

    with (
        format csv,
        header true,
        delimiter ',',
        null '',
        encoding 'utf-8'
    );

    truncate table bronze.erp_cust_az12;

    copy bronze.erp_cust_az12
    from 'D:\SQL learnings\Data Warehouse Project\DateWithBaara\dataset\source_erp\CUST_AZ12.csv'

    with (
        format csv,
        header true,
        null '',
        delimiter ',',
        encoding 'utf-8'
    );


    truncate table bronze.erp_loc_a101;

    copy bronze.erp_loc_a101
    from 'D:\SQL learnings\Data Warehouse Project\DateWithBaara\dataset\source_erp\LOC_A101.csv'

    with (
        format csv,
        header true,
        delimiter ',',
        null '',
        encoding 'utf-8'
    );

    truncate table bronze.erp_px_cat_g1v2;
    
    copy bronze.erp_px_cat_g1v2
    from 'D:\SQL learnings\Data Warehouse Project\DateWithBaara\dataset\source_erp\PX_CAT_G1V2.csv'

    with (
        format csv,
        header true,
        delimiter ',',
        null '',
        encoding 'utf-8'
    );


end;

$$;






