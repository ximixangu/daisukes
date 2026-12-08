# As a player. On the ground the count goes back to 0. In the air (jumping, falling, swimming, riding...) it adds a tick
# and after 1.5 s in a row (over 30 ticks), blindness; it lasts 2 s more once back on the ground
execute if predicate daisukes:on_ground run return run scoreboard players set @s daisukes.vertigo 0
scoreboard players add @s daisukes.vertigo 1
execute if score @s daisukes.vertigo matches 31.. run effect give @s minecraft:blindness 2 0 true
