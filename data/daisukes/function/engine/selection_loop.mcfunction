scoreboard players set #size daisukes.math 0
execute store result score #size daisukes.math run data get storage daisukes:temp candidates

# No compatible candidate left in the pool: refill it (once) to reach "count"
execute if score #size daisukes.math matches 0 if score #refilled daisukes.math matches 0 run function daisukes:engine/refill_mid_roll
execute if score #size daisukes.math matches 0 store result score #size daisukes.math run data get storage daisukes:temp candidates

# Nothing left that is compatible with the ones already picked: the roll ends here
execute if score #size daisukes.math matches 0 run return 0

function daisukes:engine/pick_one

scoreboard players remove #remaining daisukes.math 1

execute if score #remaining daisukes.math matches 1.. run function daisukes:engine/selection_loop
