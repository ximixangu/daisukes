# Macro {u}, the player's UUID[0]. If the hand (now) differs from the previous tick (another slot or item), the count
# goes back to zero. After #hold ticks in a row with the same one, it slips
$execute store success score #new daisukes.item_drop run data modify storage daisukes:item_drop p."$(u)" set from storage daisukes:item_drop now
execute if score #new daisukes.item_drop matches 1 run scoreboard players set @s daisukes.item_drop 0
scoreboard players add @s daisukes.item_drop 1
execute unless score @s daisukes.item_drop >= #hold daisukes.item_drop run return 0

scoreboard players set @s daisukes.item_drop 0
function daisukes:modifiers/item_drop/drop
playsound minecraft:block.sniffer_egg.plop player @a ~ ~ ~ 0.2 1.2
