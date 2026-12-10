# Macro {yaw, top}: as the player, 150 blocks away towards yaw, somewhere within 16 blocks, no higher than top. It
# fails if there's nowhere safe
$execute rotated $(yaw) 0 positioned ^ ^ ^150 run return run spreadplayers ~ ~ 1 16 under $(top) false @s
