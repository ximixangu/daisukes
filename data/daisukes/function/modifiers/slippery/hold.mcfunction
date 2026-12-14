# Macro {u}, the player's UUID[0]. If the hand (now) differs from the previous tick (another slot or item), the count
# goes back to zero. After #hold ticks in a row with the same one, it slips
$execute store success score #new daisukes.slippery run data modify storage daisukes:slippery p."$(u)" set from storage daisukes:slippery now
execute if score #new daisukes.slippery matches 1 run scoreboard players set @s daisukes.slippery 0
scoreboard players add @s daisukes.slippery 1
execute unless score @s daisukes.slippery >= #hold daisukes.slippery run return 0

scoreboard players set @s daisukes.slippery 0
function daisukes:modifiers/slippery/drop
playsound minecraft:block.sniffer_egg.plop player @a ~ ~ ~ 0.2 1.2
