# Pack updated mid-game with the modifier already active (for example, from the old version): activate never ran and
# the scoreboards are missing
execute unless data storage daisukes:soul {ready: true} run function daisukes:modifiers/soul_escape/activate

# Every new mob near a player carries a marker on top. Mobs only: no items, arrows, vehicles, other modifiers'
# displays... (#daisukes:non_mob), nor horses, pigs, camels... (#daisukes:rideable), which couldn't be ridden with the
# marker on top
execute at @e[type=minecraft:player,gamemode=!spectator] as @e[distance=..96,type=!minecraft:player,type=!#daisukes:non_mob,type=!#daisukes:rideable,tag=!daisukes.soul_host] run function daisukes:modifiers/soul_escape/mark

# A player just killed a tagged mob (advancement soul_escape/kill): the souls come out of the body, still dying
# (health 0, 1 s)
execute as @a[tag=daisukes.soul_killer] at @s as @e[type=minecraft:marker,tag=daisukes.soul_marker,distance=..96] if predicate daisukes:soul_escape/dying run function daisukes:modifiers/soul_escape/release
tag @a remove daisukes.soul_killer

# Hit souls (left or right click, by any player): set free without doing damage
execute as @e[type=minecraft:interaction,tag=daisukes.soul] if data entity @s attack at @s run function daisukes:modifiers/soul_escape/soul/pop
execute as @e[type=minecraft:interaction,tag=daisukes.soul] if data entity @s interaction at @s run function daisukes:modifiers/soul_escape/soul/pop

# Those leaving the body, and those already chasing their player. The ones that didn't find them (dead, spectator,
# disconnected, in another dimension or beyond 96 blocks) fade
execute as @e[type=minecraft:interaction,tag=daisukes.soul_launch] at @s run function daisukes:modifiers/soul_escape/soul/launch
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/soul_escape/soul/player
execute as @e[type=minecraft:interaction,tag=daisukes.soul,tag=!daisukes.soul_launch,tag=!daisukes.soul_seen] at @s run function daisukes:modifiers/soul_escape/soul/fizzle
tag @e[type=minecraft:interaction,tag=daisukes.soul_seen] remove daisukes.soul_seen

# Blue flame on all of them (leaves a trail) and, every 4 ticks, a soul face
execute at @e[type=minecraft:interaction,tag=daisukes.soul] run particle minecraft:soul_fire_flame ~ ~0.35 ~ 0.05 0.05 0.05 0.005 2 force
scoreboard players add #clock daisukes.soul 1
scoreboard players operation #c daisukes.soul = #clock daisukes.soul
scoreboard players operation #c daisukes.soul %= #4 daisukes.soul
execute if score #c daisukes.soul matches 0 at @e[type=minecraft:interaction,tag=daisukes.soul] run particle minecraft:soul ~ ~0.35 ~ 0.08 0.08 0.08 0.02 1 force

# Every second: markers left without a mob (it disappeared, converted, something else killed it...) are removed
execute if score #clock daisukes.soul matches 20.. run function daisukes:modifiers/soul_escape/tidy
