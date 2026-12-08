# Every second while Gorgun's Gaze is not active: eyes in chunks that weren't loaded, and players who were offline when
# it ended (they'd stay petrified forever)
execute if data storage daisukes:state {active: ["gorguns_gaze"]} run return 0
kill @e[type=minecraft:text_display,tag=daisukes.gorgun_eye]
execute as @a[scores={daisukes.petrified=1..}] run function daisukes:modifiers/gorguns_gaze/stone_end
