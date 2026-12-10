# An ambush: two pillagers with crossbows a few blocks behind them (where there's room; if not, right on them)
execute rotated ~ 0 positioned ^2 ^ ^-5 run function daisukes:modifiers/trivia/punish/pillager_one
execute rotated ~ 0 positioned ^-2 ^ ^-5 run function daisukes:modifiers/trivia/punish/pillager_one
playsound minecraft:entity.pillager.celebrate hostile @a ~ ~ ~ 1 1
