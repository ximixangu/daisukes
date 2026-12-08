# Macro {w2, h2}. As a player, at their feet: leaves, cactus, bamboo, huge mushrooms... it touches (beside and above the
# head, not below the feet) break, and each gives #crush mass
$execute store result score #n daisukes.km run fill ~-$(w2) ~ ~-$(w2) ~$(w2) ~$(h2) ~$(w2) minecraft:air replace #daisukes:katamari/crush_big destroy
scoreboard players operation #n daisukes.km *= #crush daisukes.km
scoreboard players operation @s daisukes.km_mass += #n daisukes.km
