# Does a player fit here? The body's 4 corners (0.6 wide), at feet, waist and head: air, grass, flowers, snow or leaves
# (nothing that suffocates)
execute unless block ~0.29 ~ ~0.29 #daisukes:anchor/open unless block ~0.29 ~ ~0.29 #minecraft:leaves run return 0
execute unless block ~-0.29 ~ ~0.29 #daisukes:anchor/open unless block ~-0.29 ~ ~0.29 #minecraft:leaves run return 0
execute unless block ~0.29 ~ ~-0.29 #daisukes:anchor/open unless block ~0.29 ~ ~-0.29 #minecraft:leaves run return 0
execute unless block ~-0.29 ~ ~-0.29 #daisukes:anchor/open unless block ~-0.29 ~ ~-0.29 #minecraft:leaves run return 0
execute unless block ~0.29 ~1 ~0.29 #daisukes:anchor/open unless block ~0.29 ~1 ~0.29 #minecraft:leaves run return 0
execute unless block ~-0.29 ~1 ~0.29 #daisukes:anchor/open unless block ~-0.29 ~1 ~0.29 #minecraft:leaves run return 0
execute unless block ~0.29 ~1 ~-0.29 #daisukes:anchor/open unless block ~0.29 ~1 ~-0.29 #minecraft:leaves run return 0
execute unless block ~-0.29 ~1 ~-0.29 #daisukes:anchor/open unless block ~-0.29 ~1 ~-0.29 #minecraft:leaves run return 0
execute unless block ~0.29 ~1.8 ~0.29 #daisukes:anchor/open unless block ~0.29 ~1.8 ~0.29 #minecraft:leaves run return 0
execute unless block ~-0.29 ~1.8 ~0.29 #daisukes:anchor/open unless block ~-0.29 ~1.8 ~0.29 #minecraft:leaves run return 0
execute unless block ~0.29 ~1.8 ~-0.29 #daisukes:anchor/open unless block ~0.29 ~1.8 ~-0.29 #minecraft:leaves run return 0
execute unless block ~-0.29 ~1.8 ~-0.29 #daisukes:anchor/open unless block ~-0.29 ~1.8 ~-0.29 #minecraft:leaves run return 0
return 1
