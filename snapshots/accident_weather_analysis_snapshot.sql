{% snapshot accident_weather_analysis_snapshot %}
  {{
    config(
      target_schema='snapshots',
      unique_key="date || '-' || weather",
      strategy='check',
      check_cols=['num_accidents']
    )
  }}
  select * from {{ ref('accident_weather_analysis') }}
{% endsnapshot %}
