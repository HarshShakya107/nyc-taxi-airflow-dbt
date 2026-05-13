{% macro previous(column, alias, window_partition, window_order) %}
    lag({{ column }}) over (
        partition by {{ window_partition }}
        order by {{ window_order }}
    ) as {{ alias }}
{% endmacro %}