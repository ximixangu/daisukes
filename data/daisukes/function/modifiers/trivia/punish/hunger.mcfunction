# Their stomach empties: saturation and then food drain fast, 1 point a second (Hunger XL, one second at a time:
# hunger_tick), until they're down to 6 hunger points, where they can't sprint or heal on their own anymore. It stops
# there whatever else they do (healing burns food too): no starving. Already there: slowness instead
function daisukes:modifiers/trivia/punish/hunger_left
execute if score #n daisukes.trivia matches ..6 run return run function daisukes:modifiers/trivia/punish/slowness
effect give @s minecraft:hunger 1 39
scoreboard players set @s daisukes.trivia_hunger 1200
tag @s add daisukes.trivia_linger
playsound minecraft:entity.player.burp player @a ~ ~ ~ 1 0.7
