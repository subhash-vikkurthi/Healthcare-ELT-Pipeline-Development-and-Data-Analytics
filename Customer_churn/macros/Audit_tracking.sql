
{% macro audit_all_resources(results) %}

    {% if execute %}

        {% for result in results %}

            {% set resource_type = result.node.resource_type %}

            {% if resource_type in ['model', 'test'] %}

                {% set resource_name = result.node.name %}
                {% set database_name = result.node.database %}
                {% set schema_name = result.node.schema %}
                {% set status = result.status %}
                {% set execution_seconds = result.execution_time %}
                {% set error_message = result.message or '' %}

                {% set insert_query %}

                    INSERT INTO DBT_AUDIT.AUDIT_LOG (

                        RESOURCE_NAME,
                        RESOURCE_TYPE,
                        DATABASE_NAME,
                        SCHEMA_NAME,
                        EXECUTION_STATUS,
                        EXECUTION_TIME,
                        EXECUTION_SECONDS,
                        INVOCATION_ID,
                        EXECUTED_BY,
                        ERROR_MESSAGE

                    )

                    VALUES (

                        '{{ resource_name | replace("'", "''") }}',
                        '{{ resource_type }}',
                        '{{ database_name | replace("'", "''") }}',
                        '{{ schema_name | replace("'", "''") }}',
                        '{{ status }}',
                        CURRENT_TIMESTAMP(),
                        {{ execution_seconds }},
                        '{{ invocation_id }}',
                        '{{ target.user }}',
                        '{{ error_message | replace("'", "''") }}'

                    )

                {% endset %}

                {% do run_query(insert_query) %}

            {% endif %}

        {% endfor %}

    {% endif %}

{% endmacro %}
