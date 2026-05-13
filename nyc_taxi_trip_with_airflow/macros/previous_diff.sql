{% macro previous_diff(column, alias, window_partition, window_order) %}
    {{ column }} - lag({{ column }}) over (
        partition by {{ window_partition }}
        order by {{ window_order }}
    ) as {{ alias }}
{% endmacro %}