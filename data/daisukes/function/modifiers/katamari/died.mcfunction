# As a player who died since last time (already respawned): the katamari falls apart and starts over. With #keep 1 the
# size stays (and the attributes are applied again, in case they were lost on respawn)
scoreboard players reset @s daisukes.km_dead
execute if score #keep daisukes.km matches 1 run return run function daisukes:modifiers/katamari/size
scoreboard players set @s daisukes.km_mass 0
scoreboard players set @s daisukes.km_s 100
function daisukes:modifiers/katamari/size
