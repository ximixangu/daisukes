# As the marker placed at the player's feet at the click
data remove storage daisukes:earth main
data remove storage daisukes:earth off
data modify storage daisukes:earth main set from entity @s data.main
data modify storage daisukes:earth off set from entity @s data.off
scoreboard players operation #me daisukes.earth = @s daisukes.earth
tag @s add daisukes.earth_cur
execute as @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator] if score @s daisukes.earth = #me daisukes.earth run tag @s add daisukes.earth_who
scoreboard players set #tie daisukes.earth 0
scoreboard players set #marked daisukes.earth 0
scoreboard players set #n daisukes.earth 0
scoreboard players set #g daisukes.earth 0
scoreboard players set #bits daisukes.earth 0
execute if data storage daisukes:earth w run scoreboard players set #bits daisukes.earth 1
# 1) Where it is: spots with a block that can be the placed one (#g) and, of those, the ones of the type in hand (#n).
# Almost always just one. With more, the one of the type in hand
execute if score #bits daisukes.earth matches 1 run function daisukes:modifiers/living_earth/cands with storage daisukes:earth w
execute if score #g daisukes.earth matches 1 as @e[type=minecraft:marker,tag=daisukes.earth_cand,distance=..12] at @s run function daisukes:modifiers/living_earth/place_mark
execute if score #g daisukes.earth matches 2.. if score #n daisukes.earth matches 1 as @e[type=minecraft:marker,tag=daisukes.earth_cand,tag=daisukes.earth_ctype,distance=..12] at @s run function daisukes:modifiers/living_earth/place_mark
# 2) If still more than one: the one seen with the current look or, failing that, with the click's (only among them).
# If none, none
execute if score #g daisukes.earth matches 2.. if score #n daisukes.earth matches 2.. run scoreboard players set #tie daisukes.earth 1
execute if score #g daisukes.earth matches 2.. if score #n daisukes.earth matches 0 run scoreboard players set #tie daisukes.earth 2
execute if score #tie daisukes.earth matches 1.. run function daisukes:modifiers/living_earth/tie
# 3) If it's unknown where it is (two placed at once...): the ray with the click's look
scoreboard players set #mode daisukes.earth 1
scoreboard players set #step daisukes.earth 0
execute if score #bits daisukes.earth matches 0 as @a[tag=daisukes.earth_who,limit=1] at @e[type=minecraft:marker,tag=daisukes.earth_cur,limit=1] rotated as @e[type=minecraft:marker,tag=daisukes.earth_cur,limit=1] anchored eyes positioned ^ ^ ^ run function daisukes:modifiers/living_earth/ray
scoreboard players set #mode daisukes.earth 0
scoreboard players set #tie daisukes.earth 0
kill @e[type=minecraft:marker,tag=daisukes.earth_cand]
tag @a[tag=daisukes.earth_who] remove daisukes.earth_who
kill @s
