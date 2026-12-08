# As each player who can mine. First time, a number
execute unless score @s daisukes.earth matches 1.. run function daisukes:modifiers/living_earth/join
scoreboard players operation #me daisukes.earth = @s daisukes.earth

# A black block within reach that's gone: they just broke it (drops nothing and becomes a hole again)
execute as @e[type=minecraft:block_display,tag=daisukes.earth_black,tag=daisukes.earth_set,tag=!daisukes.earth_ghost,distance=..7] at @s if block ~ ~ ~ #daisukes:living_earth/clear run function daisukes:modifiers/living_earth/scar_mined

# The block they looked at the previous tick: if it's gone, they just broke it
scoreboard players set #has daisukes.earth 0
execute as @e[type=minecraft:marker,tag=daisukes.earth_cursor] if score @s daisukes.earth = #me daisukes.earth at @s run function daisukes:modifiers/living_earth/check
execute if score #has daisukes.earth matches 0 run function daisukes:modifiers/living_earth/new_cursor

# What they look at now (up to 5 blocks): the cursor goes there and the block is saved. If black, twice as hard to break
scoreboard players set #mode daisukes.earth 0
scoreboard players set #tough daisukes.earth 0
scoreboard players set #step daisukes.earth 0
execute anchored eyes positioned ^ ^ ^ run function daisukes:modifiers/living_earth/ray
execute if score #tough daisukes.earth matches 1 unless entity @s[tag=daisukes.earth_tough] run function daisukes:modifiers/living_earth/tough_on
execute if score #tough daisukes.earth matches 0 if entity @s[tag=daisukes.earth_tough] run function daisukes:modifiers/living_earth/tough_off
