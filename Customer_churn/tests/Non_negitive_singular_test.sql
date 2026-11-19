{% set numeric_columns = [
    'AGE', 'ANNUAL_INCOME', 'TENURE', 'MONTHLY_CHARGES', 'TOTAL_CHARGES',
    'NUM_SERVICES', 'CUSTOMER_SATISFACTION', 'DATA_USAGE_MONTH', 'CREDIT_SCORE'
] %}

SELECT * 
FROM {{ ref('STG_CUSTOMERS_CHURN') }}
WHERE
{% for column in numeric_columns %}
    {{ column }} <= 0 {% if not loop.last %} OR{% endif %}
{% endfor %}