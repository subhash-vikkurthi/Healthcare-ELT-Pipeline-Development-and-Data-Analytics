 {{ config( materialized = 'incremental', unique_key = 'bill_id', incremental_strategy = 'merge' ) }} 

 {% set categorical_columns = 
 ['patient_gender','payer_type','visit_type','department','doctor_name','service_category','service_name','city','region','Payment_status'] %}

 {% set max_date %}

    select coalesce(max(load_date),'1900-01-01') from {{ this }}

{% endset %}


 with raw_details as (
    select * from {{source('customers_File','RAW_HOSPITAL_BILLING')}} ),


abs_values as (select * , abs(quantity) as quantity_gen , abs(unit_price) as unit_price_gen from raw_details),


transformed_details as (

select bill_id,
       visit_id,
       patient_id,
       patient_age,
       visit_date,
       hospital_branch,
        quantity_gen,
        unit_price_gen,
       (quantity_gen * unit_price_gen)  as total_amount_gen,
       insurance_amount,

    {% for column in categorical_columns %}

        {{ change_format(column) }} ,

    {% endfor %}

    load_date,loaded_by

 from abs_values
 
 {% if is_incremental() %}
 
 where load_date >= ( {{ max_date }})
 
 {% endif  %} ),


 deduplication as (

    select * , row_number() over(partition by bill_id order by load_date desc ) as ranking from transformed_details
 )

 select * , current_date() as crnt_load_time from deduplication qualify ranking = 1 