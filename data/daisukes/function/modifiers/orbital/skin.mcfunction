tag @s add daisukes.orb_seen
# Follows the orb spinning on itself (the volt's core, backwards)
execute if entity @s[tag=daisukes.orb_spin_back] rotated as @s run tp @s ~ ~ ~ ~-7 0
execute if entity @s[tag=!daisukes.orb_spin_back] rotated as @s run tp @s ~ ~ ~ ~11 0
execute store result entity @s glow_color_override int 1 run scoreboard players get #glow daisukes.orb
# When it blinks red, it shakes: it's about to explode
execute if score #flash daisukes.orb matches 1 run tp @s ~0.05 ~0.04 ~
# Size: appears from zero overshooting (pop!), settles, grows until the end and inflates right before exploding
execute if score #age daisukes.orb matches 1 run function daisukes:modifiers/orbital/size {k: 1300, d: 3}
execute if score #age daisukes.orb matches 4 run function daisukes:modifiers/orbital/size {k: 1000, d: 3}
execute if score #age daisukes.orb matches 8 run function daisukes:modifiers/orbital/grow
execute if score #left daisukes.orb matches 3 run function daisukes:modifiers/orbital/size {k: 2100, d: 3}
