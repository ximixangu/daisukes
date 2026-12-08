# As a player, at their feet. Randomly looks (8 tries) for a nearby block that can come up in the roulette
# (#daisukes:lava_roulette/cursable) with room to stand on it. If found, it lights it up (mark)
scoreboard players set #tries daisukes.lava 8
function daisukes:modifiers/lava_roulette/find_try
