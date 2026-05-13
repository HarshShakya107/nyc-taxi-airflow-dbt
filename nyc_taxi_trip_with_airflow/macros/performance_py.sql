{% macro performance_py(column, window_partition, window_order) %}
  case 
    when {{ column }} - lag({{ column }}) over (
        partition by {{ window_partition }}
        order by {{ window_order }}
    ) > 0 then 'improved'
    when {{ column }} - lag({{ column }}) over (
        partition by {{ window_partition }}
        order by {{ window_order }}
    ) < 0 then 'declined'
    else 'stable'
    end as performance_py_{{ column }}
{% endmacro %}