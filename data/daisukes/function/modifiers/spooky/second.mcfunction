# Every second (tick): the hidden mobs' invisibility is renewed for 3 s, and those that lost it (a totem, /effect
# clear...) get it back. Not the wandering trader: during the day, if invisible, it drinks milk, and would drink
# endlessly. It stays visible
scoreboard players set #t daisukes.sp 0
tag @e[tag=daisukes.sp_hid,type=minecraft:wandering_trader,predicate=!daisukes:spooky/invisible] add daisukes.sp_seen
tag @e[tag=daisukes.sp_hid,tag=daisukes.sp_seen] remove daisukes.sp_hid
effect give @e[tag=daisukes.sp_hid] minecraft:invisibility 3 0 true
