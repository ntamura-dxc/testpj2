{{ config(materialized='view') }}

-- 日付・天気別の交通事故件数を集計するビュー

select
    strftime('%Y-%m-%d', tian.nian_yue_ri_shi::DATE) as date,  -- 日付（YYYY-MM-DD形式）
    tian.tian_qi_qu_fen as weather,  -- 天気分類
    count(*) as num_accidents  -- 事故件数（該当レコード数のカウント）

from {{ ref('yokohama_weather_info_cleansed') }} as tian  -- 天気データ（基準テーブル）

left join {{ ref('traffic_accident_info_cleansed') }} as a  -- 交通事故データ
  on tian.nian_yue_ri_shi = a.jiko_nichi and tian.di_yu = a.jiko_chiiki  -- 日付・地域で事故データと結合

group by
    1, 2  -- 日付と天気でグループ化
order by
    1, 2
