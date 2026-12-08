# Macro {block, glow, color}. As a new segment: a full self-lit block (looks the same at night and in caves) with the
# colored outline. Born small (0.4) in the middle of the square and next tick grows to fill it (seg/grow). The culling
# box (width, height) covers the whole block, which goes from the corner toward +x +y +z
$data merge entity @s {block_state: {Name: "$(block)"}, brightness: {sky: 15, block: 15}, Glowing: $(glow)b, glow_color_override: $(color), width: 2f, height: 1f, transformation: {left_rotation: [0f, 0f, 0f, 1f], right_rotation: [0f, 0f, 0f, 1f], translation: [0.3f, 0.3f, 0.3f], scale: [0.4f, 0.4f, 0.4f]}}
