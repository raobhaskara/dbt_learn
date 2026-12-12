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


{% macro day_type(timestamp_value) %}

    CASE
        WHEN DAYOFWEEKISO(TO_TIMESTAMP({{ timestamp_value }}))
            IN (1, 2, 3, 4, 5) THEN 'Business Day'

        WHEN DAYOFWEEKISO(TO_TIMESTAMP({{ timestamp_value }}))
            IN (6, 7) THEN 'Weekend'

        ELSE NULL
    END

{% endmacro %}