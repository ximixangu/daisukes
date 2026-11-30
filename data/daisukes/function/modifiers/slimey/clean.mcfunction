# Com al jugador: res de Slimey. El perdo de la caiguda, nomes si ja toca a terra (un rebot el pot haver deixat enlaire)
execute if items entity @s saddle *[minecraft:custom_data~{daisukes_slimey:{}}] run item replace entity @s saddle with minecraft:air
tag @s remove daisukes.slimey_glide
tag @s remove daisukes.slimey_up
tag @s remove daisukes.slimey_air
execute unless predicate {condition: "minecraft:entity_properties", entity: "this", predicate: {flags: {is_on_ground: true}}} unless entity @s[gamemode=spectator] run return 0
attribute @s minecraft:fall_damage_multiplier modifier remove daisukes:slimey
tag @s remove daisukes.slimey
