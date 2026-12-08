# A player died (engine/tick): challenge failed. Modifiers stop and no more come up, also after reopening the world,
# until a new game (New game in the menu, or /function daisukes:reset). Not called if deaths don't end the
# challenge (#death_ends). On a server with Fahare the world resets by itself with another seed (core/world_reset)
scoreboard players set #defeat daisukes.engine 1
function daisukes:engine/stop

# Fahare? (the fahare:limbo dimension only exists with Fahare)
scoreboard players set #fahare daisukes.math 0
execute in fahare:limbo run scoreboard players set #fahare daisukes.math 1

tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "Challenge failed: ", color: "red", bold: true}, {selector: "@a[scores={daisukes.deaths=1..}]", color: "gold"}, {text: " died", color: "gray"}]
execute if score #fahare daisukes.math matches 0 run tellraw @a ["", {text: "   Modifiers stopped. ", color: "gray"}, {text: "[New game]", color: "gold", click_event: {action: "show_dialog", dialog: "daisukes:new_game"}, hover_event: {action: "show_text", value: "Start again from zero"}}]
execute if score #fahare daisukes.math matches 1 run tellraw @a ["", {text: "   Modifiers stopped. A new world with a new seed is on its way", color: "gray"}]

# Dark Souls style YOU DIED: fades in, stays a few seconds, fades out
title @a reset
title @a times 1s 4s 2s
title @a title {text: "YOU DIED", color: "dark_red"}

# Defeat sound: a deep dark hit with a long tail (End portal) and a low drop (respawn anchor)
execute as @a at @s run playsound minecraft:block.end_portal.spawn master @s ~ ~ ~ 0.6 0.6
execute as @a at @s run playsound minecraft:block.respawn_anchor.deplete master @s ~ ~ ~ 1 0.5
