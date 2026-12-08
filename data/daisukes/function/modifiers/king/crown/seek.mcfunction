# As a crown with no King once the interregnum is over (every second until it finds one): a random monster nearby (24
# blocks to each side, 10 up and down) that carries no other monster and isn't burning becomes the heir, and the crown
# flies to it
execute positioned ~-24 ~-10 ~-24 run tag @e[type=#daisukes:king/court,dx=48,dy=20,dz=48,tag=!daisukes.king,tag=!daisukes.king_heir,tag=!daisukes.king_reject,predicate=!daisukes:king/carrier,predicate=!daisukes:king/burning,sort=random,limit=1] add daisukes.king_pick
execute unless entity @e[tag=daisukes.king_pick] run return 0

scoreboard players operation #cid daisukes.king_id = @s daisukes.king_id
execute as @e[tag=daisukes.king_pick] run function daisukes:modifiers/king/ruler/heir

# If someone wore it, it leaves their head
execute as @a[tag=daisukes.king_wearer] if score @s daisukes.king_id = #cid daisukes.king_id run function daisukes:modifiers/king/player/unwear
tag @s remove daisukes.king_worn
tag @s remove daisukes.king_vacant
tag @s add daisukes.king_fly
scoreboard players set @s daisukes.king_t 0
data merge entity @s {text: {text: "♚", color: "#FFC83D", bold: true}}
playsound minecraft:entity.allay.item_thrown master @a[distance=..32] ~ ~ ~ 1 0.7
