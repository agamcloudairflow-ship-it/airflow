{% macro get_columns_from_source(src_name, src_table) -%}
  {%- set rel = source(src_name, src_table) -%}
  {%- if not rel -%}
    {{ exceptions.raise_compiler_error("Source not found: " ~ src_name ~ "." ~ src_table) }}
  {%- endif -%}
  {%- set cols = adapter.get_columns_in_relation(rel) -%}
  {%- set names = cols | map(attribute='name') | list -%}
  {# return a lowercased set for easy membership checks #}
  {{ return(names | map('lower') | list) }}
{%- endmacro %}
