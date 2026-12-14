# Farm animals (#daisukes:kamikasheep/animals) within 15 blocks of anyone light up. Not jeb_'s sheep
execute at @e[type=minecraft:player,gamemode=!spectator] as @e[type=#daisukes:kamikasheep/animals,tag=!daisukes.kamikaze,tag=!daisukes.jeb_sheep,distance=..15] run function daisukes:modifiers/kamikasheep/arm

# While they carry the TNT they smoke (you can see which one will blow)
execute as @e[tag=daisukes.kamikaze] at @s on passengers if entity @s[type=minecraft:tnt] run particle minecraft:smoke ~ ~1 ~ 0.25 0.3 0.25 0.01 3
