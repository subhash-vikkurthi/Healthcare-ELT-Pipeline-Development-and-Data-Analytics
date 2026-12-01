{{ config(materialized = 'table') }}

with raw_data as (select payment_key,payer_type,payment_status,visit_date as bill_date from {{ ref('INT_Hospital_Billing') }}),

deduplicated_data as ( select * , row_number() over(partition by payment_key order by bill_date desc ) as ranking from raw_data)


select payment_key,payer_type,payment_status,bill_date from deduplicated_data
where ranking = 1
