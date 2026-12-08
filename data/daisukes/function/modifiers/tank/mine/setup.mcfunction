# As a new mine (block_display), at the block center: a 0.4 yellow cube sitting on the ground, equally visible in the
# dark. It carries the id of the player who planted it (#me)
tag @s add daisukes.tk_mine
data merge entity @s {block_state: {Name: "minecraft:yellow_concrete"}, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], translation: [-0.2f, 0f, -0.2f], scale: [0.4f, 0.4f, 0.4f]}, brightness: {sky: 15, block: 15}, shadow_radius: 0.3f, shadow_strength: 0.8f}
scoreboard players operation @s daisukes.tk_id = #me daisukes.tk
