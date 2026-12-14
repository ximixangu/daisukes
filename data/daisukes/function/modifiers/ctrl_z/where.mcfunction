# As a player who just placed a block: where it is, from the advancement daisukes:ctrl_z/where. If unknown (v),
# nothing in daisukes:earth w
data remove storage daisukes:earth w
execute unless entity @s[advancements={daisukes:ctrl_z/where={v=true}}] run return 0
scoreboard players set #qx daisukes.earth 0
execute if entity @s[advancements={daisukes:ctrl_z/where={x1=true}}] run scoreboard players add #qx daisukes.earth 1
execute if entity @s[advancements={daisukes:ctrl_z/where={x2=true}}] run scoreboard players add #qx daisukes.earth 2
execute if entity @s[advancements={daisukes:ctrl_z/where={x4=true}}] run scoreboard players add #qx daisukes.earth 4
execute if entity @s[advancements={daisukes:ctrl_z/where={x8=true}}] run scoreboard players add #qx daisukes.earth 8
execute if entity @s[advancements={daisukes:ctrl_z/where={x16=true}}] run scoreboard players add #qx daisukes.earth 16
execute if entity @s[advancements={daisukes:ctrl_z/where={x32=true}}] run scoreboard players add #qx daisukes.earth 32
execute if entity @s[advancements={daisukes:ctrl_z/where={x64=true}}] run scoreboard players add #qx daisukes.earth 64
execute if entity @s[advancements={daisukes:ctrl_z/where={x128=true}}] run scoreboard players add #qx daisukes.earth 128
scoreboard players set #qz daisukes.earth 0
execute if entity @s[advancements={daisukes:ctrl_z/where={z1=true}}] run scoreboard players add #qz daisukes.earth 1
execute if entity @s[advancements={daisukes:ctrl_z/where={z2=true}}] run scoreboard players add #qz daisukes.earth 2
execute if entity @s[advancements={daisukes:ctrl_z/where={z4=true}}] run scoreboard players add #qz daisukes.earth 4
execute if entity @s[advancements={daisukes:ctrl_z/where={z8=true}}] run scoreboard players add #qz daisukes.earth 8
execute if entity @s[advancements={daisukes:ctrl_z/where={z16=true}}] run scoreboard players add #qz daisukes.earth 16
execute if entity @s[advancements={daisukes:ctrl_z/where={z32=true}}] run scoreboard players add #qz daisukes.earth 32
execute if entity @s[advancements={daisukes:ctrl_z/where={z64=true}}] run scoreboard players add #qz daisukes.earth 64
execute if entity @s[advancements={daisukes:ctrl_z/where={z128=true}}] run scoreboard players add #qz daisukes.earth 128
scoreboard players set #qy daisukes.earth 0
execute if entity @s[advancements={daisukes:ctrl_z/where={y1=true}}] run scoreboard players add #qy daisukes.earth 1
execute if entity @s[advancements={daisukes:ctrl_z/where={y2=true}}] run scoreboard players add #qy daisukes.earth 2
execute if entity @s[advancements={daisukes:ctrl_z/where={y4=true}}] run scoreboard players add #qy daisukes.earth 4
execute if entity @s[advancements={daisukes:ctrl_z/where={y8=true}}] run scoreboard players add #qy daisukes.earth 8
execute if entity @s[advancements={daisukes:ctrl_z/where={y16=true}}] run scoreboard players add #qy daisukes.earth 16
execute if entity @s[advancements={daisukes:ctrl_z/where={y32=true}}] run scoreboard players add #qy daisukes.earth 32
execute if entity @s[advancements={daisukes:ctrl_z/where={y64=true}}] run scoreboard players add #qy daisukes.earth 64
execute if entity @s[advancements={daisukes:ctrl_z/where={y128=true}}] run scoreboard players add #qy daisukes.earth 128
execute if entity @s[advancements={daisukes:ctrl_z/where={y256=true}}] run scoreboard players add #qy daisukes.earth 256
# x and z (step q): from q/32 to (q+1)/32 blocks, and the middle of the step forward and back
scoreboard players operation #t daisukes.earth = #qx daisukes.earth
scoreboard players operation #t daisukes.earth += #qx daisukes.earth
scoreboard players add #t daisukes.earth 1
execute store result storage daisukes:earth w.px double 0.015625 run scoreboard players get #t daisukes.earth
execute store result storage daisukes:earth w.mx double -0.015625 run scoreboard players get #t daisukes.earth
execute store result storage daisukes:earth w.x0 double 0.03125 run scoreboard players get #qx daisukes.earth
scoreboard players add #qx daisukes.earth 1
execute store result storage daisukes:earth w.x1 double 0.03125 run scoreboard players get #qx daisukes.earth
scoreboard players operation #t daisukes.earth = #qz daisukes.earth
scoreboard players operation #t daisukes.earth += #qz daisukes.earth
scoreboard players add #t daisukes.earth 1
execute store result storage daisukes:earth w.pz double 0.015625 run scoreboard players get #t daisukes.earth
execute store result storage daisukes:earth w.mz double -0.015625 run scoreboard players get #t daisukes.earth
execute store result storage daisukes:earth w.z0 double 0.03125 run scoreboard players get #qz daisukes.earth
scoreboard players add #qz daisukes.earth 1
execute store result storage daisukes:earth w.z1 double 0.03125 run scoreboard players get #qz daisukes.earth
# y: the block center
scoreboard players operation #t daisukes.earth = #qy daisukes.earth
scoreboard players operation #t daisukes.earth += #qy daisukes.earth
scoreboard players remove #t daisukes.earth 127
execute store result storage daisukes:earth w.y double 0.5 run scoreboard players get #t daisukes.earth
