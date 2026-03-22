{% macro not_null(columns) %}
    {% for col in columns %}
        {{ col }} is not null
        {% if not loop.last %}
            and
        {% endif %}
    {% endfor %}
{% endmacro %}