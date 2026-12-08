scoreboard players add #time daisukes.le 1
scoreboard players operation #odd daisukes.le = #time daisukes.le
scoreboard players operation #odd daisukes.le %= #2 daisukes.le

# Intro: 1.5 s charging (no lasers), then they light up
execute if score #time daisukes.le matches ..30 run return 0
execute if score #time daisukes.le matches 31 as @e[type=minecraft:player,gamemode=!spectator] at @s run playsound minecraft:block.beacon.activate master @a ~ ~ ~ 1 1.6

# Spectators stop no laser
tag @a[gamemode=spectator] add daisukes.le_ghost
tag @a[gamemode=!spectator] remove daisukes.le_ghost

# Each living player: where their beam hits, what it heats and their lasers
execute as @e[type=minecraft:player,gamemode=!spectator] at @s run function daisukes:modifiers/laser_eyes/player

# Lasers their owner didn't move this tick (died, asleep, disconnected or turned spectator): removed
kill @e[type=minecraft:block_display,tag=daisukes.le_beam,tag=!daisukes.le_seen]
tag @e[type=minecraft:block_display,tag=daisukes.le_seen] remove daisukes.le_seen
