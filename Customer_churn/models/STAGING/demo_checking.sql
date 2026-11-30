-- doubt is based on data we need to process incremental loading 
-- if we use load date(watermark while loading data) for suppose 28-11-2026
-- then it doesnt care about billing date  if the max billing date is 27-11-2026
-- then tomorrow if i load bill_date of 24-11-2026 it will accept that record and add to staging table (because load date is 29-11-2026)

-- scenario 2 
-- if i use billing date as refrence date for incremental
-- if the max billing date is 24-11-2026
-- after that new file loaded with date of 22-11-2026 those are records are missed

 {{ config( materialized = 'incremental', unique_key = 'bill_id', incremental_strategy = 'merge' ) }} 

{% set max_date %}

    select coalesce(max(load_date_now),'1900-01-01') from {{ this }}

{% endset %}


with raw_data as ( select * from {{ source('customers_File', 'master_hospital_data') }}),

transformed as ( 
    select * from raw_data 

    {% if is_incremental() %}

    where load_date_now >= ({{max_date}})

    {% endif %}
),

deduplicate_data as (select *,row_number() over(partition by bill_id order by load_date_now desc) as ranking from transformed)

select * from deduplicate_data 