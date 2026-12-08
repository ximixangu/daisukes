# As the jumping mob, at its feet: like an enderman, to a random spot between #near and #far blocks away (tp/search).
# #force 1 (player hit): no need to wait #cooldown since the last jump
scoreboard players operation #d daisukes.em = #now daisukes.em
scoreboard players operation #d daisukes.em -= @s daisukes.em_last
execute if score #force daisukes.em matches 0 if score #d daisukes.em < #cooldown daisukes.em run return fail
# If something rides it (a player on a horse, a spider's jockey...), it doesn't jump
execute if function daisukes:modifiers/ender_mobs/carrying run return fail

# Its target (the player it chases, for example): on arrival it faces them, and doesn't land so far it loses them
# (most mobs lose their target beyond 16 blocks; zombies beyond 35). If it was 10 blocks away, it lands within 10;
# if 16, within 16 (#guard 1 or 2, tp/fits)
scoreboard players set #guard daisukes.em 0
execute on target run tag @s add daisukes.em_tgt
execute if entity @e[tag=daisukes.em_tgt,distance=..16] run scoreboard players set #guard daisukes.em 2
execute if entity @e[tag=daisukes.em_tgt,distance=..10] run scoreboard players set #guard daisukes.em 1
function daisukes:modifiers/ender_mobs/tp/search
execute on target run tag @s remove daisukes.em_tgt
execute if score #done daisukes.em matches 1 run scoreboard players operation @s daisukes.em_last = #now daisukes.em
