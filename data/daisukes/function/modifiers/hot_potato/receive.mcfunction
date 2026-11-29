# Com a nou portador: el temps de #full (activate). Un jugador la pot passar; un mob explota quan s'acaba el temps.
tag @s remove daisukes.potato2_next
tag @s add daisukes.potato2_holder
# Si s'ha actualitzat el datapack amb el modificador actiu, activate no l'ha calculat: 12 s, com abans
execute unless score #full daisukes.potato2 matches 1.. run scoreboard players set #full daisukes.potato2 240
scoreboard players operation #time daisukes.potato2 = #full daisukes.potato2
scoreboard players set #held daisukes.potato2 0
bossbar set daisukes:potato players @s[type=player]

playsound minecraft:entity.item.pickup master @a ~ ~ ~ 1 1.4
playsound minecraft:block.note_block.chime master @a ~ ~ ~ 0.8 1.2
