# Returns 1 if this block is free: empty space on land, water in water
execute if score #mode daisukes.em matches 0 if block ~ ~ ~ #daisukes:ender_mobs/open run return 1
execute if score #mode daisukes.em matches 1 if block ~ ~ ~ #daisukes:ender_mobs/water run return 1
return fail
