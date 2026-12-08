setblock ~ ~ ~ air destroy

# What fell inside this block is marked (Age 1) so it isn't wiped with the rest
execute as @e[type=minecraft:item,dx=0,dy=0,dz=0,nbt={Age: 0s}] run data modify entity @s Age set value 1s
