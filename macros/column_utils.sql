{% macro first_existing(relation, candidates) %}
  {# returns the first column name from `candidates` that exists in `relation` (case-insensitive); else None #}
  {%- set cols = adapter.get_columns_in_relation(relation) -%}
  {%- set names = [] -%}
  {%- for c in cols -%}
    {%- do names.append(c.name | upper) -%}
  {%- endfor -%}
  {%- for cand in candidates -%}
    {%- if cand | upper in names -%}
      {{ return(cand) }}
    {%- endif -%}
  {%- endfor -%}
  {{ return(None) }}
{% endmacro %}
