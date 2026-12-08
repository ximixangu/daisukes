# Preset buttons of the settings dialog (11 Default, 12 Easy, 13 Hard, 14 Chaos): saved at once, then the dialog
# comes back with the new values. They don't touch which modifiers are enabled
function daisukes:settings/signature
scoreboard players operation #before daisukes.math = #signature daisukes.math

execute if score #menu daisukes.math matches 11 run function daisukes:settings/defaults
execute if score #menu daisukes.math matches 11 run data modify storage daisukes:menu action set value " chose the Default settings: "
execute if score #menu daisukes.math matches 12 run function daisukes:settings/preset_easy
execute if score #menu daisukes.math matches 12 run data modify storage daisukes:menu action set value " chose the Easy settings: "
execute if score #menu daisukes.math matches 13 run function daisukes:settings/preset_hard
execute if score #menu daisukes.math matches 13 run data modify storage daisukes:menu action set value " chose the Hard settings: "
execute if score #menu daisukes.math matches 14 run function daisukes:settings/preset_chaos
execute if score #menu daisukes.math matches 14 run data modify storage daisukes:menu action set value " chose the Chaos settings: "

function daisukes:settings/signature
execute unless score #signature daisukes.math = #before daisukes.math run function daisukes:menu/settings/changed

# Back to the dialog with the chosen preset marked on its own button (a line on top would push everything down)
execute if score #menu daisukes.math matches 11 run data modify storage daisukes:menu mark set value {i: 0, label: {text: "✔ Default", color: "green"}}
execute if score #menu daisukes.math matches 12 run data modify storage daisukes:menu mark set value {i: 1, label: {text: "✔ Easy", color: "green"}}
execute if score #menu daisukes.math matches 13 run data modify storage daisukes:menu mark set value {i: 2, label: {text: "✔ Hard", color: "green"}}
execute if score #menu daisukes.math matches 14 run data modify storage daisukes:menu mark set value {i: 3, label: {text: "✔ Chaos", color: "green"}}
function daisukes:menu/settings/show
