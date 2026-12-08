# Every second (tick). Hidden mobs that lost their invisibility (a totem, /effect clear...) get it back. Not the
# wandering trader: during the day, if invisible, it drinks milk, and would drink endlessly. It stays visible
scoreboard players set #t daisukes.sp 0
tag @e[tag=daisukes.sp_hid,type=minecraft:wandering_trader,predicate=!daisukes:spooky/invisible] add daisukes.sp_seen
tag @e[tag=daisukes.sp_hid,tag=daisukes.sp_seen] remove daisukes.sp_hid
execute as @e[tag=daisukes.sp_hid,predicate=!daisukes:spooky/invisible] run effect give @s minecraft:invisibility infinite 0 true
