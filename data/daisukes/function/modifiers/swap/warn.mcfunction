# Macro {warn} (seconds). As a player with a partner, at them: the partner glows until the swap, and the player sees
# who it is (a subtitle, with the pack's default title times) and hears a sound only they hear
scoreboard players operation #p daisukes.swap = @s daisukes.swap_pair
tag @s add daisukes.swap_me
execute as @e[scores={daisukes.swap_pair=1..},tag=!daisukes.swap_me] if score @s daisukes.swap_pair = #p daisukes.swap run tag @s add daisukes.swap_this
$effect give @e[tag=daisukes.swap_this] minecraft:glowing $(warn) 0 true
title @s times 5t 3s 2s
title @s subtitle ["", {text: "Swapping with ", color: "gray"}, {selector: "@e[tag=daisukes.swap_this,limit=1]", color: "#3DDC97"}]
title @s title ""
playsound minecraft:entity.illusioner.prepare_mirror master @s ~ ~ ~ 1 1
tag @e[tag=daisukes.swap_this] remove daisukes.swap_this
tag @s remove daisukes.swap_me
