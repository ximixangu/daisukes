# A player clicked something in the menu. Every button and link runs /trigger daisukes.menu set <code>, which works
# without cheats or op. Called by core/tick as that player.
#   1 main menu    2 settings    3 modifiers    4 Start    5 new game (confirmed)    6 new game?    9 close
#   11-14            settings preset: Default, Easy, Hard, Chaos
#   101-199          modifiers page (code - 100)
#   201-299          enable all, then that page (code - 200)
#   301-399          disable all, then that page (code - 300)
#   1000-1999        toggle a modifier (code - 1000 = its index in the registry)
#   1000000-1999999  settings Done: 1<mode><start><max><change><end_fast><death> (menu/settings/save)
# The ranges don't overlap and no function called from here changes #menu
scoreboard players operation #menu daisukes.math = @s daisukes.menu
scoreboard players set @s daisukes.menu 0

execute if score #menu daisukes.math matches 1 run function daisukes:menu/back
execute if score #menu daisukes.math matches 2 run function daisukes:menu/settings/show
execute if score #menu daisukes.math matches 3 run function daisukes:menu/modifiers/page
execute if score #menu daisukes.math matches 4 run function daisukes:menu/start
execute if score #menu daisukes.math matches 5 run function daisukes:menu/new_game
execute if score #menu daisukes.math matches 6 run dialog show @s daisukes:new_game
execute if score #menu daisukes.math matches 9 run dialog clear @s
execute if score #menu daisukes.math matches 11..14 run function daisukes:menu/settings/preset
execute if score #menu daisukes.math matches 101..199 run function daisukes:menu/modifiers/page
execute if score #menu daisukes.math matches 201..299 run function daisukes:menu/modifiers/enable_all
execute if score #menu daisukes.math matches 301..399 run function daisukes:menu/modifiers/disable_all
execute if score #menu daisukes.math matches 1000..1999 run function daisukes:menu/modifiers/toggle
execute if score #menu daisukes.math matches 1000000..1999999 run function daisukes:menu/settings/save
