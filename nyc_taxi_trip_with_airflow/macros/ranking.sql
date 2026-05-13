{% macro ranking(column) %}

    rank() over (
        order by {{ column }} desc
    ) as rank_{{ column }}

{% endmacro %}