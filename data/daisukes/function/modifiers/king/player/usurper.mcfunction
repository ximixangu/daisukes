# Macro {id, s}: court and seconds of interregnum. As a player who killed the King of court #cid, where they are: the
# crown flies to their head, they're "King" until the interregnum ends and have Strength and Speed to finish off the
# defenseless court
tag @s add daisukes.king_wearer
scoreboard players operation @s daisukes.king_id = #cid daisukes.king_id
$effect give @s minecraft:strength $(s) 0
$effect give @s minecraft:speed $(s) 0
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1.3
$bossbar set daisukes:king_$(id) name ["", {text: "♚ ", color: "gold"}, {text: "King is dead, for now", color: "white", bold: true}]
$bossbar set daisukes:king_$(id) color white
$execute store result bossbar daisukes:king_$(id) max run scoreboard players get #interregnum daisukes.king
