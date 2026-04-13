{% snapshot weather_snapshot %}

{{
    config(
        target_schema='SNAPSHOTS',
        unique_key= 'city_id',
        strategy='timestamp',
        updated_at='time'
    )
}}

SELECT * FROM {{ ref('stg_weather') }}

{% endsnapshot %}