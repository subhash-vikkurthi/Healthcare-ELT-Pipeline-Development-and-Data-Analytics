
with raw_data as (select *  from {{ source('customers_File', 'RAW_HOSPITAL_BILLING') }}),

negitive_data as (select * from raw_data where quantity <= 0 or unit_price <= 0 )

select quantity,unit_price,total_amount,abs(quantity) as gen_quantity,abs(unit_price) as gen_unit_price, (gen_quantity * gen_unit_price) as gen_total_amount from negitive_data