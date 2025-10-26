{% macro resolve_column_from_relation(relation, candidates) -%}
  {# candidates can be a string or list #}
  {%- if candidates is string -%}
    {%- set _candidates = [candidates] -%}
  {%- else -%}
    {%- set _candidates = candidates -%}
  {%- endif -%}

  {%- if not relation -%}
    {{ exceptions.raise_compiler_error("resolve_column_from_relation: relation is null") }}
  {%- endif -%}

  {%- set cols = adapter.get_columns_in_relation(relation) -%}
  {%- set names = cols | map(attribute='name') | list -%}
  {%- set lower = names | map('lower') | list -%}

  {%- for cand in _candidates -%}
    {%- set c = cand | string -%}
    {%- if c | lower in lower -%}
      {{ return(names[lower.index(c | lower)]) }}
    {%- endif -%}
  {%- endfor -%}

  {{ exceptions.raise_compiler_error(
    "None of the candidate columns [" ~ (_candidates | join(', ')) ~
    "] found in " ~ relation ~ ". Existing: " ~ (names | join(', '))
  ) }}
{%- endmacro %}
