# While "chirp" plays (victory/beat): whoever enters the End exit portal sees the credits, which have their own
# music. They're no longer in the world then (@e doesn't find them, @a does): stop the song for them. Same for the dead
tag @e[type=minecraft:player] add daisukes.in_world
execute as @a[tag=!daisukes.in_world] run stopsound @s record minecraft:music_disc.chirp
tag @a remove daisukes.in_world
