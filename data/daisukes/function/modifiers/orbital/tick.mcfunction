scoreboard players add #time daisukes.orb 1
# Every 25 s a kind is added: slime, ender and copper
execute if score #time daisukes.orb matches ..40 run function daisukes:modifiers/orbital/intro_tick

# Shards of broken orbs. They run before the players so new ones animate next tick
execute as @e[type=minecraft:item_display,tag=daisukes.orb_shard_new] run data merge entity @s {start_interpolation: 0, interpolation_duration: 9, transformation: {translation: [0f, -0.35f, 1.1f], left_rotation: {angle: 3.1f, axis: [1f, 0f, 0f]}, scale: [0f, 0f, 0f]}}
tag @e[type=minecraft:item_display,tag=daisukes.orb_shard_new] remove daisukes.orb_shard_new
scoreboard players add @e[type=minecraft:item_display,tag=daisukes.orb_shard] daisukes.orb_age 1
kill @e[type=minecraft:item_display,tag=daisukes.orb_shard,scores={daisukes.orb_age=10..}]

execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/orbital/player

# Orbs without owner (dead, spectator, disconnected) or left from before: they fade
execute as @e[tag=daisukes.orb_body,tag=!daisukes.orb_seen] at @s run function daisukes:modifiers/orbital/fizzle
tag @e[tag=daisukes.orb_seen] remove daisukes.orb_seen
