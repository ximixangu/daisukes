# Puts x in the slot (without x, leaves it empty)
$execute unless data storage daisukes:shift x run return run item replace entity @s $(slot) with air
data modify entity @e[type=item_display,tag=daisukes.shift_buf,limit=1] item set from storage daisukes:shift x
$item replace entity @s $(slot) from entity @e[type=item_display,tag=daisukes.shift_buf,limit=1] contents
