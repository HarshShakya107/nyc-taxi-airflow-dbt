{% macro agg(agg_type, col,alias) %}
    round({{ agg_type }}({{ col }}), 2) as {{ alias }}
{% endmacro %}