# Com a cada jugador, als seus peus. Amb alguna cosa a la ma, compta quanta estona fa que hi te el mateix (hold); amb la
# ma buida, a zero. now: la ranura triada i l'objecte (sense quantitat ni components: gastar-ne o fer-lo servir no compta)
execute unless items entity @s weapon.mainhand * run return run scoreboard players set @s daisukes.item_drop 0
execute unless score @s daisukes.item_drop_u = @s daisukes.item_drop_u store result score @s daisukes.item_drop_u run data get entity @s UUID[0]
execute store result storage daisukes:item_drop m.u int 1 run scoreboard players get @s daisukes.item_drop_u
execute store result storage daisukes:item_drop now.slot int 1 run data get entity @s SelectedItemSlot
data modify storage daisukes:item_drop now.id set from entity @s SelectedItem.id
function daisukes:modifiers/item_drop/hold with storage daisukes:item_drop m
