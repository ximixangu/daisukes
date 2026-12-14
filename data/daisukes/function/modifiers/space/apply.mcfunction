# As the entity. Gravity x1/8; and since a fall from the same height is much softer, safe fall distance x8 and fall
# damage x1/8 (without that, every normal jump took half a heart on landing).
# If they already have them, "modifier add" fails and nothing happens
tag @s add daisukes.space
attribute @s minecraft:gravity modifier add daisukes:space -0.875 add_multiplied_total
attribute @s minecraft:safe_fall_distance modifier add daisukes:space 7 add_multiplied_total
attribute @s minecraft:fall_damage_multiplier modifier add daisukes:space -0.875 add_multiplied_total
