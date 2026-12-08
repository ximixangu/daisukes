# As a network mob (the other end has the oc_b tag): the beam just activated. Electric click and, if either end is a
# creeper, it gets charged
playsound minecraft:block.copper_bulb.turn_on hostile @a ~ ~ ~ 0.6 1.4
execute if score #creepers daisukes.oc matches 1 if entity @s[type=minecraft:creeper] run function daisukes:modifiers/overcharge/creeper
execute if score #creepers daisukes.oc matches 1 as @e[type=minecraft:creeper,tag=daisukes.oc_b] at @s run function daisukes:modifiers/overcharge/creeper
