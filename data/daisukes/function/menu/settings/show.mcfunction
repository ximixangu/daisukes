# Settings dialog. Rebuilt every time so each input starts at the saved value. Layout:
#   body     how many modifiers are active with these settings (milestone details on hover)
#   inputs   the settings
#   buttons  presets, saved at once (menu/settings/preset). The one just chosen comes back with ✔, in green
#   footer   Done (also Esc): saves and goes back to the main menu (menu/settings/save). The template packs every
#            input into one number: 1<mode><start><max><change><end_fast><death>
# Difficulty and "one more every" share one input: mode 1 milestones, 2-7 over time (+1 every 10 min ... 1 hour),
# 8 fixed
function daisukes:settings/summary

data modify storage daisukes:menu dialog set value {type: "minecraft:multi_action", title: {text: "Settings", color: "red", bold: true}, body: [{type: "minecraft:plain_message", width: 300, contents: ""}], inputs: [{type: "minecraft:single_option", key: "mode", label: "Difficulty", width: 300, options: [{id: "1", display: "Milestones"}, {id: "2", display: "+1 every 10 min"}, {id: "3", display: "+1 every 15 min"}, {id: "4", display: "+1 every 20 min"}, {id: "5", display: "+1 every 30 min"}, {id: "6", display: "+1 every 45 min"}, {id: "7", display: "+1 every hour"}, {id: "8", display: "Fixed"}]}, {type: "minecraft:single_option", key: "start", label: "Modifiers at the start", width: 300, options: [{id: "1"}, {id: "2"}, {id: "3"}, {id: "4"}, {id: "5"}]}, {type: "minecraft:single_option", key: "max", label: "Max at once", width: 300, options: [{id: "0", display: "No limit"}, {id: "2"}, {id: "3"}, {id: "4"}, {id: "5"}, {id: "6"}]}, {type: "minecraft:single_option", key: "change", label: "Change every", width: 300, options: [{id: "1", display: "30 s"}, {id: "2", display: "45 s"}, {id: "3", display: "1 min"}, {id: "4", display: "1 min 30 s"}, {id: "5", display: "2 min"}, {id: "6", display: "3 min"}, {id: "7", display: "4 min"}, {id: "8", display: "5 min"}]}, {type: "minecraft:boolean", key: "end_fast", label: "Twice as fast in the End", on_true: "1", on_false: "0"}, {type: "minecraft:boolean", key: "death", label: "A death ends the challenge", on_true: "1", on_false: "0"}], actions: [{label: "Default", tooltip: "Milestones, 1 at the start, no limit, every 2 min, a death ends the challenge", width: 73, action: {type: "minecraft:run_command", command: "/trigger daisukes.menu set 11"}}, {label: "Easy", tooltip: "Milestones, max 2 at once, every 3 min, deaths don't end the challenge", width: 73, action: {type: "minecraft:run_command", command: "/trigger daisukes.menu set 12"}}, {label: "Hard", tooltip: "Milestones, 2 at the start, every 1 min 30 s, a death ends the challenge", width: 73, action: {type: "minecraft:run_command", command: "/trigger daisukes.menu set 13"}}, {label: "Chaos", tooltip: "3 at the start, +1 every 15 min, max 6, every 30 s, a death ends the challenge", width: 73, action: {type: "minecraft:run_command", command: "/trigger daisukes.menu set 14"}}], columns: 4, exit_action: {label: "Done", width: 200, action: {type: "minecraft:dynamic/run_command", template: "trigger daisukes.menu set 1$(mode)$(start)$(max)$(change)$(end_fast)$(death)"}}, pause: false, after_action: "none"}
data modify storage daisukes:menu dialog.body[0].contents set from storage daisukes:menu progression

# One-off notice on top (invalid values)
execute if data storage daisukes:menu notice run data modify storage daisukes:menu dialog.body prepend value {type: "minecraft:plain_message", width: 300, contents: ""}
execute if data storage daisukes:menu notice run data modify storage daisukes:menu dialog.body[0].contents set from storage daisukes:menu notice
data remove storage daisukes:menu notice

# Preset just chosen: marked on its own button
execute if data storage daisukes:menu mark run function daisukes:menu/settings/mark with storage daisukes:menu mark
data remove storage daisukes:menu mark

# Saved values as the initial ones
scoreboard players set #mode_id daisukes.math 1
execute if score #mode daisukes.config matches 2 run scoreboard players operation #mode_id daisukes.math += #every_choice daisukes.config
execute if score #mode daisukes.config matches 3 run scoreboard players set #mode_id daisukes.math 8
data remove storage daisukes:menu args
execute store result storage daisukes:menu args.mode int 1 run scoreboard players get #mode_id daisukes.math
execute store result storage daisukes:menu args.start int 1 run scoreboard players get #start_count daisukes.config
execute store result storage daisukes:menu args.max int 1 run scoreboard players get #max_count daisukes.config
execute store result storage daisukes:menu args.change int 1 run scoreboard players get #change_choice daisukes.config
function daisukes:menu/settings/initial with storage daisukes:menu args
execute if score #end_fast daisukes.config matches 1 run data modify storage daisukes:menu dialog.inputs[{key: "end_fast"}].initial set value true
execute if score #death_ends daisukes.config matches 1 run data modify storage daisukes:menu dialog.inputs[{key: "death"}].initial set value true

function daisukes:menu/show with storage daisukes:menu
