# As the segment touching player sn_me, at its corner: a bite from the segment's center, and the segment flashes red for
# a moment. One bite per tick: if another segment already bit them (sn_me is gone), nothing
execute unless entity @a[tag=daisukes.sn_me] run return 0
execute positioned ~0.5 ~0.5 ~0.5 as @a[tag=daisukes.sn_me,limit=1] run function daisukes:modifiers/snake/hurt with storage daisukes:snake config
tag @a remove daisukes.sn_me
tag @s add daisukes.sn_flash
scoreboard players set @s daisukes.sn_t 6
data merge entity @s {block_state: {Name: "minecraft:red_concrete"}, glow_color_override: 16724787}
