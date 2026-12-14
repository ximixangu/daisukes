# Every second while Hush is not active (core/leftovers): a mouth that stayed in an unloaded chunk
execute if data storage daisukes:state {active: ["hush"]} run return 0
kill @e[type=block_display,tag=daisukes.hush_mouth]
