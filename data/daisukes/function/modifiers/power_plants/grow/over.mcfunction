# As an uprooted garden creeper, where it is (every #grow_step ticks): it grows 1 %, up to #max_size, if its head
# fits at the new size (grow/scale). On becoming big (#stage2) or giant (#stage3), a growth spurt (grow/spurt)
execute if score @s daisukes.plant_s >= #max_size daisukes.plant run return 0
scoreboard players add @s daisukes.plant_s 1
# Height of the head at the new size (a creeper is 1.7 blocks tall), plus a bit: s * 1.7 + 0.1, in hundredths
scoreboard players operation #h daisukes.plant = @s daisukes.plant_s
scoreboard players operation #h daisukes.plant *= #17 daisukes.plant
scoreboard players operation #h daisukes.plant /= #10 daisukes.plant
scoreboard players add #h daisukes.plant 10
execute store result storage daisukes:power_plants arg.h double 0.01 run scoreboard players get #h daisukes.plant
execute store result storage daisukes:power_plants arg.s double 0.01 run scoreboard players get @s daisukes.plant_s
scoreboard players set #ok daisukes.plant 0
execute store result score #ok daisukes.plant run function daisukes:modifiers/power_plants/grow/scale with storage daisukes:power_plants arg
execute if score #ok daisukes.plant matches 0 run return run scoreboard players remove @s daisukes.plant_s 1
execute if score @s daisukes.plant_g matches 1 if score @s daisukes.plant_s >= #stage2 daisukes.plant run function daisukes:modifiers/power_plants/grow/spurt
execute if score @s daisukes.plant_g matches 2 if score @s daisukes.plant_s >= #stage3 daisukes.plant run function daisukes:modifiers/power_plants/grow/spurt
