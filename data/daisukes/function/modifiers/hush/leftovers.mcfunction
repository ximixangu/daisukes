# Runs once, 30 s after the modifier ends (scheduled by deactivate)
execute unless data storage daisukes:state {active: ["hush"]} run kill @e[type=block_display,tag=daisukes.hush_mouth]
