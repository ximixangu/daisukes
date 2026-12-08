# As a player who stops turning: moves again, and the next turn starts slowly again
tag @s remove daisukes.tk_turn
attribute @s minecraft:movement_speed modifier remove daisukes:tank_turn
scoreboard players set @s daisukes.tk_n 0
