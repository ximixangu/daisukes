# As the player. They're looking at the gaze if the angle between where they look and the direction to the eyes is
# under ~50 degrees: compares the point 1 block in front of their eyes with the point 1 block toward the gaze's eyes
# (distance between them < 0.85, a chord of ~50 degrees). It's visible through blocks, so no line of sight is needed
execute anchored eyes facing entity @e[type=minecraft:text_display,tag=daisukes.gorgun_now,distance=..50,limit=1] feet positioned ^ ^ ^1 summon minecraft:marker run tag @s add daisukes.gorgun_probe
execute anchored eyes positioned ^ ^ ^1 if entity @e[type=minecraft:marker,tag=daisukes.gorgun_probe,distance=..0.85] run function daisukes:modifiers/gorguns_gaze/petrify
kill @e[type=minecraft:marker,tag=daisukes.gorgun_probe,distance=..4]
