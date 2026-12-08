# Macro {move}. While turning, speed is multiplied by 1 + move (-1: still, no sideways sliding). Set again every tick
# (if present, nothing happens): it's lost on death and this puts it back
$attribute @s minecraft:movement_speed modifier add daisukes:tank_turn $(move) add_multiplied_total
tag @s add daisukes.tk_turn
