{% macro count(columns,alias) %}
  {% for col in columns %}
     count({{col}}) as {{alias[loop.index0]}}
     {% if not loop.last %} , {% endif %}
  {% endfor %}
{% endmacro %}