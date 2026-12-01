{{ config(materialized = 'table') }}

with raw_data as (select 

bill_id,patient_key,visit_key,hospital_key,department_key,quantity_gen as quantity,unit_price_gen as unit_price,
total_amount_gen as total_amount,insurance_amount,payment_key

 from {{ ref('INT_Hospital_Billing') }})

select * from raw_data