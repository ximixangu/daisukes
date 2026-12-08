# At the orb's center: the hitbox (0.8 tall) stays centered and the skins follow it
tp @s ~ ~-0.4 ~
tag @s add daisukes.orb_seen
scoreboard players operation #id daisukes.orb = @s daisukes.orb_id
execute as @e[type=minecraft:item_display,tag=daisukes.orb_skin] if score @s daisukes.orb_id = #id daisukes.orb run function daisukes:modifiers/orbital/skin
