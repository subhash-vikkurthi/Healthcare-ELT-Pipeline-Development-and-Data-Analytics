{% set raw_columns = ['SENIOR_CITIZEN','HAS_INTERNET_SERVICE','HAS_PHONE_SERVICE']%}

select 

    {% for column in raw_columns %}

        {{column}}

    {% if not loop.last %} , {% endif %}

    {% endfor %}

 from {{ source('customers_File', 'CUSTOMER_DATA') }} limit 25