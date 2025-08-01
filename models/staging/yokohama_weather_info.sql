select
  "地域" as di_yu,
  "年月日時" as nian_yue_ri_shi,
  "天気区分" as tian_qi_qu_fen,
  "品質区分" as pin_zhi_qu_fen,
  "現象区分" as xian_xiang_qu_fen
from {{ ref("2023年横浜天気") }}