# Length 3 + level/2 (3, 4, 4, 5) and reading time 22 - 2 x level (20, 18, 16, 14 ticks)
scoreboard players add #len daisukes.rush 8
scoreboard players set #t daisukes.rush 22
scoreboard players operation #t daisukes.rush -= #lv daisukes.rush
scoreboard players operation #t daisukes.rush -= #lv daisukes.rush
# Time per press (ticks) by level
execute if score #lv daisukes.rush matches 1 run scoreboard players set #b daisukes.rush 14
execute if score #lv daisukes.rush matches 2 run scoreboard players set #b daisukes.rush 12
execute if score #lv daisukes.rush matches 3 run scoreboard players set #b daisukes.rush 10
execute if score #lv daisukes.rush matches 4 run scoreboard players set #b daisukes.rush 8
scoreboard players set #b daisukes.rush 8
scoreboard players set #t daisukes.rush 14
function daisukes:modifiers/arrow_rush/gen/step
