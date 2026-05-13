{% macro multi_agg_report(columns, alias, agg_list, table_name, group_by=None) %}
{% set ns = namespace(first=true) %}
{% for col in columns %}
    {% set al = alias[loop.index0] %}
    {% for agg in agg_list %}
        {% if not ns.first %}
            union all
        {% endif %}
        select
            '{{ agg }}_{{ al }}' as measure_name,
            round({{ agg }}({{ col }}), 2) as measure_value
            {% if group_by %}, {{ group_by }} {% endif %}
        from {{ table_name }}
        {% if group_by %}
            group by {{ group_by }}
        {% endif %}
        {% set ns.first = false %}
    {% endfor %}
{% endfor %}
{% endmacro %}