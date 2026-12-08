# Activates two modifiers together to see how they play (for 2 minutes, then everything goes on as normal):
# /function daisukes:debug/set2_active_modifier {a: "hush", b: "jeb"}

# Checks: both exist and they're different
$execute unless data storage daisukes:registry {modifiers: ["$(a)"]} run return run tellraw @a ["", {text: "Unknown modifier: ", color: "red"}, {text: "$(a)", color: "white"}]
$execute unless data storage daisukes:registry {modifiers: ["$(b)"]} run return run tellraw @a ["", {text: "Unknown modifier: ", color: "red"}, {text: "$(b)", color: "white"}]
$data modify storage daisukes:temp debug_pair set value "$(a)"
$execute if data storage daisukes:temp {debug_pair: "$(b)"} run return run tellraw @a {text: "Pick two different modifiers", color: "red"}

# Incompatible: warns but runs them anyway (so it can be seen)
$execute if data storage daisukes:registry conflicts.$(a)[{id: "$(b)"}] run tellraw @a ["", {text: "Warning: ", color: "gold"}, {text: "$(a)", color: "white"}, {text: " and ", color: "gray"}, {text: "$(b)", color: "white"}, {text: " are incompatible (running them anyway)", color: "gray"}]

function daisukes:engine/deactivate_execute

data remove storage daisukes:state active
data remove storage daisukes:temp display_texts
data remove storage daisukes:temp chat_texts
$data modify storage daisukes:state active append value "$(a)"
$data modify storage daisukes:state active append value "$(b)"
$function daisukes:engine/append_text {key: "$(a)"}
$function daisukes:engine/append_text {key: "$(b)"}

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
