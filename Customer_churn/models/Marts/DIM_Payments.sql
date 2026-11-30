{{ config(materialized = 'table') }}

with raw_data as (select distinct payer_key,payer_type,payment_status from {{ ref('INT_Hospital_Billing') }})

select * from raw_data
