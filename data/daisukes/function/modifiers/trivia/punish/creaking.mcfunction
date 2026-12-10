# Two creakings show up behind them (where there's room; if not, right on them): they only move while nobody looks at
# them. Unlike a creaking heart's, these can die: 20 health points each
execute rotated ~ 0 positioned ^1.5 ^ ^-3 run function daisukes:modifiers/trivia/punish/creaking_one
execute rotated ~ 0 positioned ^-1.5 ^ ^-3 run function daisukes:modifiers/trivia/punish/creaking_one
playsound minecraft:entity.creaking.spawn hostile @a ~ ~ ~ 1 1
