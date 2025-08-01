select
    trim(CAST(di_yu AS TEXT)) as di_yu,
    trim(CAST(nian_yue_ri_shi AS TEXT)) as nian_yue_ri_shi,
    trim(CAST(tian_qi_qu_fen AS TEXT)) as tian_qi_qu_fen,
    trim(CAST(pin_zhi_qu_fen AS TEXT)) as pin_zhi_qu_fen,
    trim(CAST(xian_xiang_qu_fen AS TEXT)) as xian_xiang_qu_fen
from {{ ref("yokohama_weather_info") }}
where trim(CAST(di_yu AS TEXT)) != '' or trim(CAST(nian_yue_ri_shi AS TEXT)) != '' or trim(CAST(tian_qi_qu_fen AS TEXT)) != '' or trim(CAST(pin_zhi_qu_fen AS TEXT)) != '' or trim(CAST(xian_xiang_qu_fen AS TEXT)) != ''