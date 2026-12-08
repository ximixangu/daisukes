# As a living player, at their feet: are they touching a tail? (a segment that already hurts, anyone's, their own
# included). After a bite, #cooldown ticks without another. No damage in creative
execute if score @s daisukes.sn_cd matches 1.. run return run scoreboard players remove @s daisukes.sn_cd 1
execute if entity @s[gamemode=creative] run return 0
tag @s add daisukes.sn_me
# Candidates: segments with their center within 2.2 blocks of the player's center (here, corner relative to the feet +
# half a block). One is touched if the player's box (the real one, sneaking or swimming too) enters its square: dx=0
# from the corner is the whole block. Bites the nearest one only
execute positioned ~-0.5 ~0.4 ~-0.5 as @e[type=minecraft:block_display,tag=daisukes.sn_armed,scores={daisukes.sn_id=1..},distance=..2.2,sort=nearest] at @s if entity @a[tag=daisukes.sn_me,dx=0,dy=0,dz=0] run return run function daisukes:modifiers/snake/bite
tag @s remove daisukes.sn_me
