{% macro performance(column, window_partition, window_order) %}
  case 
    when {{ column }} - round(avg({{ column }}) over (
        partition by {{ window_partition }}
        order by {{ window_order }}
    ), 2) > 0 then 'above average'
    when {{ column }} - round(avg({{ column }}) over (
        partition by {{ window_partition }}
        order by {{ window_order }}
    ), 2) < 0 then 'below average'
    else 'average'
    end as performance_{{ column }}
{% endmacro %}