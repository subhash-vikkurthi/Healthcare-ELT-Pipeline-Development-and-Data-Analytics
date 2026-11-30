--General Ward Bed-Day,Thyroid Test
with raw_data as (select *  from {{ source('customers_File', 'RAW_HOSPITAL_BILLING') }}),

negitive_data as (select * from raw_data where quantity <= 0 or unit_price <= 0 ),

transformed_data as (select quantity,unit_price,total_amount,abs(quantity) 
as gen_quantity,abs(unit_price) as gen_unit_price, (gen_quantity * gen_unit_price) as gen_total_amount,
case when quantity = 0 then 1 else abs(quantity) end as elif_quantity, (elif_quantity  * gen_unit_price) as elif_total_price from negitive_data)

select distinct(initcap(trim(department))) from raw_data