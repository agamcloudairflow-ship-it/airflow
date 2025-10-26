{% macro create_schema_if_not_exists(schema_name) %}
  {# Remove any embedded double quotes to avoid ""name"" #}
  {% set clean = (schema_name | trim).replace('"','') %}

  {% set sql %}
    create schema if not exists {{ adapter.quote(clean) }}
  {% endset %}

  {% do run_query(sql) %}
  {% do log("Ensured schema '" ~ clean ~ "' exists.", info=true) %}
  {{ return(none) }}
{% endmacro %}
