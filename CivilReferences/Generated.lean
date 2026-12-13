import CivilReferences.Basic

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace CivilReferences.Generated

open CivilReferences

/- Corpus commit `736055ecb1cecf8a1a739a04ae59545ebcbd44fd`. -/

/-- Every link of the text to an anchor of the same text. `named`: the article the words of
the link name (its code; 0 if they name none). `anchorAt`: the article the anchor stands
in. `partNamed`, `partAt`: the part the words name and the part the anchor stands in. -/
def references : List Ref := [
  { line := 510, source := 130000, kind := .part, named := 0, state := .none, anchorAt := 130000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 585, source := 160000, kind := .article, named := 130000, state := .inForce, anchorAt := 130000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 942, source := 330000, kind := .article, named := 11790000, state := .inForce, anchorAt := 11790000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1071, source := 410000, kind := .article, named := 11840000, state := .inForce, anchorAt := 11840000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1377, source := 610000, kind := .part, named := 0, state := .none, anchorAt := 600000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 1377, source := 610000, kind := .other, named := 0, state := .none, anchorAt := 600000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 1473, source := 690000, kind := .article, named := 320000, state := .inForce, anchorAt := 320000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1473, source := 690000, kind := .bareArticle, named := 370000, state := .inForce, anchorAt := 370000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1515, source := 710000, kind := .part, named := 0, state := .none, anchorAt := 710000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 1668, source := 810000, kind := .article, named := 870000, state := .inForce, anchorAt := 870000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 1905, source := 940000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 2070, source := 990000, kind := .part, named := 0, state := .none, anchorAt := 980000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2145, source := 1010000, kind := .article, named := 990000, state := .inForce, anchorAt := 990000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2406, source := 1100000, kind := .part, named := 0, state := .none, anchorAt := 1100000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2463, source := 1100100, kind := .article, named := 1120000, state := .inForce, anchorAt := 1120000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2541, source := 1110000, kind := .article, named := 1120000, state := .inForce, anchorAt := 1120000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2751, source := 1200000, kind := .article, named := 880000, state := .inForce, anchorAt := 880000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2847, source := 1270000, kind := .part, named := 0, state := .none, anchorAt := 1240000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 2850, source := 1270000, kind := .part, named := 0, state := .none, anchorAt := 1240000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 2886, source := 1290000, kind := .part, named := 0, state := .none, anchorAt := 1290000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 2892, source := 1300000, kind := .article, named := 1260000, state := .inForce, anchorAt := 1260000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2892, source := 1300000, kind := .bareArticle, named := 1280000, state := .inForce, anchorAt := 1280000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2892, source := 1300000, kind := .bareArticle, named := 1290000, state := .inForce, anchorAt := 1290000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2913, source := 1320000, kind := .article, named := 1100000, state := .inForce, anchorAt := 1100000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 2943, source := 1340000, kind := .article, named := 880000, state := .inForce, anchorAt := 880000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3000, source := 1370000, kind := .article, named := 1470000, state := .excluded, anchorAt := 1410000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3039, source := 1390000, kind := .article, named := 1320000, state := .inForce, anchorAt := 1320000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3171, source := 1540000, kind := .article, named := 880000, state := .inForce, anchorAt := 880000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3363, source := 1640000, kind := .article, named := 880000, state := .inForce, anchorAt := 880000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 3417, source := 1660000, kind := .part, named := 0, state := .none, anchorAt := 1660000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 4031, source := 2080000, kind := .part, named := 0, state := .none, anchorAt := 2060000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 4034, source := 2080000, kind := .part, named := 0, state := .none, anchorAt := 2060000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 4058, source := 2090000, kind := .article, named := 2030000, state := .inForce, anchorAt := 2030000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4088, source := 2110000, kind := .article, named := 6470000, state := .inForce, anchorAt := 6470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4151, source := 2150000, kind := .part, named := 0, state := .none, anchorAt := 2030000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 4151, source := 2150000, kind := .other, named := 0, state := .none, anchorAt := 2030000, anchorBody := true, partNamed := 0, partAt := 5, counted := false },
  { line := 4151, source := 2150000, kind := .article, named := 2030000, state := .inForce, anchorAt := 2030000, anchorBody := true, partNamed := 0, partAt := 6, counted := false },
  { line := 4247, source := 2210000, kind := .part, named := 0, state := .none, anchorAt := 2220000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 4277, source := 2240000, kind := .article, named := 710000, state := .inForce, anchorAt := 710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4298, source := 2260000, kind := .article, named := 2210000, state := .inForce, anchorAt := 2210000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4364, source := 2300000, kind := .part, named := 0, state := .none, anchorAt := 2290000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 4397, source := 2330000, kind := .article, named := 2160000, state := .inForce, anchorAt := 2160000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4772, source := 2580000, kind := .article, named := 3620000, state := .inForce, anchorAt := 3620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4775, source := 2580000, kind := .article, named := 6810000, state := .inForce, anchorAt := 6810000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4778, source := 2580000, kind := .article, named := 7280000, state := .inForce, anchorAt := 7280000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4781, source := 2580000, kind := .article, named := 9250000, state := .inForce, anchorAt := 9250000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4784, source := 2580000, kind := .article, named := 12930000, state := .inForce, anchorAt := 12930000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4820, source := 2600000, kind := .article, named := 2530000, state := .inForce, anchorAt := 2530000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 4862, source := 2610000, kind := .part, named := 0, state := .none, anchorAt := 2610000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 4862, source := 2610000, kind := .other, named := 0, state := .none, anchorAt := 2610000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 5060, source := 2750000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 5570, source := 3050000, kind := .part, named := 0, state := .none, anchorAt := 3030000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 5570, source := 3050000, kind := .other, named := 0, state := .none, anchorAt := 3030000, anchorBody := true, partNamed := 0, partAt := 4, counted := false },
  { line := 5588, source := 3060000, kind := .part, named := 0, state := .none, anchorAt := 3030000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 5591, source := 3060000, kind := .part, named := 0, state := .none, anchorAt := 3030000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 5618, source := 3080000, kind := .article, named := 3030000, state := .inForce, anchorAt := 3030000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 5621, source := 3080000, kind := .part, named := 0, state := .none, anchorAt := 3030000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 5771, source := 3180000, kind := .article, named := 20000, state := .inForce, anchorAt := 20000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 5828, source := 3210000, kind := .article, named := 3530000, state := .inForce, anchorAt := 3530000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 5918, source := 3300000, kind := .article, named := 3880000, state := .inForce, anchorAt := 3880000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6014, source := 3350000, kind := .bareArticle, named := 3410000, state := .inForce, anchorAt := 3410000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6014, source := 3350000, kind := .bareArticle, named := 3430000, state := .inForce, anchorAt := 3430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6032, source := 3360000, kind := .article, named := 3470000, state := .inForce, anchorAt := 3470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6131, source := 3420000, kind := .article, named := 3390000, state := .inForce, anchorAt := 3390000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6515, source := 3630000, kind := .article, named := 3340000, state := .inForce, anchorAt := 3340000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6524, source := 3640000, kind := .article, named := 1830000, state := .inForce, anchorAt := 1830000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 6647, source := 3700000, kind := .article, named := 3640000, state := .inForce, anchorAt := 3640000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 6659, source := 3710000, kind := .article, named := 3660000, state := .inForce, anchorAt := 3660000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7016, source := 3910000, kind := .article, named := 3870000, state := .inForce, anchorAt := 3870000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7016, source := 3910000, kind := .bareArticle, named := 3880000, state := .inForce, anchorAt := 3880000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7076, source := 3960000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 7325, source := 4110000, kind := .article, named := 3620000, state := .inForce, anchorAt := 3620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7673, source := 4320000, kind := .article, named := 160000, state := .inForce, anchorAt := 160000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 7841, source := 4380000, kind := .article, named := 4230000, state := .inForce, anchorAt := 4230000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8504, source := 4880000, kind := .part, named := 0, state := .none, anchorAt := 4880000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 8741, source := 5080000, kind := .part, named := 0, state := .none, anchorAt := 5050000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 8762, source := 5090000, kind := .article, named := 110000, state := .inForce, anchorAt := 110000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8876, source := 5210000, kind := .article, named := 5130000, state := .inForce, anchorAt := 5130000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 8942, source := 5280000, kind := .article, named := 5120000, state := .inForce, anchorAt := 5120000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9260, source := 5500000, kind := .article, named := 6170000, state := .inForce, anchorAt := 6170000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9776, source := 5880000, kind := .article, named := 5840000, state := .inForce, anchorAt := 5840000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9833, source := 5910000, kind := .article, named := 1120000, state := .inForce, anchorAt := 1120000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 9941, source := 5970000, kind := .article, named := 5910000, state := .inForce, anchorAt := 5910000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10016, source := 5970400, kind := .article, named := 5970900, state := .inForce, anchorAt := 5970900, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10049, source := 5970600, kind := .part, named := 0, state := .none, anchorAt := 5970600, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 10067, source := 5970700, kind := .part, named := 0, state := .none, anchorAt := 5970700, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 10115, source := 5971100, kind := .part, named := 0, state := .none, anchorAt := 5971100, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 10148, source := 5971300, kind := .part, named := 0, state := .none, anchorAt := 5971300, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 10349, source := 6130000, kind := .article, named := 5450000, state := .inForce, anchorAt := 5450000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 10409, source := 6180000, kind := .article, named := 5280000, state := .inForce, anchorAt := 5280000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10457, source := 6220000, kind := .article, named := 6120000, state := .inForce, anchorAt := 6120000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10457, source := 6220000, kind := .article, named := 6000000, state := .inForce, anchorAt := 6000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10460, source := 6220000, kind := .article, named := 6150000, state := .inForce, anchorAt := 6150000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10526, source := 6270000, kind := .article, named := 60000, state := .inForce, anchorAt := 60000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10568, source := 6300000, kind := .article, named := 70000, state := .inForce, anchorAt := 70000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 10697, source := 6370000, kind := .article, named := 2130000, state := .inForce, anchorAt := 2130000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11069, source := 6630000, kind := .article, named := 5300000, state := .inForce, anchorAt := 5300000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11099, source := 6650000, kind := .article, named := 6200000, state := .inForce, anchorAt := 6200000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11240, source := 6760000, kind := .article, named := 6880000, state := .inForce, anchorAt := 6880000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11423, source := 6860000, kind := .article, named := 6780000, state := .inForce, anchorAt := 6780000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11492, source := 6910000, kind := .article, named := 6320000, state := .inForce, anchorAt := 6320000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11501, source := 6910000, kind := .article, named := 5300000, state := .inForce, anchorAt := 5300000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11528, source := 6930000, kind := .article, named := 5300000, state := .inForce, anchorAt := 5300000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11531, source := 6930000, kind := .article, named := 5380000, state := .inForce, anchorAt := 5380000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11537, source := 6930000, kind := .article, named := 5360000, state := .inForce, anchorAt := 5360000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11549, source := 6940000, kind := .article, named := 6650000, state := .inForce, anchorAt := 6650000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11555, source := 6940000, kind := .article, named := 5360000, state := .inForce, anchorAt := 5360000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11576, source := 6950000, kind := .part, named := 0, state := .none, anchorAt := 6940000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 11576, source := 6950000, kind := .other, named := 0, state := .none, anchorAt := 6940000, anchorBody := true, partNamed := 0, partAt := 5, counted := false },
  { line := 11576, source := 6950000, kind := .other, named := 0, state := .none, anchorAt := 6940000, anchorBody := true, partNamed := 0, partAt := 6, counted := false },
  { line := 11711, source := 7060000, kind := .article, named := 6930000, state := .inForce, anchorAt := 6930000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11714, source := 7060000, kind := .article, named := 6940000, state := .inForce, anchorAt := 6940000, anchorBody := true, partNamed := 0, partAt := 5, counted := false },
  { line := 11771, source := 7090000, kind := .article, named := 7080000, state := .inForce, anchorAt := 7080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 11804, source := 7110000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 12041, source := 7290000, kind := .article, named := 7200000, state := .inForce, anchorAt := 7200000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 12254, source := 7480000, kind := .article, named := 3340000, state := .inForce, anchorAt := 3340000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 12893, source := 7940000, kind := .part, named := 0, state := .none, anchorAt := 7930000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 12983, source := 8040000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 13130, source := 8100100, kind := .bareArticle, named := 8230000, state := .inForce, anchorAt := 8230000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 13130, source := 8100100, kind := .article, named := 8250000, state := .inForce, anchorAt := 8250000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 13130, source := 8100100, kind := .article, named := 8260000, state := .inForce, anchorAt := 8260000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 13130, source := 8100100, kind := .bareArticle, named := 12320100, state := .inForce, anchorAt := 12320100, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 13295, source := 8210000, kind := .article, named := 8160000, state := .inForce, anchorAt := 8160000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 13295, source := 8210000, kind := .article, named := 8180000, state := .inForce, anchorAt := 8180000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 13295, source := 8210000, kind := .article, named := 8220000, state := .inForce, anchorAt := 8220000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 13415, source := 8270000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 13427, source := 8280000, kind := .article, named := 7930000, state := .inForce, anchorAt := 7930000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 13541, source := 8370000, kind := .other, named := 0, state := .none, anchorAt := 8640000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 13811, source := 8590000, kind := .article, named := 8570000, state := .inForce, anchorAt := 8570000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 13823, source := 8600000, kind := .article, named := 6760000, state := .inForce, anchorAt := 6760000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 13895, source := 8690000, kind := .article, named := 6410000, state := .inForce, anchorAt := 6410000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 14633, source := 9280000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 14699, source := 9340000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 14729, source := 9370000, kind := .article, named := 2080000, state := .inForce, anchorAt := 2080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 14924, source := 9550000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 15062, source := 9650000, kind := .part, named := 0, state := .none, anchorAt := 9620000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 15062, source := 9650000, kind := .point, named := 0, state := .none, anchorAt := 9620000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 15062, source := 9650000, kind := .point, named := 0, state := .none, anchorAt := 9620000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 15062, source := 9650000, kind := .point, named := 0, state := .none, anchorAt := 9620000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 15062, source := 9650000, kind := .part, named := 0, state := .none, anchorAt := 9620000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 15476, source := 10040000, kind := .article, named := 2430000, state := .inForce, anchorAt := 2430000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 15935, source := 10370000, kind := .article, named := 3960000, state := .inForce, anchorAt := 3960000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16115, source := 10500000, kind := .article, named := 6250000, state := .inForce, anchorAt := 6250000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16115, source := 10500000, kind := .article, named := 5490000, state := .inForce, anchorAt := 5490000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16115, source := 10500000, kind := .article, named := 10480000, state := .inForce, anchorAt := 10480000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16121, source := 10500000, kind := .article, named := 10480000, state := .inForce, anchorAt := 10480000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16136, source := 10520000, kind := .article, named := 10480000, state := .inForce, anchorAt := 10480000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16145, source := 10530000, kind := .article, named := 10470000, state := .inForce, anchorAt := 10470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16157, source := 10540000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 16250, source := 10570000, kind := .article, named := 10540000, state := .inForce, anchorAt := 10540000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16256, source := 10570100, kind := .article, named := 2160000, state := .inForce, anchorAt := 2160000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 16283, source := 10580000, kind := .article, named := 6330000, state := .inForce, anchorAt := 6330000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16286, source := 10580000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 16289, source := 10580000, kind := .part, named := 0, state := .none, anchorAt := 10590000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 16289, source := 10580000, kind := .part, named := 0, state := .none, anchorAt := 10600000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 16289, source := 10580000, kind := .article, named := 10630000, state := .inForce, anchorAt := 10630000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16376, source := 10620000, kind := .article, named := 3880000, state := .inForce, anchorAt := 3880000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16388, source := 10630000, kind := .article, named := 280000, state := .inForce, anchorAt := 280000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16388, source := 10630000, kind := .article, named := 900000, state := .inForce, anchorAt := 900000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16496, source := 10690000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 16496, source := 10690000, kind := .other, named := 0, state := .none, anchorAt := 10530000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 16709, source := 10760200, kind := .article, named := 10760600, state := .inForce, anchorAt := 10760600, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16811, source := 10760800, kind := .article, named := 10750000, state := .inForce, anchorAt := 10750000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 16835, source := 10760900, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 17285, source := 11140000, kind := .article, named := 11090000, state := .inForce, anchorAt := 11090000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 17447, source := 11250000, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 17480, source := 11270000, kind := .article, named := 12850000, state := .inForce, anchorAt := 12850000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 17498, source := 11290000, kind := .part, named := 0, state := .none, anchorAt := 11260000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 17498, source := 11290000, kind := .article, named := 11280000, state := .inForce, anchorAt := 11280000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 17864, source := 11570000, kind := .article, named := 3440000, state := .inForce, anchorAt := 3440000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18296, source := 11930000, kind := .part, named := 0, state := .none, anchorAt := 11950000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 18338, source := 11960000, kind := .article, named := 11660000, state := .inForce, anchorAt := 11660000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18338, source := 11960000, kind := .bareArticle, named := 11870000, state := .inForce, anchorAt := 11870000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18428, source := 12000000, kind := .part, named := 0, state := .none, anchorAt := 12000000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 18458, source := 12020000, kind := .article, named := 11950000, state := .inForce, anchorAt := 11950000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 18482, source := 12050000, kind := .article, named := 12000000, state := .inForce, anchorAt := 12000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18500, source := 12060000, kind := .article, named := 11780000, state := .inForce, anchorAt := 11780000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18500, source := 12060000, kind := .bareArticle, named := 11790000, state := .inForce, anchorAt := 11790000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18518, source := 12070000, kind := .article, named := 12000000, state := .inForce, anchorAt := 12000000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18653, source := 12140000, kind := .article, named := 5360000, state := .inForce, anchorAt := 5360000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18710, source := 12190000, kind := .article, named := 6080000, state := .inForce, anchorAt := 6080000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18719, source := 12200000, kind := .article, named := 460000, state := .inForce, anchorAt := 460000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 18749, source := 12220000, kind := .article, named := 20000, state := .inForce, anchorAt := 20000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18758, source := 12230000, kind := .article, named := 12610000, state := .inForce, anchorAt := 12610000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 18770, source := 12240000, kind := .part, named := 0, state := .none, anchorAt := 12240000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 18911, source := 12320100, kind := .article, named := 12730000, state := .inForce, anchorAt := 12730000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19076, source := 12440000, kind := .article, named := 12420000, state := .inForce, anchorAt := 12410000, anchorBody := true, partNamed := 0, partAt := 1, counted := false },
  { line := 19079, source := 12440000, kind := .article, named := 12220000, state := .inForce, anchorAt := 12220000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19103, source := 12470000, kind := .article, named := 2070000, state := .inForce, anchorAt := 2070000, anchorBody := true, partNamed := 4, partAt := 4, counted := false },
  { line := 19106, source := 12470000, kind := .article, named := 12510000, state := .inForce, anchorAt := 12510000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19127, source := 12480000, kind := .article, named := 12530000, state := .inForce, anchorAt := 12530000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19202, source := 12520000, kind := .article, named := 12470000, state := .inForce, anchorAt := 12470000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19214, source := 12530000, kind := .article, named := 12480000, state := .inForce, anchorAt := 12480000, anchorBody := true, partNamed := 0, partAt := 2, counted := false },
  { line := 19214, source := 12530000, kind := .article, named := 12520000, state := .inForce, anchorAt := 12520000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19253, source := 12540000, kind := .article, named := 2250000, state := .inForce, anchorAt := 2250000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19253, source := 12540000, kind := .bareArticle, named := 2310000, state := .inForce, anchorAt := 2310000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19280, source := 12560000, kind := .article, named := 2130000, state := .inForce, anchorAt := 2130000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19307, source := 12580000, kind := .article, named := 12590000, state := .inForce, anchorAt := 12590000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19421, source := 12680000, kind := .article, named := 12700000, state := .inForce, anchorAt := 12700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19424, source := 12680000, kind := .part, named := 0, state := .none, anchorAt := 12700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19472, source := 12720000, kind := .article, named := 12700000, state := .inForce, anchorAt := 12700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19487, source := 12730000, kind := .article, named := 12700000, state := .inForce, anchorAt := 12700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19523, source := 12740000, kind := .article, named := 2250000, state := .inForce, anchorAt := 2250000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19523, source := 12740000, kind := .bareArticle, named := 2290000, state := .inForce, anchorAt := 2290000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19523, source := 12740000, kind := .bareArticle, named := 2330000, state := .inForce, anchorAt := 2330000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19580, source := 12770000, kind := .article, named := 12310000, state := .inForce, anchorAt := 12310000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19586, source := 12770000, kind := .article, named := 12830000, state := .inForce, anchorAt := 12830000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 19610, source := 12800000, kind := .part, named := 0, state := .none, anchorAt := 12720000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 19610, source := 12800000, kind := .article, named := 12720000, state := .inForce, anchorAt := 12720000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 19640, source := 12810000, kind := .part, named := 0, state := .none, anchorAt := 12810000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 19640, source := 12810000, kind := .other, named := 0, state := .none, anchorAt := 12810000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 19841, source := 12940000, kind := .part, named := 0, state := .none, anchorAt := 12900000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 19859, source := 12950000, kind := .part, named := 0, state := .none, anchorAt := 12950000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 19859, source := 12950000, kind := .other, named := 0, state := .none, anchorAt := 12950000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 20033, source := 0, kind := .article, named := 12770000, state := .inForce, anchorAt := 12770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20042, source := 0, kind := .article, named := 3440000, state := .inForce, anchorAt := 3440000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20057, source := 0, kind := .article, named := 2570000, state := .inForce, anchorAt := 2570000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20057, source := 0, kind := .bareArticle, named := 2580000, state := .inForce, anchorAt := 2580000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20057, source := 0, kind := .bareArticle, named := 3620000, state := .inForce, anchorAt := 3620000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20057, source := 0, kind := .bareArticle, named := 5590000, state := .inForce, anchorAt := 5590000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20057, source := 0, kind := .bareArticle, named := 6810000, state := .inForce, anchorAt := 6810000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20057, source := 0, kind := .bareArticle, named := 7280000, state := .inForce, anchorAt := 7280000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20057, source := 0, kind := .bareArticle, named := 7860000, state := .inForce, anchorAt := 7860000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20057, source := 0, kind := .bareArticle, named := 12930000, state := .inForce, anchorAt := 12930000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20090, source := 0, kind := .part, named := 0, state := .none, anchorAt := 1040000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 20090, source := 0, kind := .other, named := 0, state := .none, anchorAt := 1040000, anchorBody := true, partNamed := 0, partAt := 3, counted := false },
  { line := 20096, source := 0, kind := .part, named := 0, state := .none, anchorAt := 1070000, anchorBody := true, partNamed := 2, partAt := 2, counted := false },
  { line := 20096, source := 0, kind := .part, named := 0, state := .none, anchorAt := 5230000, anchorBody := true, partNamed := 1, partAt := 1, counted := false },
  { line := 20096, source := 0, kind := .part, named := 0, state := .none, anchorAt := 5590000, anchorBody := true, partNamed := 3, partAt := 3, counted := false },
  { line := 20102, source := 0, kind := .article, named := 6250000, state := .inForce, anchorAt := 6250000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20111, source := 0, kind := .article, named := 12690000, state := .inForce, anchorAt := 12690000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20111, source := 0, kind := .bareArticle, named := 12700000, state := .inForce, anchorAt := 12700000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20111, source := 0, kind := .bareArticle, named := 12710000, state := .inForce, anchorAt := 12710000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20111, source := 0, kind := .bareArticle, named := 12720000, state := .inForce, anchorAt := 12720000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20111, source := 0, kind := .bareArticle, named := 12730000, state := .inForce, anchorAt := 12730000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20111, source := 0, kind := .bareArticle, named := 12760000, state := .inForce, anchorAt := 12760000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20111, source := 0, kind := .bareArticle, named := 12770000, state := .inForce, anchorAt := 12770000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20111, source := 0, kind := .bareArticle, named := 12830000, state := .inForce, anchorAt := 12830000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20111, source := 0, kind := .bareArticle, named := 12980000, state := .inForce, anchorAt := 12980000, anchorBody := false, partNamed := 0, partAt := 0, counted := false },
  { line := 20114, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20123, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20123, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20123, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20126, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20129, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20129, source := 0, kind := .other, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20180, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20183, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20219, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20228, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20252, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20252, source := 0, kind := .point, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20270, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20300, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20327, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20333, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20363, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20372, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20396, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20396, source := 0, kind := .point, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20414, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
  { line := 20447, source := 0, kind := .part, named := 0, state := .none, anchorAt := 0, anchorBody := true, partNamed := 0, partAt := 0, counted := true },
]

/-- Every «частиною … цієї статті», «пунктом … частини … цієї статті», «пунктом … цієї
частини», and the same about another article («… статті N цього Кодексу», `other`), where
the article spoken of numbers its parts: does the part, or the point, exist. -/
def selfReferences : List SelfRef := [
  { line := 387, article := 60000, part := 1, point := false, other := false, found := true },
  { line := 387, article := 60000, part := 2, point := false, other := false, found := true },
  { line := 387, article := 60000, part := 3, point := false, other := false, found := true },
  { line := 510, article := 130000, part := 2, point := false, other := false, found := true },
  { line := 510, article := 130000, part := 5, point := false, other := false, found := true },
  { line := 585, article := 160000, part := 2, point := false, other := true, found := true },
  { line := 585, article := 160000, part := 5, point := false, other := true, found := true },
  { line := 1377, article := 610000, part := 1, point := false, other := true, found := true },
  { line := 1377, article := 610000, part := 2, point := false, other := true, found := true },
  { line := 1515, article := 710000, part := 1, point := false, other := false, found := true },
  { line := 2070, article := 990000, part := 2, point := false, other := true, found := true },
  { line := 2331, article := 1070000, part := 2, point := false, other := false, found := true },
  { line := 2331, article := 1070000, part := 3, point := false, other := false, found := true },
  { line := 2406, article := 1100000, part := 1, point := false, other := false, found := true },
  { line := 2847, article := 1270000, part := 2, point := false, other := true, found := true },
  { line := 2850, article := 1270000, part := 3, point := false, other := true, found := true },
  { line := 2886, article := 1290000, part := 1, point := false, other := false, found := true },
  { line := 2895, article := 1300000, part := 1, point := false, other := false, found := true },
  { line := 3153, article := 1530000, part := 1, point := false, other := false, found := true },
  { line := 3402, article := 1660000, part := 1, point := false, other := false, found := true },
  { line := 3417, article := 1660000, part := 3, point := false, other := false, found := true },
  { line := 3591, article := 1790100, part := 1, point := false, other := false, found := true },
  { line := 4031, article := 2080000, part := 1, point := false, other := true, found := true },
  { line := 4034, article := 2080000, part := 1, point := false, other := true, found := true },
  { line := 4127, article := 2130000, part := 3, point := false, other := false, found := true },
  { line := 4151, article := 2150000, part := 1, point := false, other := true, found := true },
  { line := 4151, article := 2150000, part := 3, point := false, other := true, found := true },
  { line := 4151, article := 2150000, part := 5, point := false, other := true, found := true },
  { line := 4151, article := 2150000, part := 6, point := false, other := true, found := true },
  { line := 4175, article := 2160000, part := 1, point := false, other := false, found := true },
  { line := 4175, article := 2160000, part := 2, point := false, other := false, found := true },
  { line := 4238, article := 2210000, part := 1, point := false, other := false, found := true },
  { line := 4247, article := 2210000, part := 3, point := false, other := true, found := true },
  { line := 4364, article := 2300000, part := 1, point := false, other := true, found := true },
  { line := 4532, article := 2450000, part := 4, point := false, other := false, found := true },
  { line := 4664, article := 2500000, part := 2, point := false, other := false, found := true },
  { line := 4664, article := 2500000, part := 3, point := false, other := false, found := true },
  { line := 4862, article := 2610000, part := 1, point := false, other := false, found := true },
  { line := 4862, article := 2610000, part := 2, point := false, other := false, found := true },
  { line := 4889, article := 2630000, part := 1, point := false, other := false, found := true },
  { line := 5243, article := 2850000, part := 2, point := false, other := false, found := true },
  { line := 5258, article := 2860000, part := 1, point := false, other := false, found := true },
  { line := 5558, article := 3030000, part := 2, point := false, other := false, found := true },
  { line := 5558, article := 3030000, part := 3, point := false, other := false, found := true },
  { line := 5570, article := 3050000, part := 3, point := false, other := true, found := true },
  { line := 5570, article := 3050000, part := 4, point := false, other := true, found := true },
  { line := 5588, article := 3060000, part := 4, point := false, other := true, found := true },
  { line := 5591, article := 3060000, part := 4, point := false, other := true, found := true },
  { line := 5618, article := 3080000, part := 4, point := false, other := true, found := true },
  { line := 5621, article := 3080000, part := 4, point := false, other := true, found := true },
  { line := 5828, article := 3210000, part := 2, point := false, other := true, found := true },
  { line := 6290, article := 3480000, part := 1, point := false, other := false, found := true },
  { line := 6524, article := 3640000, part := 2, point := false, other := true, found := true },
  { line := 6926, article := 3880000, part := 2, point := false, other := false, found := true },
  { line := 7367, article := 4130000, part := 3, point := false, other := false, found := true },
  { line := 7373, article := 4130000, part := 5, point := false, other := false, found := true },
  { line := 7697, article := 4320000, part := 2, point := true, other := false, found := true },
  { line := 7697, article := 4320000, part := 2, point := true, other := false, found := true },
  { line := 7973, article := 4480000, part := 1, point := false, other := false, found := true },
  { line := 8240, article := 4650000, part := 1, point := false, other := false, found := true },
  { line := 8504, article := 4880000, part := 1, point := false, other := false, found := true },
  { line := 8741, article := 5080000, part := 1, point := false, other := true, found := true },
  { line := 9770, article := 5880000, part := 4, point := false, other := false, found := true },
  { line := 10049, article := 5970600, part := 2, point := false, other := false, found := true },
  { line := 10067, article := 5970700, part := 1, point := false, other := false, found := true },
  { line := 10067, article := 5970700, part := 1, point := true, other := false, found := true },
  { line := 10076, article := 5970800, part := 1, point := false, other := false, found := true },
  { line := 10115, article := 5971100, part := 1, point := false, other := false, found := true },
  { line := 10148, article := 5971300, part := 1, point := false, other := false, found := true },
  { line := 10349, article := 6130000, part := 4, point := false, other := true, found := true },
  { line := 10628, article := 6330000, part := 2, point := false, other := false, found := true },
  { line := 10913, article := 6520000, part := 4, point := false, other := false, found := true },
  { line := 11024, article := 6580100, part := 1, point := false, other := false, found := true },
  { line := 11402, article := 6840000, part := 1, point := false, other := false, found := true },
  { line := 11402, article := 6840000, part := 2, point := false, other := false, found := true },
  { line := 11438, article := 6870000, part := 1, point := false, other := false, found := true },
  { line := 11459, article := 6880000, part := 1, point := false, other := false, found := true },
  { line := 11576, article := 6950000, part := 3, point := false, other := true, found := true },
  { line := 11576, article := 6950000, part := 5, point := false, other := true, found := true },
  { line := 11576, article := 6950000, part := 6, point := false, other := true, found := true },
  { line := 11714, article := 7060000, part := 5, point := false, other := true, found := true },
  { line := 11756, article := 7080000, part := 1, point := false, other := false, found := true },
  { line := 12041, article := 7290000, part := 1, point := false, other := true, found := true },
  { line := 12893, article := 7940000, part := 2, point := false, other := true, found := true },
  { line := 13226, article := 8170000, part := 1, point := false, other := false, found := true },
  { line := 13958, article := 8740000, part := 1, point := false, other := false, found := true },
  { line := 14003, article := 8770000, part := 3, point := false, other := false, found := true },
  { line := 14360, article := 9040000, part := 1, point := false, other := false, found := true },
  { line := 14693, article := 9330000, part := 1, point := false, other := false, found := true },
  { line := 15062, article := 9650000, part := 2, point := false, other := true, found := true },
  { line := 15980, article := 10420000, part := 1, point := false, other := false, found := true },
  { line := 15998, article := 10430000, part := 2, point := false, other := false, found := true },
  { line := 16025, article := 10440000, part := 1, point := true, other := false, found := true },
  { line := 16256, article := 10570100, part := 1, point := false, other := true, found := true },
  { line := 16265, article := 10570100, part := 2, point := false, other := false, found := true },
  { line := 16268, article := 10570100, part := 1, point := false, other := false, found := true },
  { line := 16289, article := 10580000, part := 3, point := false, other := false, found := true },
  { line := 16514, article := 10700000, part := 1, point := false, other := false, found := true },
  { line := 16583, article := 10740000, part := 2, point := false, other := false, found := true },
  { line := 16583, article := 10740000, part := 3, point := false, other := false, found := true },
  { line := 16586, article := 10740000, part := 2, point := false, other := false, found := true },
  { line := 16586, article := 10740000, part := 3, point := false, other := false, found := true },
  { line := 16652, article := 10750100, part := 2, point := false, other := false, found := true },
  { line := 16778, article := 10760700, part := 2, point := false, other := false, found := true },
  { line := 17975, article := 11670000, part := 2, point := false, other := false, found := true },
  { line := 18122, article := 11780000, part := 1, point := false, other := false, found := true },
  { line := 18122, article := 11780000, part := 1, point := false, other := false, found := true },
  { line := 18296, article := 11930000, part := 1, point := false, other := true, found := true },
  { line := 18380, article := 11980000, part := 1, point := false, other := false, found := true },
  { line := 18380, article := 11980000, part := 3, point := false, other := false, found := true },
  { line := 18428, article := 12000000, part := 1, point := false, other := false, found := true },
  { line := 18428, article := 12000000, part := 1, point := true, other := false, found := true },
  { line := 18428, article := 12000000, part := 1, point := true, other := false, found := true },
  { line := 18458, article := 12020000, part := 1, point := false, other := true, found := true },
  { line := 18572, article := 12100000, part := 1, point := false, other := false, found := true },
  { line := 18719, article := 12200000, part := 3, point := false, other := true, found := true },
  { line := 19103, article := 12470000, part := 4, point := false, other := true, found := true },
  { line := 19109, article := 12470000, part := 3, point := false, other := false, found := true },
  { line := 19199, article := 12520000, part := 1, point := false, other := false, found := true },
  { line := 19199, article := 12520000, part := 6, point := false, other := false, found := true },
  { line := 19205, article := 12520000, part := 1, point := false, other := false, found := true },
  { line := 19205, article := 12520000, part := 6, point := false, other := false, found := true },
  { line := 19424, article := 12680000, part := 2, point := false, other := true, found := true },
  { line := 19424, article := 12680000, part := 4, point := false, other := true, found := true },
  { line := 19610, article := 12800000, part := 2, point := false, other := true, found := true },
  { line := 19610, article := 12800000, part := 3, point := false, other := true, found := true },
  { line := 19640, article := 12810000, part := 2, point := false, other := false, found := true },
  { line := 19640, article := 12810000, part := 3, point := false, other := false, found := true },
  { line := 19817, article := 12920000, part := 1, point := false, other := false, found := true },
  { line := 19817, article := 12920000, part := 2, point := false, other := false, found := true },
  { line := 19841, article := 12940000, part := 3, point := false, other := true, found := true },
  { line := 19859, article := 12950000, part := 2, point := false, other := false, found := true },
  { line := 19859, article := 12950000, part := 3, point := false, other := false, found := true },
  { line := 19922, article := 13000000, part := 1, point := false, other := false, found := true },
  { line := 19922, article := 13000000, part := 2, point := false, other := false, found := true },
]

/-- Lines where a part has a second point with a number it already has. -/
def duplicatePoints : List Nat := []

/-- Line 17081: 1100. -/
def chequePaymentArticle : List Nat := [1100]
/-- Line 20096: другого / четвертої / 153. -/
def foundingParagraphNamed : List Nat := [2, 4, 153]
/-- Line 3153: першою. -/
def foundersLiabilityPartNamed : List Nat := [1]
/-- Line 3150: 3. -/
def foundersLiabilityPart : List Nat := [3]
/-- Line 3156: 4. -/
def soleFounderPart : List Nat := [4]
/-- Line 3159: 5. -/
def nextPart : List Nat := [5]
/-- Line 18326: 2. -/
def notWorkingMinimumWage : List Nat := [1195]
/-- Line 18359: якщо потерпілий на момент завдання йому шкоди не працював. -/
def notWorkingFormerEarnings : List Nat := [1197]
/-- Line 19580: 1231. -/
def creditorsClaimsArticleNamed : List Nat := [1231]
/-- Line 18878: 1231. -/
def article1231Title : List Nat := [1231]
/-- Line 19619: 1281. -/
def claimsArticle : List Nat := [1281]
/-- Line 1377: першою / другою. -/
def guardianshipException : List Nat := [1, 2]
/-- Line 1359: 1. -/
def courtGuardianOfIncapable : List Nat := [1]
/-- Line 1362: 2. -/
def courtCuratorOfLimited : List Nat := [2]
/-- Line 1365: 3. -/
def courtGuardianOfChild : List Nat := [3]
/-- Line 1368: 4. -/
def courtCuratorOfMinor : List Nat := [4]
/-- Line 20141: 22 1. -/
def firstPoint221 : List Nat := [2201]
/-- Line 20150: 22 1. -/
def secondPoint221 : List Nat := [2201]
/-- Line 5222: чотирнадцяти. -/
def consentToTreatmentFrom : List Nat := [14]
/-- Line 5225: повнолітня. -/
def refusalOfTreatmentBy : List Nat := [18]
/-- Line 5237: повнолітня. -/
def healthInformationFor : List Nat := [18]
/-- Line 5693: чотирнадцяти / опікунів. -/
def travelInside : List Nat := [14]
/-- Line 5702: шістнадцяти / піклувальників. -/
def travelAbroad : List Nat := [16]
/-- Line 20057: 257 / 258 / 362 / 559 / 681 / 728 / 786 / 1293. -/
def quarantineExtends : List Nat := [257, 258, 362, 559, 681, 728, 786, 1293]
/-- Line 13841: один / три. -/
def contractorLimitation : List Nat := [863]
/-- Line 17102: один. -/
def chequeLimitation : List Nat := [1106]
/-- Line 10049: другою. -/
def trustRightsReferTo : List Nat := [2]
/-- Line 4838: неповнолітньої особи. -/
def limitationStartsForMinor : List Nat := [261]
/-- Line 19373: неповнолітня або непрацездатна особа. -/
def dependantIs : List Nat := [1265]
/-- Line 19472: вважається таким що не прийняв її. -/
def heirDeemedNotAccepted : List Nat := [1272]
/-- Line 19421: вважається таким що прийняв спадщину. -/
def heirDeemedAccepted : List Nat := [1268]
/-- Line 4028: правочини між юридичними особами. -/
def writtenBetweenEntities : List Nat := [1]
/-- Line 4031: крім правочинів передбачених частиною першою статті 206. -/
def writtenWithEntity : List Nat := [2]
/-- Line 20396: кредитор. -/
def leasingPointSaysCreditor : List Nat := [32]
/-- Line 6437: вважаються рівними. -/
def sharesAreEqual : List Nat := [1]
/-- Line 6440: визначається з урахуванням вкладу. -/
def sharesByContribution : List Nat := [2]
/-- Line 2886: якщо інше не встановлено. -/
def partnershipGoesOnUnless : List Nat := [129]
/-- Line 2916: якщо це передбачено. -/
def partnershipGoesOnIf : List Nat := [132]
/-- Line 8657: виникає з дати державної реєстрації. -/
def indicationArises : List Nat := [501]
/-- Line 8693: є чинним з дати наступної за датою державної реєстрації. -/
def indicationIsValid : List Nat := [504]
/-- Line 2964: п'ятдесяти / повного товариства. -/
def contributorsCap : List Nat := [50]
/-- Line 2598: місяця / коли він дізнався або мав дізнатися про таку відмову. -/
def creditorMonthFrom : List Nat := [3]
/-- Line 2607: місячний / після одержання повідомлення про повну або часткову відмову. -/
def creditorMonthAfter : List Nat := [5]
/-- Line 5963: не набуває право власності на нову річ. -/
def reworkerGetsNothing : List Nat := [2]
/-- Line 5969: право власності на нову річ набуває за її бажанням особа яка здійснила таку переробку. -/
def reworkerGetsTheThing : List Nat := [4]
/-- Line 7229: трьох. -/
def servitudeNonUseYears : List Nat := [3]
/-- Line 7208: один. -/
def familyAbsenceYears : List Nat := [1]
/-- Line 13712: виправити їх за свій рахунок з правом на відшкодування своїх витрат. -/
def repairByDefault : List Nat := [852]
/-- Line 13793: якщо право замовника усувати їх встановлено договором. -/
def repairIfContract : List Nat := [858]
/-- Line 14474: визначаються за домовленістю між ними. -/
def carriersByAgreement : List Nat := [2]
/-- Line 14477: визначаються законом україни про мультимодальні перевезення. -/
def carriersByLaw : List Nat := [3]
/-- Line 16376: 388. -/
def mistakenFundsReferTo : List Nat := [388]
/-- Line 6899: 388 / право власника на витребування майна від добросовісного набувача. -/
def article388IsAbout : List Nat := [388]
/-- Line 17696: строк. -/
def rewardNoticeMustName : List Nat := [1144]
/-- Line 17708: може бути встановлений строк. -/
def rewardTermMayBeSet : List Nat := [1146]
/-- Line 14606: можливим є пред'явлення йому претензії. -/
def claimIsPossible : List Nat := [1]
/-- Line 14612: у разі повної або часткової відмови перевізника задовольнити претензію або неодержання від перевізника відповіді / місячний. -/
def suitAfterClaim : List Nat := [2]
/-- Line 8960: семиденний. -/
def onDemandDays : List Nat := [7]
/-- Line 16103: тридцяти. -/
def loanOnDemandDays : List Nat := [30]
/-- Line 15965: установника управління. -/
def settlorBankrupt : List Nat := [1040]
/-- Line 16028: фізичної особи установника управління. -/
def settlorBankruptInList : List Nat := [1044]

theorem reference_count : references.length = 262 := rfl
theorem self_reference_count : selfReferences.length = 135 := rfl

/-- Links whose words name an article that is not in force: the line and the article. -/
theorem named_articles_not_in_force :
    (references.filter (·.namesDead)).map (fun r => (r.line, r.named)) =
      [(3000, 1470000)] := by
  decide

/-- Links whose words name an article in force while the anchor stands in another article. -/
theorem anchors_in_another_article :
    (references.filter (·.anchorElsewhere)).map (fun r => (r.line, r.named, r.anchorAt)) =
      [(19076, 12420000, 12410000)] := by
  decide

/-- Links whose words name one part while the anchor stands in another: the line, the part
named, the part the anchor stands in. Only articles that number their parts. -/
theorem parts_elsewhere :
    ((references.filter (fun r => r.partElsewhere && !r.counted)).map (fun r => (r.line, r.partNamed, r.partAt))) =
      [] := by
  decide

/-- The same for articles that do not number their parts, where a part is a count of paragraphs. -/
theorem parts_elsewhere_by_count :
    ((references.filter (fun r => r.partElsewhere && r.counted)).length) =
      0 := by
  decide

/-- Self-references to a part or a point the article does not have: the line and the part. -/
theorem self_references_missing :
    (selfReferences.filter (fun r => !r.found)).map (fun r => (r.line, r.part)) =
      [] := by
  decide

/-- The obligations of the founders stand in part three of article 153, and the same part
speaks of «part one of this article». -/
theorem founders_liability_names_another_part : foundersLiabilityPart ≠ foundersLiabilityPartNamed := by
  decide

/-- Two articles say how to count the earnings of a victim who was not working: 1195 and 1197. -/
theorem not_working_victim_is_named_twice : notWorkingMinimumWage = [1195] ∧ notWorkingFormerEarnings = [1197] := by
  decide

/-- Article 1277 speaks of claims «filed under article 1231»; the article on how a creditor
files claims is 1281. -/
theorem creditors_claims_article_differs : creditorsClaimsArticleNamed = article1231Title ∧ creditorsClaimsArticleNamed ≠ claimsArticle := by
  decide

/-- Article 61 excepts «parts one and two» of article 60; the court cases about children stand
in its parts three and four. -/
theorem exception_points_to_the_adult_parts :
    guardianshipException = courtGuardianOfIncapable ++ courtCuratorOfLimited ∧
      (courtGuardianOfChild ++ courtCuratorOfMinor).all (fun p => !guardianshipException.contains p) = true := by
  decide

/-- Two points of the final provisions carry the number 22-1. -/
theorem two_points_22_1 : firstPoint221 = secondPoint221 := by
  decide

/-- Consent to treatment from fourteen; refusal and information for an adult. -/
theorem consent_comes_before_refusal :
    (consentToTreatmentFrom.zip (refusalOfTreatmentBy ++ healthInformationFor)).all (fun p => decide (p.1 < p.2)) = true := by
  decide

/-- The quarantine point extends eight articles; the one-year periods of articles 863 and 1106
are not among them. -/
theorem quarantine_list_leaves_two_out :
    (contractorLimitation ++ chequeLimitation).all (fun a => !quarantineExtends.contains a) = true := by
  decide

/-- The wordings of the remaining second-pass findings stand as pinned. -/
theorem second_pass_wordings :
    travelInside = [14] ∧ travelAbroad = [16] ∧ trustRightsReferTo = [2] ∧ limitationStartsForMinor = [261] ∧ dependantIs = [1265] ∧
      heirDeemedNotAccepted = [1272] ∧ heirDeemedAccepted = [1268] ∧ writtenBetweenEntities = [1] ∧ writtenWithEntity = [2] ∧
      leasingPointSaysCreditor = [32] := by
  decide

/-- The general term for an obligation on demand is seven days; a loan on demand has thirty. -/
theorem loan_term_is_longer_than_the_general :
    (onDemandDays.zip loanOnDemandDays).all (fun p => decide (p.1 < p.2)) = true := by
  decide

/-- One year of absence ends a family member's right of use; three years of non-use end a
servitude in the same chapter. -/
theorem family_right_ends_sooner :
    (familyAbsenceYears.zip servitudeNonUseYears).all (fun p => decide (p.1 < p.2)) = true := by
  decide

/-- Pairs of wordings that give two results for one case, as read line by line. -/
theorem linear_read_pairs :
    sharesAreEqual = [1] ∧ sharesByContribution = [2] ∧ partnershipGoesOnUnless = [129] ∧ partnershipGoesOnIf = [132] ∧
      indicationArises = [501] ∧ indicationIsValid = [504] ∧ creditorMonthFrom = [3] ∧ creditorMonthAfter = [5] ∧
      reworkerGetsNothing = [2] ∧ reworkerGetsTheThing = [4] ∧ repairByDefault = [852] ∧ repairIfContract = [858] ∧
      carriersByAgreement = [2] ∧ carriersByLaw = [3] ∧ rewardNoticeMustName = [1144] ∧ rewardTermMayBeSet = [1146] ∧
      claimIsPossible = [1] ∧ suitAfterClaim = [2] ∧ settlorBankrupt = [1040] ∧ settlorBankruptInList = [1044] := by
  decide

/-- Article 1062 sends to article 388, whose title speaks of recovery from a good-faith acquirer;
article 135 caps the contributions by the capital of a «повне товариство». -/
theorem two_misdirected_wordings : mistakenFundsReferTo = article388IsAbout ∧ contributorsCap = [50] := by
  decide

end CivilReferences.Generated
