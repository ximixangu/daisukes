# Macro {keep}. Every 2 s: mobs with no player within keep blocks (the radius + 16) stop being watched
$execute as @e[tag=daisukes.em_mob] at @s unless entity @a[distance=..$(keep)] run function daisukes:modifiers/ender_mobs/untrack
