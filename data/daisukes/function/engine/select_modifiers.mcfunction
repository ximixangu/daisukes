# The previous roll (still in daisukes:state active) can't come right back
data remove storage daisukes:temp previous
data modify storage daisukes:temp previous set from storage daisukes:state active

data remove storage daisukes:state active
data remove storage daisukes:temp display_texts
data remove storage daisukes:temp chat_texts

scoreboard players set #pool_size daisukes.math 0
execute store result score #pool_size daisukes.math run data get storage daisukes:temp pool
execute store result score #count daisukes.math run data get storage daisukes:config count

# The pool can only refill once per roll (refill_pool sets #refilled to 1)
scoreboard players set #refilled daisukes.math 0

# Remove this check to pick from the whole pool every time (repeats allowed in every roll)
execute if score #pool_size daisukes.math < #count daisukes.math run function daisukes:engine/refill_pool

# Candidates of this roll = what's left in the pool minus the previous roll
# (only while there are still enough to reach "count"; otherwise they may repeat).
# Every pick removes itself and everything incompatible with it from the candidates
data remove storage daisukes:temp candidates
data modify storage daisukes:temp candidates set from storage daisukes:temp pool
execute store result score #spare daisukes.math run data get storage daisukes:temp candidates
execute store result score #prev daisukes.math run data get storage daisukes:temp previous
scoreboard players operation #spare daisukes.math -= #prev daisukes.math
execute if score #spare daisukes.math >= #count daisukes.math if data storage daisukes:temp previous[0] run function daisukes:engine/skip_previous_loop

execute store result score #remaining daisukes.math run data get storage daisukes:config count
execute if score #remaining daisukes.math matches 1.. run function daisukes:engine/selection_loop

data remove storage daisukes:temp candidates
data remove storage daisukes:temp previous
