# As a mob that just died, at its feet. Its marker goes; the pulse starts at half height (the dying body already has a
# dead mob's size, so it can't be used to find the center)
execute on passengers if entity @s[tag=daisukes.oc_rider] run kill @s
execute positioned ~ ~0.9 ~ run function daisukes:modifiers/overcharge/pulse/start
