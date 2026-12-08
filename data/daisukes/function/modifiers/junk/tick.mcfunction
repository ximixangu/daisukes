# Each player builds up junk for the inventory and for the ground (in front of them when walking, or around)
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/junk/player

# Every 5 ticks: junk thrown by players (or dropped on death) disappears shortly.
# Otherwise they'd pick it up again walking over it and could never get rid of it
scoreboard players add #mark daisukes.junk 1
execute if score #mark daisukes.junk matches 5.. as @e[type=minecraft:item,tag=!daisukes.junk] if items entity @s contents *[minecraft:custom_data~{junk: 1b}] run function daisukes:modifiers/junk/mark
execute if score #mark daisukes.junk matches 5.. run scoreboard players set #mark daisukes.junk 0
