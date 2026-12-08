scoreboard players set #sec daisukes.cw 0
# Keys and clocks of someone who's gone (dead, disconnected, in creative...) or from before: removed
execute as @e[type=minecraft:item_display,tag=daisukes.cw] run function daisukes:modifiers/clockwork/owner
# Whoever isn't playing now (creative, spectator): no attributes, no glowing and no bar
execute as @a[tag=daisukes.cw_has] unless entity @s[gamemode=!creative,gamemode=!spectator] run function daisukes:modifiers/clockwork/clear
execute as @a[tag=daisukes.cw_frozen] unless entity @s[gamemode=!creative,gamemode=!spectator] run function daisukes:modifiers/clockwork/unfreeze
execute as @a[gamemode=creative] if score @s daisukes.cw matches 1.. run function daisukes:modifiers/clockwork/hide_bar
execute as @a[gamemode=spectator] if score @s daisukes.cw matches 1.. run function daisukes:modifiers/clockwork/hide_bar
