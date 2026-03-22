{% macro real_value(column_name,payment_column) %}
   case 
       when {{payment_column}} = 3 then  0
       else {{column_name}} end 
{% endmacro %}