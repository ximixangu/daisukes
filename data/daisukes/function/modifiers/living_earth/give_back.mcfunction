# The block pops out (as if mined with silk touch) and goes to its owner's feet, who picks it up right away.
# With a full inventory it stays on the ground (as if thrown)
scoreboard players operation #f daisukes.earth = @s daisukes.earth
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] if score @s daisukes.earth = #f daisukes.earth run tag @s add daisukes.earth_owner
loot spawn ~ ~ ~ mine ~ ~ ~ minecraft:netherite_pickaxe[enchantments={"minecraft:silk_touch":1}]
setblock ~ ~ ~ minecraft:air
# (nobody broke it: no cursor should take it for a broken block)
execute as @e[type=minecraft:marker,tag=daisukes.earth_cursor,distance=..0.01] run scoreboard players set @s daisukes.earth_k 0
particle minecraft:poof ~ ~ ~ 0.25 0.25 0.25 0 6 normal @a[distance=..32]
execute as @e[type=minecraft:item,distance=..1,nbt={Age: 0s}] run function daisukes:modifiers/living_earth/hand_over
execute as @a[tag=daisukes.earth_owner] at @s run playsound minecraft:entity.item.pickup player @a ~ ~ ~ 0.5 1.2
tag @a remove daisukes.earth_owner
function daisukes:modifiers/living_earth/unplace
