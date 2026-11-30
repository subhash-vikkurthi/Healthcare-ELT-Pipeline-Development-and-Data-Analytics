{{ config(materialized = 'table') }}

with raw_data as (select distinct hospital_key,hospital_branch,city,region from {{ ref('INT_Hospital_Billing') }})

select * from raw_data
