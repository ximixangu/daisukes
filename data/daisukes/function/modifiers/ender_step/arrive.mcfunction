# As a player, at the feet of where they'll stay. If it was only a check (they walk there anyway), fine
execute if score #probe daisukes.ender_step matches 1 run return run scoreboard players set #done daisukes.ender_step 1

# The head must fit
execute positioned ~ ~1 ~ unless predicate daisukes:ender_step/open run return 0

# They jump there (without turning their view)
scoreboard players set #done daisukes.ender_step 1
tp @s ~ ~ ~
