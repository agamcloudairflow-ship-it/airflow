{% macro print_columns_from_source(src_name, src_table) -%}
  {%- set rel = source(src_name, src_table) -%}
  {%- if not rel -%}
    {{ log("Source not found: " ~ src_name ~ "." ~ src_table, true) }}
    {{ return(None) }}
  {%- endif -%}
  {%- set cols = adapter.get_columns_in_relation(rel) -%}
  {{ log("Columns in " ~ rel ~ ": " ~ (cols | map(attribute='name') | list | join(', ')), true) }}
{%- endmacro %}
