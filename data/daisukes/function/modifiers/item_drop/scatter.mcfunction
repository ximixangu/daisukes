# Com a jugador que acaba de rebre mal, als seus peus: entre 5 i 10 ranures plenes a l'atzar (o totes, si en te menys)
# surten disparades com quan mors. Entren a la tria l'inventari, la barra i la segona ma (Slot -106); l'armadura posada no
data modify storage daisukes:item_drop inv set from entity @s Inventory
execute if items entity @s weapon.offhand * run data modify storage daisukes:item_drop inv append value {Slot: -106b}
execute store result score #k daisukes.item_drop run random value 5..10
function daisukes:modifiers/item_drop/scatter/pick
data remove storage daisukes:item_drop inv
