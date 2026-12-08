# Macro {x, y, z}. As the soul: moves its center (0.35 above the position) in local coordinates, looking at the
# player's eyes (soul_me): x sideways, y up and z toward them (negative, away)
$execute at @s positioned ~ ~0.35 ~ facing entity @a[tag=daisukes.soul_me,limit=1] eyes positioned ^$(x) ^$(y) ^$(z) positioned ~ ~-0.35 ~ run tp @s ~ ~ ~
