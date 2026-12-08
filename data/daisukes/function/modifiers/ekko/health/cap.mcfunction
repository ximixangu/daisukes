# As the player: max health x T/M for 2 ticks. Health doesn't fit and drops to T, and healing can't go above it. Then
# the usual max comes back and health stays at T.
# T/M in millionths, without overflow (T and M reach 10,240,000): long division in steps of 100
scoreboard players operation #n daisukes.ek = #t daisukes.ek
scoreboard players operation #n daisukes.ek *= #100 daisukes.ek
scoreboard players operation #f daisukes.ek = #n daisukes.ek
scoreboard players operation #f daisukes.ek /= #m daisukes.ek
scoreboard players operation #n daisukes.ek %= #m daisukes.ek
scoreboard players operation #n daisukes.ek *= #100 daisukes.ek
scoreboard players operation #q daisukes.ek = #n daisukes.ek
scoreboard players operation #q daisukes.ek /= #m daisukes.ek
scoreboard players operation #n daisukes.ek %= #m daisukes.ek
scoreboard players operation #f daisukes.ek *= #100 daisukes.ek
scoreboard players operation #f daisukes.ek += #q daisukes.ek
scoreboard players operation #n daisukes.ek *= #100 daisukes.ek
scoreboard players operation #n daisukes.ek /= #m daisukes.ek
scoreboard players operation #f daisukes.ek *= #100 daisukes.ek
scoreboard players operation #f daisukes.ek += #n daisukes.ek
# Modifier T/M - 1, and one ten-thousandth less so rounding can't leave it above T
scoreboard players remove #f daisukes.ek 1000100
execute store result storage daisukes:ekko cap.v double 0.000001 run scoreboard players get #f daisukes.ek
function daisukes:modifiers/ekko/health/cap_set with storage daisukes:ekko cap
scoreboard players set @s daisukes.ek_hp 2
tag @s add daisukes.ek_cap
