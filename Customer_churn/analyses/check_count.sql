
with raw_data as (select * from {{ ref('STG_Hospital_Billings') }})

select distinct visit_id from raw_data