# Every second while Long Live the King is not active (core/leftovers): crowns and Kings that were in unloaded chunks when
# it ended, and players who wore a crown and were offline.
# (The protected monsters' Resistance ends by itself within 1 s, and heirs without a crown have no effect)
execute if data storage daisukes:state {active: ["king"]} run return 0
kill @e[type=minecraft:text_display,tag=daisukes.king_crown]
execute as @e[tag=daisukes.king] run function daisukes:modifiers/king/ruler/strip
tag @a[tag=daisukes.king_wearer] remove daisukes.king_wearer
