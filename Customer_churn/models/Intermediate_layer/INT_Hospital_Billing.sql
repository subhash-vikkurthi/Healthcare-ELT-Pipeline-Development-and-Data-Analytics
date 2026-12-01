{{ config( materialized = 'incremental', unique_key = 'bill_id', incremental_strategy = 'merge' ) }}


{% set max_date %}

    select dateadd(day,-2,coalesce(max(load_date),'1900-01-01')) from {{ this }}

{% endset %}

with int_raw_data as (
select bill_id,visit_id,patient_id,patient_gender,patient_age,
{{ dbt_utils.generate_surrogate_key([ 'patient_id','patient_age','patient_gender']) }} as patient_key,
visit_date,visit_type,{{ dbt_utils.generate_surrogate_key(['visit_id']) }} as visit_key,
department,doctor_name,{{ dbt_utils.generate_surrogate_key(['department','doctor_name']) }} as department_key,
hospital_branch,city,region,{{ dbt_utils.generate_surrogate_key(['hospital_branch','city','region']) }} as hospital_key,
payer_type,{{ dbt_utils.generate_surrogate_key(['payer_type','payment_status','visit_date']) }} as payment_key,
quantity_gen,unit_price_gen,total_amount_gen,insurance_amount,payment_status,service_category,service_name,
{{ dbt_utils.generate_surrogate_key([ 'service_category','service_name']) }} as service_sk,loaded_by, load_date from {{ ref("STG_Hospital_Billings") }}),

incremental_model as (select * from int_raw_data

{% if is_incremental() %}

where load_date >= ({{ max_date }})

{% endif %} ),

deduplicate_data as (
select *  from incremental_model 
qualify row_number() over( partition by bill_id order by load_date desc ) = 1)

select * from deduplicate_data