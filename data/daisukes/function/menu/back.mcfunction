# Back to the main menu (Done in the modifiers list, Cancel in New game?, and Esc in both).
# If this player changed which modifiers can come up, everyone is told now, once
execute if entity @s[tag=daisukes.mods_changed] run function daisukes:menu/modifiers/announce
dialog show @s daisukes:menu
