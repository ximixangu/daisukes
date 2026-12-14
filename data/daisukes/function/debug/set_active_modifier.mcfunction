# Forces one modifier (for 2 minutes, then everything goes on as normal):
# /function daisukes:debug/set_active_modifier {active: "space"}

# Not a registered modifier: warning, nothing changes
$execute unless data storage daisukes:registry {modifiers: ["$(active)"]} run return run tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "Unknown modifier: ", color: "gray"}, {text: "$(active)", color: "yellow"}]

function daisukes:engine/deactivate_execute

data remove storage daisukes:state active
data remove storage daisukes:temp display_texts
data remove storage daisukes:temp chat_texts
$data modify storage daisukes:state active append value "$(active)"
$function daisukes:engine/append_text {key: "$(active)"}

# The next change comes in 2 minutes (2400 ticks), without touching the interval or the number of modifiers
# (if the challenge was stopped with debug/stop, it runs again)
scoreboard players set #engine_active daisukes.engine 1
scoreboard players set #intro daisukes.engine 0
scoreboard players operation #timer daisukes.timer = #timer_threshold daisukes.timer
scoreboard players remove #timer daisukes.timer 2400

function daisukes:engine/activate_execute

# Like a normal change: sound and boss bar
data modify storage daisukes:temp countdown_label set value "Modifier change in "
function daisukes:engine/countdown/end

# Optional: also list it in chat (uncomment to enable)
# tellraw @a ["", {text: "» ", color: "dark_red", bold: true}, {text: "Now active: ", color: "gray"}, {nbt: "chat_texts[]", storage: "daisukes:temp", interpret: true, separator: {text: ", ", color: "gray"}}, {text: "  (hover for details)", color: "dark_gray", italic: true}]
