{% macro print_columns(schema, table) -%}
    {%- set rel = adapter.get_relation(database=target.database, schema=schema, identifier=table) -%}
    {%- if not rel -%}
        {{ log("Relation " ~ schema ~ "." ~ table ~ " not found", true) }}
        {{ return(None) }}
    {%- endif -%}
    {%- set cols = adapter.get_columns_in_relation(rel) -%}
    {{ log("Columns in " ~ schema ~ "." ~ table ~ ": " ~ (cols | map(attribute='name') | list | join(', ')), true) }}
{%- endmacro %}
