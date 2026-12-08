# Every second while Laser Limbo is not active: lasers left in unloaded chunks
# (e.g. the world closed with the modifier active and on reopening it's deactivated before they load)
execute if data storage daisukes:state {active: ["laser_limbo"]} run return 0
kill @e[type=minecraft:block_display,tag=daisukes.laser]
