# As a warm player (from half to 80 %), at their feet. Sweat: a drop falls from the neck now and then (~1 per second)
execute store result score #r daisukes.heat run random value 1..25
execute if score #r daisukes.heat matches 1 run particle minecraft:falling_water ~ ~1.45 ~ 0.22 0.1 0.22 0 1
