{% macro no_nulls_in_columns() %}
	SELECT * FROM {{ model }} WHERE
	{% for col in adapter.get_columns_in_relation(models) %}
		{{ col.column }} IS NULL OR
	{% endfor %}
	FALSE
{% endmacro %}