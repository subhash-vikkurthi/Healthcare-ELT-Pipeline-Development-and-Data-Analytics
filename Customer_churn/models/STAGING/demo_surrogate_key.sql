 {{
  config(
    materialized = 'view'
    )
}} 


with raw_details as (select * from {{ source('customers_File','RAW_HOSPITAL_BILLING') }} limit 100),

generate_surrogate_key  as ( select * , {{ dbt_utils.generate_surrogate_key(['service_category','service_name']) }} as service_sk,
 from raw_details)

--select * from generate_surrogate_key

select patient_id,service_name,service_sk from generate_surrogate_key 