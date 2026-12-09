{% macro get_season(timestamp_value) %}

    CASE
        WHEN MONTH(TO_TIMESTAMP({{ timestamp_value }}))
            IN (12, 1, 2) THEN 'Winter'

        WHEN MONTH(TO_TIMESTAMP({{ timestamp_value }}))
            IN (3, 4, 5) THEN 'Spring'

        WHEN MONTH(TO_TIMESTAMP({{ timestamp_value }}))
            IN (6, 7, 8) THEN 'Summer'

        WHEN MONTH(TO_TIMESTAMP({{ timestamp_value }}))
            IN (9, 10, 11) THEN 'Autumn'

        ELSE NULL
    END

{% endmacro %}