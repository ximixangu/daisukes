# Trapped: cobwebs all around them for 15 s, at their feet and head (only where there's air; web_on, web_tick), and
# mining fatigue so they can't cut their way out. Nowhere to put one: slowness instead
execute align xyz positioned ~0.5 ~0.5 ~0.5 run function daisukes:modifiers/trivia/punish/web_ring
execute unless entity @e[type=minecraft:marker,tag=daisukes.trivia_new] run return run function daisukes:modifiers/trivia/punish/slowness
execute as @e[type=minecraft:marker,tag=daisukes.trivia_new] at @s run function daisukes:modifiers/trivia/punish/web_on
effect give @s minecraft:mining_fatigue 15 2
playsound minecraft:block.cobweb.place block @a ~ ~ ~ 1 1
