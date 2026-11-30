 {{  config( materialized = 'table') }}
with raw_customers_data as (select patient_key,patient_id,patient_age,patient_gender,load_date from {{ ref('INT_Hospital_Billing') }}),
deduplicate_data as (
select *,row_number() over (partition by patient_id order by load_date desc) as ranking from raw_customers_data)

--select * from check_dup where ranking = 2

select patient_key,patient_id,patient_age,patient_gender from deduplicate_data where ranking = 1
