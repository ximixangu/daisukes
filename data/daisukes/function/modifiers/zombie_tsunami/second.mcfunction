# Every second (tick). Whoever isn't a zombie anymore leaves the horde: a cured zombie villager (now a villager) or
# a rider that wasn't a zombie. New zombies have #grace seconds to find you on their own. After that, horde members
# that aren't chasing anyone are told where the nearest player is (horde/hunt). Those that converted (a zombie that
# drowns, for example) have no grace anymore: them too
scoreboard players set #t daisukes.zt 0
tag @e[tag=daisukes.zt,type=!#minecraft:zombies] remove daisukes.zt
execute as @e[tag=daisukes.zt] unless entity @s[scores={daisukes.zt_g=1..}] at @s run function daisukes:modifiers/zombie_tsunami/horde/hunt
scoreboard players remove @e[tag=daisukes.zt,scores={daisukes.zt_g=1..}] daisukes.zt_g 1

# Mounts left without their horde rider: free (they can be tamed, as always)
execute as @e[tag=daisukes.zt_mount] unless function daisukes:modifiers/zombie_tsunami/crest/has_rider run function daisukes:modifiers/zombie_tsunami/crest/free
