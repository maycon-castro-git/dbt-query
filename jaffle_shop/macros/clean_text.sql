{% macro clean_text(column_name, lowercase=false) %}

    {% if lowercase %}
        nullif(lower(trim({{ column_name }})), '')
    {% else %}
        nullif(trim({{ column_name }}), '')
    {% endif %}

{% endmacro %}
