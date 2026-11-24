{% set categorical_columns = ['patient_gender','visit_type','department','doctor_name','service_category','service_name','city','region','Payment_status'] %}
with raw_details as (select * from {{source('customers_File','RAW_HOSPITAL_BILLING')}} limit 100) 

select 

    {% for column in categorical_columns %}

        {{change_format(column)}}

        {% if not loop.last %} , {% endif %}

    {% endfor %}

 from raw_details
