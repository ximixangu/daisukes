# As a watched mob due for a random jump. These don't jump: non-hostile ones (with #random_all 0), riders (a villager
# in a minecart...), mobs on a lead, pets, and villagers and traders with a player within 5 blocks (maybe trading) or
# asleep. Mobs carrying someone don't either (blink)
execute if score #random_all daisukes.em matches 0 unless entity @s[type=#daisukes:ender_mobs/hostile] run return fail
execute if predicate daisukes:ender_mobs/riding run return fail
execute if function daisukes:modifiers/ender_mobs/held run return fail
execute if entity @s[type=#daisukes:ender_mobs/merchants] if entity @a[distance=..5] run return fail
execute if entity @s[type=minecraft:villager] if data entity @s sleeping_pos run return fail
scoreboard players set #force daisukes.em 0
function daisukes:modifiers/ender_mobs/blink
