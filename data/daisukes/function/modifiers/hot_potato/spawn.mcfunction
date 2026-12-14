# No living player: try again in 1 s
execute unless entity @e[type=player,gamemode=!spectator] run return run scoreboard players set #time daisukes.hot_potato 20

kill @e[type=item_display,tag=daisukes.hot_potato]
tag @a remove daisukes.hot_potato_holder
tag @e[tag=daisukes.hot_potato_holder] remove daisukes.hot_potato_holder
tag @e[type=player,gamemode=!spectator,sort=random,limit=1] add daisukes.hot_potato_holder

# Falls from the sky onto the head: a spinning potato with a glowing outline (visible at night and through walls)
execute at @e[tag=daisukes.hot_potato_holder] run summon minecraft:item_display ~ ~4 ~ {Tags: ["daisukes.hot_potato"], item: {id: "minecraft:baked_potato"}, item_display: "ground", teleport_duration: 3, brightness: {sky: 15, block: 15}, Glowing: true, glow_color_override: 16766282, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], translation: [0f, 0f, 0f], scale: [1.5f, 1.5f, 1.5f]}}
execute at @e[tag=daisukes.hot_potato_holder] run playsound minecraft:block.note_block.bell master @a ~ ~ ~ 1 1.2

scoreboard players set #phase daisukes.hot_potato 1
execute as @e[tag=daisukes.hot_potato_holder] at @s run function daisukes:modifiers/hot_potato/receive
