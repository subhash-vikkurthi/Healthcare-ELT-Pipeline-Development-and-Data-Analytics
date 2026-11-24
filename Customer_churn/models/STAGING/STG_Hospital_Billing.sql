 {{ config( materialized = 'incremental', unique_key = 'id', incremental_strategy = 'merge' ) }} 

 {% set categorical_columns = 
 ['patient_gender','visit_type','department','doctor_name','service_category','service_name','city','region','Payment_status'] %}

 {% set max_date%}

    select coalesce(max(load_date),'1900-01-01') from {{this}}
{% endset %}


 with raw_details as (
    select * from {{source('customers_File','RAW_HOSPITAL_BILLING')}} limit 100),


transformed_details as (

select bill_id,
       visit_id,
       patient_id,
       patient_age,
       visit_date,
       hospital_branch,
       payer_type,
       quantity,
       unit_price,
       {{ calculate_Total_price('quantity','unit_price') }} as total_amount,
       insurance_amount,

    {% for column in categorical_columns %}

        {{change_format(column)}} ,

    {% endfor %}

    load_date,loaded_by

 from raw_details
 
 {% if is_incremental() %}
 
 where load_date > ( {{max_date}})
 
 {% endif  %} ),


 deduplication as (

    select * , row_number() over(partition by bill_id order by load_date ) as ranking from transformed_details
 )

 select * from transformed_details