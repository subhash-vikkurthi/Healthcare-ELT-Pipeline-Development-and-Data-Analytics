{% set raw_columns = ['SENIOR_CITIZEN','HAS_INTERNET_SERVICE','HAS_PHONE_SERVICE',
'HAS_ONLINE_SECURITY','HAS_ONLINE_BACKUP','HAS_DEVICE_PROTECTION',
'HAS_TECH_SUPPORT','HAS_STREAMING_TV','HAS_STREAMING_MOVIES','LATE_PAYMENTS','CHURN'] %}

SELECT 

{% for COLUMN in  raw_columns %}

    {{ type_conversion(COLUMN)}}

{% if not loop.last%} , {% endif %}

{% endfor %}

,
loaded_by,load_date
from {{ source('customers_File', 'CUSTOMER_DATA') }} limit 25
