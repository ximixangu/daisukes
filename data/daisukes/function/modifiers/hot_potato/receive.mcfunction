# As the new holder: #full time (activate). A player can pass it; a mob explodes when time's up
tag @s remove daisukes.hot_potato_next
tag @s add daisukes.hot_potato_holder
scoreboard players operation #time daisukes.hot_potato = #full daisukes.hot_potato
scoreboard players set #held daisukes.hot_potato 0
bossbar set daisukes:hot_potato players @s[type=player]

playsound minecraft:entity.item.pickup master @a ~ ~ ~ 1 1.4
playsound minecraft:block.note_block.chime master @a ~ ~ ~ 0.8 1.2
