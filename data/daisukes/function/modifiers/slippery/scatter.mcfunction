# As a player who just took damage, at their feet: 5 to 10 random full slots (or all, if fewer) fly out as on death.
# Inventory, hotbar and offhand (Slot -106) can be picked; worn armor can't
data modify storage daisukes:slippery inv set from entity @s Inventory
execute if items entity @s weapon.offhand * run data modify storage daisukes:slippery inv append value {Slot: -106b}
execute store result score #k daisukes.slippery run random value 5..10
function daisukes:modifiers/slippery/scatter/pick
data remove storage daisukes:slippery inv
