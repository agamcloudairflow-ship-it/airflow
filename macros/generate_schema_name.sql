{% macro generate_schema_name(custom_schema_name, node) -%}
  {% set base = target.schema %}
  {% if custom_schema_name is none %}
    {{ base }}
  {% else %}
    {% set cs = (custom_schema_name | lower | trim).replace('"','') %}
    {% if cs == 'silver' %} {{ base }}_silver
    {% elif cs == 'gold' %} {{ base }}_gold
    {% elif cs in ['datamart','data_mart'] %} {{ base }}_datamart
    {% elif cs == 'bronze' %} bronze
    {% else %} {{ cs }}
    {% endif %}
  {% endif %}
{%- endmacro %}
