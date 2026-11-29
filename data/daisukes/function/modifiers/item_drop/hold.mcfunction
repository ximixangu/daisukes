# Macro: {u}, el UUID[0] del jugador. Si la ma (now) no es la del tick anterior (una altra ranura o un altre objecte), el
# compte torna a zero. Amb el mateix #hold ticks seguits, li rellisca
$execute store success score #new daisukes.item_drop run data modify storage daisukes:item_drop p."$(u)" set from storage daisukes:item_drop now
execute if score #new daisukes.item_drop matches 1 run scoreboard players set @s daisukes.item_drop 0
scoreboard players add @s daisukes.item_drop 1
execute unless score @s daisukes.item_drop >= #hold daisukes.item_drop run return 0

scoreboard players set @s daisukes.item_drop 0
function daisukes:modifiers/item_drop/drop
playsound minecraft:block.sniffer_egg.plop player @a ~ ~ ~ 0.2 1.2
