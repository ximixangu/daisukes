# Cada segon (tick). Els mobs amagats que han perdut la invisibilitat (un totem, /effect clear...) la recuperen. El
# comerciant ambulant no: de dia, si es invisible, beu llet, i en beuria sense parar. Es queda visible
scoreboard players set #t daisukes.sp 0
tag @e[tag=daisukes.sp_hid,type=minecraft:wandering_trader,predicate=!daisukes:spooky/invisible] add daisukes.sp_seen
tag @e[tag=daisukes.sp_hid,tag=daisukes.sp_seen] remove daisukes.sp_hid
execute as @e[tag=daisukes.sp_hid,predicate=!daisukes:spooky/invisible] run effect give @s minecraft:invisibility infinite 0 true
