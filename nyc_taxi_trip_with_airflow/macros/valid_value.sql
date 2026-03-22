{% macro valid_value(column) %}
   {% for col in column %}
      {{col}} >= 0 
      {%if not loop.last%}
       and
      {% endif %}
   {% endfor %}
{% endmacro %}