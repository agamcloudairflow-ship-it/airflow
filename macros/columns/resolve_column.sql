{% macro resolve_column(schema, table, candidates) -%}
    {%- if candidates is string -%}
        {%- set _candidates = [candidates] -%}
    {%- else -%}
        {%- set _candidates = candidates -%}
    {%- endif -%}

    {%- set rel = adapter.get_relation(database=target.database, schema=schema, identifier=table) -%}
    {%- if not rel -%}
        {{ exceptions.raise_compiler_error("Relation " ~ schema ~ "." ~ table ~ " not found") }}
    {%- endif -%}

    {%- set cols = adapter.get_columns_in_relation(rel) -%}
    {%- set names = cols | map(attribute='name') | list -%}
    {%- set lower = names | map('lower') | list -%}

    {%- for cand in _candidates -%}
        {%- if cand | lower in lower -%}
            {{ return(names[lower.index(cand | lower)]) }}
        {%- endif -%}
    {%- endfor -%}

    {{ exceptions.raise_compiler_error(
        "None of the candidate columns [" ~ (_candidates | join(', ')) ~
        "] found in " ~ schema ~ "." ~ table ~ ". Existing: " ~ (names | join(', '))
    ) }}
{%- endmacro %}
