# As a player with cut max health: after 2 ticks (health has dropped) back to normal
scoreboard players remove @s daisukes.ek_hp 1
execute if score @s daisukes.ek_hp matches ..0 run function daisukes:modifiers/ekko/health/release
