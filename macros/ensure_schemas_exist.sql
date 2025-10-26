{% macro ensure_schemas_exist(schemas) %}
  {% for s in schemas %}
    {% set clean = (s | trim).replace('"','') %}
    {% set sql %}create schema if not exists {{ adapter.quote(clean) }}{% endset %}
    {% do run_query(sql) %}
    {% do log("Ensured schema '" ~ clean ~ "' exists.", info=true) %}
  {% endfor %}
  {{ return(none) }}
{% endmacro %}
