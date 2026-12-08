# Mines (without exploding), the turning brake and tags go. What isn't loaded (a mine in a far chunk, an offline
# player) is removed by leftovers when it loads again
kill @e[type=minecraft:block_display,tag=daisukes.tk_mine]
execute as @a[tag=daisukes.tk_turn] run attribute @s minecraft:movement_speed modifier remove daisukes:tank_turn
tag @a remove daisukes.tk_turn
tag @a remove daisukes.tk_sneak
tag @a remove daisukes.tk_hop
tag @a remove daisukes.tk_ground
