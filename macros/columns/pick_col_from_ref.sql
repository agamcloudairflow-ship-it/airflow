{% macro pick_col_from_ref(model_name, candidates) -%}
  {# candidates: string or list #}
  {% if candidates is string %}
    {% set _cands = [candidates] %}
  {% else %}
    {% set _cands = candidates %}
  {% endif %}

  {% set rel = ref(model_name) %}
  {% set cols = adapter.get_columns_in_relation(rel) %}
  {% set names = cols | map(attribute='name') | list %}
  {% set lower = names | map('lower') | list %}

  {% for cand in _cands %}
    {% set lc = (cand | string) | lower %}
    {% if lc in lower %}
      {{ return('"' ~ names[lower.index(lc)] ~ '"') }}
    {% endif %}
  {% endfor %}

  {{ return('NULL') }}
{%- endmacro %}
