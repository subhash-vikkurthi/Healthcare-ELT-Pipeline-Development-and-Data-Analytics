{{
    config(materialized = 'incremental',
unique_key = 'customer_id',
incremental_strategy = 'merge')
}}



{% set max_date%}

select coalesce(max(load_date),'1900-01-01') from {{this}}

{% endset %}


{% set raw_columns = ['SENIOR_CITIZEN','HAS_INTERNET_SERVICE','HAS_PHONE_SERVICE',
'HAS_ONLINE_SECURITY','HAS_ONLINE_BACKUP','HAS_DEVICE_PROTECTION',
'HAS_TECH_SUPPORT','HAS_STREAMING_TV','HAS_STREAMING_MOVIES','CHURN'] %}

with raw_customers as (
SELECT * FROM {{ source('customers_File', 'CUSTOMER_DATA') }} limit 500),

transformed_customers_data as (

select CUSTOMER_ID,
        SIGNUP_DATE,
        AGE,
        initcap(gender) AS GENDER,
        ANNUAL_INCOME,
        LOWER(EDUCATION) AS EDUCATION,
        LOWER(MARITAL_STATUS) AS MARITAL_STATUS,
        DEPENDENTS,
        TENURE,
        LOWER(CONTRACT) AS CONTRACT,
        LOWER(PAYMENT_METHOD) AS PAYMENT_METHOD,
        INITCAP(PAPERLESS_BILLING) AS PAPERLESS_BILLING,
        MONTHLYCHARGES AS MONTHLY_CHARGES,
        TOTALCHARGES AS TOTAL_CHARGES,
        NUM_SERVICES,
        CUSTOMER_SATISFACTION,
        NUM_COMPLAINTS,
        NUM_SERVICE_CALLS,
        AVG_MONTHLY_GB AS DATA_USAGE_MONTH,
        DAYS_SINCE_LAST_INTERACTION,
        CREDIT_SCORE,
        LATE_PAYMENTS,

        {% for COLUMN in  raw_columns %}

            {{ type_conversion(COLUMN)}}

            {% if not loop.last%} , {% endif %}

        {% endfor %},

        loaded_by,load_date

         from raw_customers
         
        {% if is_incremental() %}
  
         where load_date > ({{ max_date }})

        {% endif %}

),

         deduplicated_data as (

            select *,
            row_number() over(partition by customer_id order by load_date DESC ) as ranking  from transformed_customers_data
         )

select * exclude(ranking) from deduplicated_data
where ranking = 1