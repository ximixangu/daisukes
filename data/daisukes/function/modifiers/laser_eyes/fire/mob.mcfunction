# As the targeted mob or player, at the center of its feet block. A mob catches fire at once (fire/ignite), even flying
# or right next to the player. A player can't be set on fire with commands: fire appears at their feet, or a block
# higher if there can't be fire at the feet (slab, carpet, path, farmland...). The dragon and the wither don't burn:
# only fire at their feet
execute if entity @s[type=!minecraft:player,type=!minecraft:ender_dragon,type=!minecraft:wither] run return run function daisukes:modifiers/laser_eyes/fire/ignite
execute unless block ~ ~ ~ #daisukes:laser_eyes/kindling unless block ~ ~ ~ #minecraft:fire positioned ~ ~1 ~ run return run function daisukes:modifiers/laser_eyes/fire/place
function daisukes:modifiers/laser_eyes/fire/place
