# In water: poison (shows on the hearts) and wither, which does the damage (~1 heart per second) and can kill
execute as @a[gamemode=!spectator] if predicate daisukes:alyra/on_water run effect give @s minecraft:poison 1 3 true
execute as @a[gamemode=!spectator] if predicate daisukes:alyra/on_water run effect give @s minecraft:wither 1 3 true
