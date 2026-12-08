# As a player, at their feet, while walking (#junk_f and #junk_l from drop). 3-6 blocks where they're heading (5-8 when
# sprinting), with one block of slack per axis: it lands in their path and they pick it up walking by
execute store result score #junk_d daisukes.math run random value 3..6
execute if predicate daisukes:junk/sprinting run scoreboard players add #junk_d daisukes.math 2

# Diagonal (forward or back and sideways at once), 7/10 per axis: so it ends up at the same distance
execute unless score #junk_f daisukes.math matches 0 unless score #junk_l daisukes.math matches 0 run scoreboard players operation #junk_d daisukes.math *= #7 daisukes.junk
execute unless score #junk_f daisukes.math matches 0 unless score #junk_l daisukes.math matches 0 run scoreboard players operation #junk_d daisukes.math /= #10 daisukes.junk

scoreboard players operation #junk_f daisukes.math *= #junk_d daisukes.math
scoreboard players operation #junk_l daisukes.math *= #junk_d daisukes.math
execute store result score #junk_r daisukes.math run random value -1..1
scoreboard players operation #junk_f daisukes.math += #junk_r daisukes.math
execute store result score #junk_r daisukes.math run random value -1..1
scoreboard players operation #junk_l daisukes.math += #junk_r daisukes.math

execute store result storage daisukes:temp junk.forward int 1 run scoreboard players get #junk_f daisukes.math
execute store result storage daisukes:temp junk.left int 1 run scoreboard players get #junk_l daisukes.math
function daisukes:modifiers/junk/ahead_at with storage daisukes:temp junk
