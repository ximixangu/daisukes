# As the player, every tick: how they move right now. The cm walked or sprinted this tick (in water too; sneaking
# doesn't count), plus half of what they had. Walking gives about 43, sprinting about 56; still or sneaking, 0 in a few
# ticks
scoreboard players operation @s daisukes.roots_q /= #2 daisukes.roots
scoreboard players operation @s daisukes.roots_q += @s daisukes.roots_mw
scoreboard players operation @s daisukes.roots_q += @s daisukes.roots_ms
scoreboard players operation @s daisukes.roots_q += @s daisukes.roots_mo
scoreboard players operation @s daisukes.roots_q += @s daisukes.roots_mu
scoreboard players set @s daisukes.roots_mw 0
scoreboard players set @s daisukes.roots_ms 0
scoreboard players set @s daisukes.roots_mo 0
scoreboard players set @s daisukes.roots_mu 0
