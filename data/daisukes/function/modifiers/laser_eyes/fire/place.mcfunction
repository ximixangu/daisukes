# At the center of the block where the fire goes (#heat back to 0: if they keep looking, it tries again). If it already
# burns, nothing. Never inside the shooter or what they ride. If there can't be fire there (water, snow, lava...) or it
# can't stay (no ground below and nothing flammable beside), only smoke. Inside an obsidian frame it opens the portal,
# like a flint and steel
scoreboard players set #heat daisukes.le 0
execute if block ~ ~ ~ #minecraft:fire run return 0
execute align xyz if entity @e[tag=daisukes.le_me,dx=0,dy=0,dz=0] run return 0
execute unless block ~ ~ ~ #daisukes:laser_eyes/kindling run return run function daisukes:modifiers/laser_eyes/fire/fizzle
setblock ~ ~ ~ minecraft:fire
execute unless block ~ ~ ~ #minecraft:fire unless block ~ ~ ~ minecraft:nether_portal run return run function daisukes:modifiers/laser_eyes/fire/fizzle
playsound minecraft:item.firecharge.use master @a ~ ~ ~ 0.7 1.3
particle minecraft:flame ~ ~ ~ 0.3 0.3 0.3 0.02 10 force
particle minecraft:lava ~ ~ ~ 0.2 0.1 0.2 0 2 force
