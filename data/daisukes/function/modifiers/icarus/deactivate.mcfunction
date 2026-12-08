# Whoever is flying falls
execute as @a[tag=daisukes.icarus_airborne] at @s run playsound minecraft:entity.breeze.land player @a ~ ~ ~
execute as @a[tag=daisukes.icarus_airborne] run effect clear @s minecraft:levitation
tag @a remove daisukes.icarus_stop
tag @a remove daisukes.icarus_airborne
scoreboard objectives remove daisukes.icarus
