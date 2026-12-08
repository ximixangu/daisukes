# As a player who just took damage, at their feet: 5 to 10 random full slots (or all, if fewer) fly out as on death.
# Inventory, hotbar and offhand (Slot -106) can be picked; worn armor can't
data modify storage daisukes:item_drop inv set from entity @s Inventory
execute if items entity @s weapon.offhand * run data modify storage daisukes:item_drop inv append value {Slot: -106b}
execute store result score #k daisukes.item_drop run random value 5..10
function daisukes:modifiers/item_drop/scatter/pick
data remove storage daisukes:item_drop inv
