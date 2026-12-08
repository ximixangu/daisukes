# As a mob: a new marker rides on top of it (if it can't ride, the marker stays alone and tidy removes it).
# With two players nearby it shows up twice in the same tick: only the first tags it. A mob that just converted
# (drowned, cured villager...) may already carry the previous one's marker: it doesn't need another
execute if entity @s[tag=daisukes.soul_host] run return 0
tag @s add daisukes.soul_host
execute on passengers if entity @s[tag=daisukes.soul_marker] run return 0
tag @s add daisukes.soul_host_now
execute at @s summon minecraft:marker run function daisukes:modifiers/soul_escape/attach
tag @s remove daisukes.soul_host_now
