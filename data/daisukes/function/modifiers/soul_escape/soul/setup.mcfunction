# A soul just created, at the mob's body: 0.7-block hitbox (it can be hit), whom it chases and where it goes out
tag @s add daisukes.soul
tag @s add daisukes.soul_launch
data merge entity @s {width: 0.7f, height: 0.7f, response: true}
scoreboard players operation @s daisukes.soul_id = #prey daisukes.soul
# With more than one, each waits 4 more ticks inside the body (soul/launch counts from here)
scoreboard players operation @s daisukes.soul = #delay daisukes.soul
scoreboard players remove #delay daisukes.soul 4
# Shot up, tilted between 30 and 80 degrees; the next one, 120 degrees further around
execute store result entity @s Rotation[0] float 1 run scoreboard players get #yaw daisukes.soul
scoreboard players add #yaw daisukes.soul 120
execute store result entity @s Rotation[1] float 1 run random value -80..-30
# If the allowed number (#cap) already chases them, this one flies off to the sky doing nothing
execute if score #n daisukes.soul >= #cap daisukes.soul run tag @s add daisukes.soul_free
scoreboard players add #n daisukes.soul 1
