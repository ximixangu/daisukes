# Button of one modifier (menu/modifiers/show_loop), if it's on this page. Enabled: green ✔ and the name in its color.
# Disabled: red ✘ and the name in gray, struck through. Tooltip: name and description
$execute unless data storage daisukes:settings disabled.$(id) run scoreboard players add #enabled daisukes.math 1
execute if score #i daisukes.math < #first daisukes.math run return 0
execute if score #i daisukes.math > #last daisukes.math run return 0

$data modify storage daisukes:menu button set value {label: {text: "✔ ", color: "green", extra: [{text: "", color: "white"}]}, tooltip: {text: "", extra: [{text: "", bold: true}, "\n", {text: "", color: "gray"}]}, width: 150, action: {type: "minecraft:run_command", command: "/trigger daisukes.menu set $(code)"}}
$data modify storage daisukes:menu button.label.extra[0].color set from storage daisukes:texts map.$(id).color
$execute if data storage daisukes:settings disabled.$(id) run data modify storage daisukes:menu button.label set value {text: "✘ ", color: "red", extra: [{text: "", color: "gray", strikethrough: true}]}
$data modify storage daisukes:menu button.label.extra[0].text set from storage daisukes:texts map.$(id).text

$data modify storage daisukes:menu button.tooltip.extra[0].text set from storage daisukes:texts map.$(id).text
$data modify storage daisukes:menu button.tooltip.extra[0].color set from storage daisukes:texts map.$(id).color
$data modify storage daisukes:menu button.tooltip.extra[2].text set from storage daisukes:texts desc.$(id)

data modify storage daisukes:menu dialog.actions append from storage daisukes:menu button
