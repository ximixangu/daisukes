# As a player, at their feet. On the ground they can fly again
execute if predicate daisukes:on_ground run tag @s remove daisukes.icarus_stop
execute if predicate daisukes:on_ground run tag @s remove daisukes.icarus_airborne

# Flying and looking straight or down: the flight is cut and they can't rise again until they touch the ground
execute if entity @s[x_rotation=-9..90,tag=daisukes.icarus_airborne,tag=!daisukes.icarus_stop] run function daisukes:modifiers/icarus/cancel_flight

# Looking up: levitation, stronger the higher they look
execute if entity @s[x_rotation=-29..-10,tag=!daisukes.icarus_stop] run effect give @s minecraft:levitation 1 10 true
execute if entity @s[x_rotation=-79..-30,tag=!daisukes.icarus_stop] run effect give @s minecraft:levitation 1 20 true
execute if entity @s[x_rotation=-90..-80,tag=!daisukes.icarus_stop] run effect give @s minecraft:levitation 1 30 true

# Takeoff
execute if entity @s[x_rotation=-90..-10,tag=!daisukes.icarus_airborne] run playsound minecraft:entity.breeze.charge player @a ~ ~ ~
execute if entity @s[x_rotation=-90..-10,tag=!daisukes.icarus_airborne,tag=!daisukes.icarus_stop] run function daisukes:modifiers/icarus/fx_takeoff
execute if entity @s[x_rotation=-90..-10,tag=!daisukes.icarus_stop] run tag @s add daisukes.icarus_airborne

# Visual effects while flying
execute if entity @s[tag=daisukes.icarus_airborne] run function daisukes:modifiers/icarus/fx_flight
