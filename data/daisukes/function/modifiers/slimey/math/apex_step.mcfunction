scoreboard players operation #u daisukes.slimey -= #g daisukes.slimey
scoreboard players operation #u daisukes.slimey *= #98 daisukes.slimey
scoreboard players operation #u daisukes.slimey /= #100 daisukes.slimey
scoreboard players add #i daisukes.slimey 1
execute if score #u daisukes.slimey matches 1.. if score #i daisukes.slimey matches ..999 run function daisukes:modifiers/slimey/math/apex_step
