{% macro change_format(column_name) %}

   initcap(trim({{column_name}})) as {{column_name}}

{% endmacro %} 