{{ config(materialized = 'table') }}

with raw_data as (select * from {{ ref('INT_Hospital_Billing') }})

select distinct service_sk as service_key,service_category,service_name from raw_data
