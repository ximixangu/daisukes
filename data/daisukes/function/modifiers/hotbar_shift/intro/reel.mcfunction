# Progress p (0 to 1000) and smooth braking: e = 1000 - (1000-p)^3 / 1000000
scoreboard players operation #p daisukes.shift = #time daisukes.shift
scoreboard players operation #p daisukes.shift *= #1000 daisukes.shift
scoreboard players operation #p daisukes.shift /= #roll daisukes.shift
scoreboard players set #q daisukes.shift 1000
scoreboard players operation #q daisukes.shift -= #p daisukes.shift
scoreboard players operation #e daisukes.shift = #q daisukes.shift
scoreboard players operation #e daisukes.shift *= #q daisukes.shift
scoreboard players operation #e daisukes.shift /= #1000 daisukes.shift
scoreboard players operation #e daisukes.shift *= #q daisukes.shift
scoreboard players operation #e daisukes.shift /= #1000 daisukes.shift
scoreboard players set #off daisukes.shift 1000
scoreboard players operation #off daisukes.shift -= #e daisukes.shift
# Row offset, in hundredths of a slot (at the end, exactly #num slots)
scoreboard players operation #off daisukes.shift *= #num daisukes.shift
scoreboard players operation #off daisukes.shift /= #10 daisukes.shift
# Every slot passed: a click and a new number on the boss bar
scoreboard players operation #c daisukes.shift = #off daisukes.shift
scoreboard players operation #c daisukes.shift /= #100 daisukes.shift
execute if score #c daisukes.shift > #step daisukes.shift run function daisukes:modifiers/hotbar_shift/intro/step
execute store result bossbar daisukes:shift value run scoreboard players get #p daisukes.shift
