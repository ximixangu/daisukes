# Only mobs are contagious: not items, arrows, boats, minecarts, displays, other modifiers' markers...
# (#daisukes:non_mob). Backwards' own marker or riding a boat used to give wither
execute at @e[type=minecraft:player,gamemode=!spectator] as @e[type=!minecraft:player,type=!#daisukes:non_mob,distance=..10] run function daisukes:modifiers/contagion/infect

# Contagion builds over time (player). Whoever dies starts again from zero
scoreboard players set @a[scores={daisukes.contagion_d=1..}] daisukes.contagion 0
scoreboard players set @a[scores={daisukes.contagion_d=1..}] daisukes.contagion_d 0
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/contagion/player
