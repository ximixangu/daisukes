# Frail: 4 hearts less of max health for 60 s (frail_off); health above that is lost. Again while it lasts: 60 s more
attribute @s minecraft:max_health modifier remove daisukes:trivia_frail
attribute @s minecraft:max_health modifier add daisukes:trivia_frail -8 add_value
scoreboard players set @s daisukes.trivia_frail 1200
tag @s add daisukes.trivia_linger
playsound minecraft:entity.player.hurt player @a ~ ~ ~ 1 0.6
