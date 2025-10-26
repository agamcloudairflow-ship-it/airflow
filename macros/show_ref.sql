{% macro show_ref(model_name) -%}
  {{ log("ref(" ~ model_name ~ ") => " ~ ref(model_name), true) }}
{%- endmacro %}
