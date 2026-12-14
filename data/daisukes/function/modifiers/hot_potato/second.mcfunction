# Every second (and every half second in the last 3): tick-tock, bar number and color
scoreboard players operation #sec daisukes.hot_potato = #time daisukes.hot_potato
scoreboard players add #sec daisukes.hot_potato 19
scoreboard players operation #sec daisukes.hot_potato /= #20 daisukes.hot_potato
bossbar set daisukes:hot_potato name ["", {text: "Hot Potato ", color: "gold"}, {score: {name: "#sec", objective: "daisukes.hot_potato"}, color: "white", bold: true}]
execute at @e[type=item_display,tag=daisukes.hot_potato] run playsound minecraft:block.note_block.hat master @a ~ ~ ~ 0.8 1.6

# Yellow, orange (5 s) and red (3 s, with the TNT fuse sound)
execute if score #time daisukes.hot_potato matches 101.. run data merge entity @e[type=item_display,tag=daisukes.hot_potato,limit=1] {glow_color_override: 16766282}
execute if score #time daisukes.hot_potato matches 61..100 run data merge entity @e[type=item_display,tag=daisukes.hot_potato,limit=1] {glow_color_override: 16747546}
execute if score #time daisukes.hot_potato matches ..60 run data merge entity @e[type=item_display,tag=daisukes.hot_potato,limit=1] {glow_color_override: 16722714}
execute if score #time daisukes.hot_potato matches 61.. run bossbar set daisukes:hot_potato color yellow
execute if score #time daisukes.hot_potato matches ..60 run bossbar set daisukes:hot_potato color red
execute if score #time daisukes.hot_potato matches 60 at @e[type=item_display,tag=daisukes.hot_potato] run playsound minecraft:entity.tnt.primed master @a ~ ~ ~ 1 1
