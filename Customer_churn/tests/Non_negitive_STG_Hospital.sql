{% set numeric_column = ['PATIENT_AGE','QUANTITY_GEN','UNIT_PRICE_GEN','TOTAL_AMOUNT_GEN'] %}

SELECT * from {{ ref('STG_Hospital_Billings') }}
where 
    {% for column in numeric_column %}
        {{column}} < 0
        {% if not loop.last %} or  {% endif %}
    {% endfor %}
