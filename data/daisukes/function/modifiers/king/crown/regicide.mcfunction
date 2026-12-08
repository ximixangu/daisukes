# As the crown of a King who just died (the body stays 1 s). If a player killed it (advancement king/regicide), the
# crown flies to their head
scoreboard players operation #cid daisukes.king_id = @s daisukes.king_id
execute store result storage daisukes:king arg.id int 1 run scoreboard players get @s daisukes.king_id

# The killer: the nearest one with the advancement's mark (in case two fell at once)
tag @a[tag=daisukes.king_slayer,distance=..64,sort=nearest,limit=1] add daisukes.king_usurper

# To chat (still as the King, to say its name) and it's no longer King
execute on vehicle run function daisukes:modifiers/king/ruler/fall

# The crown falls off, the court is defenseless and the knell plays
ride @s dismount
function daisukes:modifiers/king/crown/fallen

# It flies to the killer's head (unless they already wear another). Otherwise it floats where it is
execute if entity @a[tag=daisukes.king_usurper,tag=!daisukes.king_wearer] run function daisukes:modifiers/king/crown/usurp
execute unless entity @s[tag=daisukes.king_fly] run function daisukes:modifiers/king/crown/orphan
tag @a remove daisukes.king_usurper
