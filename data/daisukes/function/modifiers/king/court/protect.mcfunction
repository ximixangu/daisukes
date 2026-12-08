# As a court monster: Resistance V for 1 s, renewed every half second. Nothing hurts it (fire, lava, falls,
# explosions...), but hits still push it. Only the void and /kill can kill it
effect give @s minecraft:resistance 1 4 true
scoreboard players set @s daisukes.king_sub 1
particle minecraft:dust{color: [1.0, 0.82, 0.25], scale: 0.8} ~ ~0.8 ~ 0.3 0.4 0.3 0 1
# Every 2 s, a golden thread to the King: so you can see who protects them
execute if score #pulse daisukes.king matches 0 anchored eyes positioned ^ ^ ^ facing entity @n[type=minecraft:text_display,tag=daisukes.king_now] feet run function daisukes:modifiers/king/court/tether
