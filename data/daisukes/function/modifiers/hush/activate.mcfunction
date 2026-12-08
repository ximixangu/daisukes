# Noise: globals and each player's ring. Quiet: how much you move during the silence
scoreboard objectives add daisukes.hush dummy
scoreboard objectives add daisukes.hush_still dummy
scoreboard objectives add daisukes.hush_walk minecraft.custom:minecraft.walk_one_cm
scoreboard objectives add daisukes.hush_sprint minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add daisukes.hush_jump minecraft.custom:minecraft.jump
scoreboard objectives add daisukes.hush_hit minecraft.custom:minecraft.damage_dealt
scoreboard players set #2 daisukes.hush 2
scoreboard players set #10 daisukes.hush 10
scoreboard players set #500 daisukes.hush 500
scoreboard players set #1000 daisukes.hush 1000

# The bar is 500 noise per current player (with 2, 1000): it fills equally fast with more or fewer people
execute store result score #max daisukes.hush if entity @a[gamemode=!spectator]
execute if score #max daisukes.hush matches ..0 run scoreboard players set #max daisukes.hush 1
scoreboard players operation #max daisukes.hush *= #500 daisukes.hush

# Phase 0 listening, 1 warning, 2 silence. #deaf: ticks when the bar doesn't rise
scoreboard players set #phase daisukes.hush 0
scoreboard players set #noise daisukes.hush 0
scoreboard players set #deaf daisukes.hush 100

bossbar add daisukes:hush {text: "The Deep is listening", color: "#3FE0D0"}
execute store result bossbar daisukes:hush max run scoreboard players get #max daisukes.hush
bossbar set daisukes:hush style notched_10
bossbar set daisukes:hush color green
bossbar set daisukes:hush players @a

effect give @a minecraft:darkness 3 0 true
execute as @a at @s run playsound minecraft:entity.warden.listening master @s ~ ~ ~ 1 0.8
