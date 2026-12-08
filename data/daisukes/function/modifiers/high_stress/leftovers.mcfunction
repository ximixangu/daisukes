# Every second while High Stress is not active: someone who was offline when it ended would keep half a heart of max
# health. It's removed and they heal
execute if data storage daisukes:state {active: ["high_stress"]} run return 0
execute as @a run function daisukes:modifiers/high_stress/leftover_player
