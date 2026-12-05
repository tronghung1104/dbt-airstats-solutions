{{ config(materialized='incremental', on_schema_change='fail') }}

WITH src_airport_comments AS (
    SELECT * FROM {{ ref('src_airport_comments') }}
)
{% if is_incremental() %}
, last_load AS (
    SELECT MAX(comment_id) AS max_comment_id
    FROM {{ this }}
)
{% endif %}

SELECT
    comment_id,
    airport_ident,
    comment_timestamp,
    COALESCE(member_nickname, '__UNKNOWN__') AS member_nickname,
    comment_subject,
    comment_body,
    current_timestamp() AS loaded_at
FROM src_airport_comments
{% if is_incremental() %}
CROSS JOIN last_load
{% endif %}
WHERE comment_body <> ''
{% if is_incremental() %}
    AND (max_comment_id IS NULL OR comment_id > max_comment_id)
{% endif %}
