{% macro type_conversion(column_name) %}

    case when {{column_name}} = 0 then 'NO'

     when {{column_name}} = 1 Then 'YES'

     else 'UNKNOWN'

    end as {{column_name}}


{% endmacro %}