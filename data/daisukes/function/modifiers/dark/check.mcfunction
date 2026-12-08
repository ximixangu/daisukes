# As a player, at their feet. With light (above 1): the counter goes back to 0
execute unless predicate daisukes:dark/location_check run return run scoreboard players set @s daisukes.dark 0

# In the dark. On entering it, a Warden warning (only they hear it)
execute unless score @s daisukes.dark matches 1.. run playsound minecraft:entity.warden.nearby_close player @s ~ ~ ~ 0.8 0.7
scoreboard players add @s daisukes.dark 1

effect give @s minecraft:darkness 3 0 true
effect give @s minecraft:weakness 1 0 true
effect give @s minecraft:mining_fatigue 1 0 true
effect give @s minecraft:hunger 1 0 true

# More than 8 s in a row in the dark: wither
execute if score @s daisukes.dark matches 160.. run effect give @s minecraft:wither 2 0 true
