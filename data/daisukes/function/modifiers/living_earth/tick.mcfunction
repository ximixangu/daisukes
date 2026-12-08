# Placed blocks not searched yet (the used advancement didn't fire: lily pads...): now, before the cursor moves.
# Any marker left means the player is gone
execute as @a[tag=daisukes.earth_placing] run function daisukes:modifiers/living_earth/finish
kill @e[type=minecraft:marker,tag=daisukes.earth_pend]

# Each player who can mine: did they break the block they were looking at? And what do they look at now?
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] at @s run function daisukes:modifiers/living_earth/look

# Holes wait and come back black; placed blocks go back to their owner
execute as @e[type=minecraft:block_display,tag=daisukes.earth_black,tag=daisukes.earth_wait] at @s run function daisukes:modifiers/living_earth/hole
execute as @e[type=minecraft:marker,tag=daisukes.earth_placed] at @s run function daisukes:modifiers/living_earth/held

scoreboard players add #sec daisukes.earth 1
execute if score #sec daisukes.earth matches 10 as @e[type=minecraft:block_display,tag=daisukes.earth_black,tag=daisukes.earth_set,tag=!daisukes.earth_ghost] at @s if entity @a[distance=..16] run function daisukes:modifiers/living_earth/scar
execute if score #sec daisukes.earth matches 20.. run function daisukes:modifiers/living_earth/second
