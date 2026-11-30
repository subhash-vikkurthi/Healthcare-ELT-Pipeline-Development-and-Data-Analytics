{{ config(materialized = 'table') }}

with raw_data as (select distinct visit_key,visit_id,visit_date,visit_type from {{ ref('INT_Hospital_Billing') }})

select * from raw_data
