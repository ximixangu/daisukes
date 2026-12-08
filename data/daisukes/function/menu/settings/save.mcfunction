# Done (or Esc) in the settings dialog: /trigger daisukes.menu set 1<mode><start><max><change><end_fast><death>.
# Every digit is checked: if one is invalid nothing is saved and the dialog comes back with a notice.
# Only real changes are saved and announced. Then back to the main menu
scoreboard players operation #v daisukes.math = #menu daisukes.math
scoreboard players remove #v daisukes.math 1000000
scoreboard players operation #s_death daisukes.math = #v daisukes.math
scoreboard players operation #s_death daisukes.math %= #10 daisukes.math
scoreboard players operation #v daisukes.math /= #10 daisukes.math
scoreboard players operation #s_end_fast daisukes.math = #v daisukes.math
scoreboard players operation #s_end_fast daisukes.math %= #10 daisukes.math
scoreboard players operation #v daisukes.math /= #10 daisukes.math
scoreboard players operation #s_change daisukes.math = #v daisukes.math
scoreboard players operation #s_change daisukes.math %= #10 daisukes.math
scoreboard players operation #v daisukes.math /= #10 daisukes.math
scoreboard players operation #s_max daisukes.math = #v daisukes.math
scoreboard players operation #s_max daisukes.math %= #10 daisukes.math
scoreboard players operation #v daisukes.math /= #10 daisukes.math
scoreboard players operation #s_start daisukes.math = #v daisukes.math
scoreboard players operation #s_start daisukes.math %= #10 daisukes.math
scoreboard players operation #v daisukes.math /= #10 daisukes.math
scoreboard players operation #s_mode daisukes.math = #v daisukes.math

scoreboard players set #valid daisukes.math 1
execute unless score #s_mode daisukes.math matches 1..8 run scoreboard players set #valid daisukes.math 0
execute unless score #s_start daisukes.math matches 1..5 run scoreboard players set #valid daisukes.math 0
execute unless score #s_max daisukes.math matches 0..6 run scoreboard players set #valid daisukes.math 0
execute if score #s_max daisukes.math matches 1 run scoreboard players set #valid daisukes.math 0
execute unless score #s_change daisukes.math matches 1..8 run scoreboard players set #valid daisukes.math 0
execute unless score #s_end_fast daisukes.math matches 0..1 run scoreboard players set #valid daisukes.math 0
execute unless score #s_death daisukes.math matches 0..1 run scoreboard players set #valid daisukes.math 0
execute if score #valid daisukes.math matches 0 run data modify storage daisukes:menu notice set value {text: "✘ Invalid values, nothing was saved", color: "red"}
execute if score #valid daisukes.math matches 0 run function daisukes:menu/settings/show
execute if score #valid daisukes.math matches 0 run return 0

function daisukes:settings/signature
scoreboard players operation #before daisukes.math = #signature daisukes.math

# Difficulty: 1 milestones, 2-7 over time (one more every choice 1-6), 8 fixed
execute if score #s_mode daisukes.math matches 1 run scoreboard players set #mode daisukes.config 1
execute if score #s_mode daisukes.math matches 2..7 run scoreboard players set #mode daisukes.config 2
execute if score #s_mode daisukes.math matches 2..7 run scoreboard players operation #every_choice daisukes.config = #s_mode daisukes.math
execute if score #s_mode daisukes.math matches 2..7 run scoreboard players remove #every_choice daisukes.config 1
execute if score #s_mode daisukes.math matches 8 run scoreboard players set #mode daisukes.config 3
scoreboard players operation #start_count daisukes.config = #s_start daisukes.math
scoreboard players operation #max_count daisukes.config = #s_max daisukes.math
scoreboard players operation #change_choice daisukes.config = #s_change daisukes.math
scoreboard players operation #end_fast daisukes.config = #s_end_fast daisukes.math
scoreboard players operation #death_ends daisukes.config = #s_death daisukes.math

function daisukes:settings/signature
data modify storage daisukes:menu action set value " changed the settings: "
execute unless score #signature daisukes.math = #before daisukes.math run function daisukes:menu/settings/changed
dialog show @s daisukes:menu
