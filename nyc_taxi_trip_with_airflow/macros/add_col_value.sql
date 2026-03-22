{% macro add_col_value(column)%}
   {% for col in column %}
    {{col}} {% if not loop.last%} + {% endif %}
   {% endfor %}
{% endmacro %}