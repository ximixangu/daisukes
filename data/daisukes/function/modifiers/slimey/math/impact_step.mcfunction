# Un tick mes de caiguda, si el moviment d'ara (#u) encara comenca abans de #lim
scoreboard players operation #t daisukes.slimey = #s daisukes.slimey
scoreboard players operation #t daisukes.slimey += #u daisukes.slimey
execute if score #t daisukes.slimey > #lim daisukes.slimey run return 0
scoreboard players operation #s daisukes.slimey = #t daisukes.slimey
scoreboard players operation #u daisukes.slimey += #g daisukes.slimey
scoreboard players operation #u daisukes.slimey *= #98 daisukes.slimey
scoreboard players operation #u daisukes.slimey /= #100 daisukes.slimey
scoreboard players add #i daisukes.slimey 1
execute if score #i daisukes.slimey matches ..1999 run function daisukes:modifiers/slimey/math/impact_step
