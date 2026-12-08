# Macro {w, h}. As a player, at their feet: plants (and snow, vines...) inside the body break, with their sound and
# drops, and each gives #crush mass
$execute store result score #n daisukes.km run fill ~-$(w) ~ ~-$(w) ~$(w) ~$(h) ~$(w) minecraft:air replace #daisukes:katamari/crush_small destroy
scoreboard players operation #n daisukes.km *= #crush daisukes.km
scoreboard players operation @s daisukes.km_mass += #n daisukes.km
