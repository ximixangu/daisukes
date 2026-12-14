# As a player who just placed a block: where it is, from the advancement daisukes:falling_blocks/where. If
# unknown (v), nothing in daisukes:falling w
data remove storage daisukes:falling w
execute unless entity @s[advancements={daisukes:falling_blocks/where={v=true}}] run return 0
scoreboard players set #qx daisukes.falling 0
execute if entity @s[advancements={daisukes:falling_blocks/where={x1=true}}] run scoreboard players add #qx daisukes.falling 1
execute if entity @s[advancements={daisukes:falling_blocks/where={x2=true}}] run scoreboard players add #qx daisukes.falling 2
execute if entity @s[advancements={daisukes:falling_blocks/where={x4=true}}] run scoreboard players add #qx daisukes.falling 4
execute if entity @s[advancements={daisukes:falling_blocks/where={x8=true}}] run scoreboard players add #qx daisukes.falling 8
execute if entity @s[advancements={daisukes:falling_blocks/where={x16=true}}] run scoreboard players add #qx daisukes.falling 16
execute if entity @s[advancements={daisukes:falling_blocks/where={x32=true}}] run scoreboard players add #qx daisukes.falling 32
execute if entity @s[advancements={daisukes:falling_blocks/where={x64=true}}] run scoreboard players add #qx daisukes.falling 64
execute if entity @s[advancements={daisukes:falling_blocks/where={x128=true}}] run scoreboard players add #qx daisukes.falling 128
scoreboard players set #qz daisukes.falling 0
execute if entity @s[advancements={daisukes:falling_blocks/where={z1=true}}] run scoreboard players add #qz daisukes.falling 1
execute if entity @s[advancements={daisukes:falling_blocks/where={z2=true}}] run scoreboard players add #qz daisukes.falling 2
execute if entity @s[advancements={daisukes:falling_blocks/where={z4=true}}] run scoreboard players add #qz daisukes.falling 4
execute if entity @s[advancements={daisukes:falling_blocks/where={z8=true}}] run scoreboard players add #qz daisukes.falling 8
execute if entity @s[advancements={daisukes:falling_blocks/where={z16=true}}] run scoreboard players add #qz daisukes.falling 16
execute if entity @s[advancements={daisukes:falling_blocks/where={z32=true}}] run scoreboard players add #qz daisukes.falling 32
execute if entity @s[advancements={daisukes:falling_blocks/where={z64=true}}] run scoreboard players add #qz daisukes.falling 64
execute if entity @s[advancements={daisukes:falling_blocks/where={z128=true}}] run scoreboard players add #qz daisukes.falling 128
scoreboard players set #qy daisukes.falling 0
execute if entity @s[advancements={daisukes:falling_blocks/where={y1=true}}] run scoreboard players add #qy daisukes.falling 1
execute if entity @s[advancements={daisukes:falling_blocks/where={y2=true}}] run scoreboard players add #qy daisukes.falling 2
execute if entity @s[advancements={daisukes:falling_blocks/where={y4=true}}] run scoreboard players add #qy daisukes.falling 4
execute if entity @s[advancements={daisukes:falling_blocks/where={y8=true}}] run scoreboard players add #qy daisukes.falling 8
execute if entity @s[advancements={daisukes:falling_blocks/where={y16=true}}] run scoreboard players add #qy daisukes.falling 16
execute if entity @s[advancements={daisukes:falling_blocks/where={y32=true}}] run scoreboard players add #qy daisukes.falling 32
execute if entity @s[advancements={daisukes:falling_blocks/where={y64=true}}] run scoreboard players add #qy daisukes.falling 64
execute if entity @s[advancements={daisukes:falling_blocks/where={y128=true}}] run scoreboard players add #qy daisukes.falling 128
execute if entity @s[advancements={daisukes:falling_blocks/where={y256=true}}] run scoreboard players add #qy daisukes.falling 256
# x and z (step q): from q/32 to (q+1)/32 blocks, and the middle of the step forward and back
scoreboard players operation #t daisukes.falling = #qx daisukes.falling
scoreboard players operation #t daisukes.falling += #qx daisukes.falling
scoreboard players add #t daisukes.falling 1
execute store result storage daisukes:falling w.px double 0.015625 run scoreboard players get #t daisukes.falling
execute store result storage daisukes:falling w.mx double -0.015625 run scoreboard players get #t daisukes.falling
execute store result storage daisukes:falling w.x0 double 0.03125 run scoreboard players get #qx daisukes.falling
scoreboard players add #qx daisukes.falling 1
execute store result storage daisukes:falling w.x1 double 0.03125 run scoreboard players get #qx daisukes.falling
scoreboard players operation #t daisukes.falling = #qz daisukes.falling
scoreboard players operation #t daisukes.falling += #qz daisukes.falling
scoreboard players add #t daisukes.falling 1
execute store result storage daisukes:falling w.pz double 0.015625 run scoreboard players get #t daisukes.falling
execute store result storage daisukes:falling w.mz double -0.015625 run scoreboard players get #t daisukes.falling
execute store result storage daisukes:falling w.z0 double 0.03125 run scoreboard players get #qz daisukes.falling
scoreboard players add #qz daisukes.falling 1
execute store result storage daisukes:falling w.z1 double 0.03125 run scoreboard players get #qz daisukes.falling
# y: the bottom face of the block
scoreboard players remove #qy daisukes.falling 64
execute store result storage daisukes:falling w.y double 1 run scoreboard players get #qy daisukes.falling
