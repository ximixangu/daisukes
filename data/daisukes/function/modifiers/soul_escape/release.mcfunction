# As the marker of a dying mob (health 0). If a player killed it, the souls will chase them
execute on vehicle on attacker if entity @s[type=minecraft:player] run tag @s add daisukes.soul_prey
execute if entity @a[tag=daisukes.soul_prey] on vehicle at @s run function daisukes:modifiers/soul_escape/soul/birth
tag @a remove daisukes.soul_prey
kill @s
