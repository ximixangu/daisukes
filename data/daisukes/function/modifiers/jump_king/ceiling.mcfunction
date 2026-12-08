# As a player who hit their head on the ceiling: no longer rising (after the hit it falls: -g x 0.98)
scoreboard players set @s daisukes.jk_cy 0
scoreboard players operation @s daisukes.jk_vy = @s daisukes.jk_g
scoreboard players operation @s daisukes.jk_vy *= #-98 daisukes.jk
scoreboard players operation @s daisukes.jk_vy /= #100 daisukes.jk
function daisukes:modifiers/jump_king/fx/ceiling
