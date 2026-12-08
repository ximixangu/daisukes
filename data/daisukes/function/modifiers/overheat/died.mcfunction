# As a player who died (maybe still on the death screen): starts cold again.
# The bar hides and comes back on respawn
scoreboard players reset @s daisukes.heat_d
scoreboard players set @s daisukes.heat 0
scoreboard players set @s daisukes.heat_b 0
scoreboard players set @s daisukes.heat_w 0
execute if score @s daisukes.heat_id matches 1.. run function daisukes:modifiers/overheat/hide
