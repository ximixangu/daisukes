# Modifiers list, page #page, #page_size per page in registry order (alphabetical by name). Layout:
#   body     page links, how many are enabled, Enable all / Disable all links (menu/modifiers/header)
#   buttons  the modifiers of the page: click to switch one on or off, hover to see what it does
#   footer   Done (also Esc): back to the main menu
# A page fits on screen without scrolling even at the largest GUI scale, so the list never jumps after a click.
# Disabled modifiers (daisukes:settings disabled) never enter the pool (engine/refill_pool_add)
execute store result score #total daisukes.math run data get storage daisukes:registry modifiers
scoreboard players operation #pages daisukes.math = #total daisukes.math
scoreboard players operation #pages daisukes.math += #page_size daisukes.math
scoreboard players remove #pages daisukes.math 1
scoreboard players operation #pages daisukes.math /= #page_size daisukes.math
execute if score #pages daisukes.math matches ..0 run scoreboard players set #pages daisukes.math 1
execute if score #page daisukes.math > #pages daisukes.math run scoreboard players operation #page daisukes.math = #pages daisukes.math
execute if score #page daisukes.math matches ..0 run scoreboard players set #page daisukes.math 1

# First and last index of the page
scoreboard players operation #first daisukes.math = #page daisukes.math
scoreboard players remove #first daisukes.math 1
scoreboard players operation #first daisukes.math *= #page_size daisukes.math
scoreboard players operation #last daisukes.math = #first daisukes.math
scoreboard players operation #last daisukes.math += #page_size daisukes.math
scoreboard players remove #last daisukes.math 1

data modify storage daisukes:menu dialog set value {type: "minecraft:multi_action", title: {text: "Modifiers", color: "red", bold: true}, body: [{type: "minecraft:plain_message", width: 300, contents: {text: "", extra: [""]}}], actions: [], columns: 2, exit_action: {label: "Done", width: 200, action: {type: "minecraft:run_command", command: "/trigger daisukes.menu set 1"}}, pause: false, after_action: "none"}

# A button per modifier of the page; all of them are counted on the way
scoreboard players set #enabled daisukes.math 0
scoreboard players set #i daisukes.math 0
data modify storage daisukes:menu queue set from storage daisukes:registry modifiers
execute if data storage daisukes:menu queue[0] run function daisukes:menu/modifiers/show_loop

function daisukes:menu/modifiers/header
function daisukes:menu/show with storage daisukes:menu
