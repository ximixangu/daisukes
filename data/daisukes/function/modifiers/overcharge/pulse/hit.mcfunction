# Macro {pulse_damage}. As a player the discharge catches on the ground (or in water)
$damage @s $(pulse_damage) minecraft:magic
execute at @s run particle minecraft:electric_spark ~ ~0.3 ~ 0.3 0.2 0.3 0.1 15 force
