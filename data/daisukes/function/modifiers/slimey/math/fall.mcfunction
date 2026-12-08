# As a player who just landed (from on_land): slimey_cm, how many centimeters they fell according to the game, rounded
# like the stat. The movement predicate only compares, so it's a binary search: #lo, up to 40000, the largest with
# fall_distance >= #lo - 0.5 cm. If none (#lo 0), it's left alone
scoreboard players set #lo daisukes.slimey 0
scoreboard players set #hi daisukes.slimey 40000
function daisukes:modifiers/slimey/math/fall_step
execute if score #lo daisukes.slimey matches 1.. run scoreboard players operation @s daisukes.slimey_cm = #lo daisukes.slimey
