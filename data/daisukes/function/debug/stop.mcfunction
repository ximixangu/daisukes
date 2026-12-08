# Stops the challenge: modifiers are deactivated and no more come up, also after reopening the world or /reload.
# Start in the menu (or /function daisukes:start) resumes it with the same modifiers and the same time to the change;
# New game in the menu (or /function daisukes:reset) starts over
# /function daisukes:debug/stop

# Save the active modifiers (and their texts) so start can bring them back (engine/restore)
execute if score #engine_active daisukes.engine matches 1 run data remove storage daisukes:state stopped
execute if score #engine_active daisukes.engine matches 1 run data modify storage daisukes:state stopped.active set from storage daisukes:state active
execute if score #engine_active daisukes.engine matches 1 run data modify storage daisukes:state stopped.display_texts set from storage daisukes:temp display_texts
execute if score #engine_active daisukes.engine matches 1 run data modify storage daisukes:state stopped.chat_texts set from storage daisukes:temp chat_texts

function daisukes:engine/stop

tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "Daisuke's Challenge stopped", color: "gray"}, {text: " (Start in the menu to resume)", color: "dark_gray"}]
