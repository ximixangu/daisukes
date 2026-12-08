# Macro {block, color}. As a segment done flashing: the tail's block and outline
tag @s remove daisukes.sn_flash
$data merge entity @s {block_state: {Name: "$(block)"}, glow_color_override: $(color)}
