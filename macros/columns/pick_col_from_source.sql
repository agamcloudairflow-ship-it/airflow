{% macro pick_col_from_source(src_name, src_table, candidates) -%}
  {# candidates can be a string or a list #}
  {% if candidates is string %}
    {% set _cands = [candidates] %}
  {% else %}
    {% set _cands = candidates %}
  {% endif %}

  {% set rel = source(src_name, src_table) %}
  {% if not rel %}
    {{ exceptions.raise_compiler_error("Source not found: " ~ src_name ~ "." ~ src_table) }}
  {% endif %}

  {% set cols = adapter.get_columns_in_relation(rel) %}
  {% set names = cols | map(attribute='name') | list %}
  {% set lower = names | map('lower') | list %}

  {% for cand in _cands %}
    {% set lc = cand | string | lower %}
    {% if lc in lower %}
      {# return the EXACT existing name, quoted, so case matches warehouse #}
      {{ return('"' ~ names[lower.index(lc)] ~ '"') }}
    {% endif %}
  {% endfor %}

  {{ return('NULL') }}
{%- endmacro %}
