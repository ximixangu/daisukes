# As an uprooted garden creeper: the luck effect, without particles, level 1, 2 or 3 by stage (1000000 s: it never
# ends, and doesn't depend on how infinite effects get copied). It does nothing to a mob, but when it explodes it
# passes it on to the cloud it leaves, and that's how we know it exploded and at what stage (boom/cloud)
execute if score @s daisukes.plant_g matches ..1 run effect give @s minecraft:luck 1000000 0 true
execute if score @s daisukes.plant_g matches 2 run effect give @s minecraft:luck 1000000 1 true
execute if score @s daisukes.plant_g matches 3.. run effect give @s minecraft:luck 1000000 2 true
