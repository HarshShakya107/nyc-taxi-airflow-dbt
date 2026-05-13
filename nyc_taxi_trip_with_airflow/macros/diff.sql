{% macro diff(column, alias, window_partition, window_order) %}
    {{ column }} - round(avg({{ column }}) over (
        partition by {{ window_partition }}
        order by {{ window_order }}
    ), 2) as {{ alias }}
{% endmacro %}