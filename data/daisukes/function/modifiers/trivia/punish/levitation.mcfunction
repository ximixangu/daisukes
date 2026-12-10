# A shulker's bullet: they float up for 10 s and then come down with slow falling, but they crash on landing
# (levitation_tick): 4 hearts, never lethal. The slow falling starts with it (it does nothing while they float up), so
# they come down safely even if the rest is called off. Again while it lasts: it starts over
effect give @s minecraft:levitation 10 0
effect give @s minecraft:slow_falling 40 0
scoreboard players set @s daisukes.trivia_lev 800
tag @s add daisukes.trivia_linger
playsound minecraft:entity.shulker_bullet.hit hostile @a ~ ~ ~ 1 1
