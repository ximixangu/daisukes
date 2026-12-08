# Modifier change: the current ones go, a new roll comes in
scoreboard players set #timer daisukes.timer 0

function daisukes:engine/deactivate_execute

function daisukes:engine/select_modifiers

# Alternating phases (2-1, 3-2...): the next roll uses the other number
execute if score #current_low daisukes.engine < #current_top daisukes.engine run function daisukes:engine/progress/alternate

function daisukes:engine/activate_execute

# Change sound and the boss bar shows the new modifiers
data modify storage daisukes:temp countdown_label set value "Modifier change in "
function daisukes:engine/countdown/end

# Optional: also list them in chat, with what each does on hover (uncomment to enable)
# execute if data storage daisukes:temp chat_texts[0] run tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "Now active: ", color: "gray"}, {nbt: "chat_texts[]", storage: "daisukes:temp", interpret: true, separator: {text: ", ", color: "gray"}}, {text: "  (hover for details)", color: "dark_gray", italic: true}]
