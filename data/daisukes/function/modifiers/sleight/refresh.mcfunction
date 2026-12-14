# Same slot and everything in place: only the fake copy is updated.
# The hand slot isn't touched, so nothing gets interrupted (eating, drawing a bow, blocking, mining)
function daisukes:modifiers/sleight/buffer
$execute if items entity @s hotbar.$(s) *[custom_data~{daisukes_shift:{d:1b}}] run function daisukes:modifiers/sleight/refresh_fake {s:$(s),t:$(t)}
$execute if items entity @s hotbar.$(s) *[custom_data~{daisukes_shift:{j:1b}}] run function daisukes:modifiers/sleight/refresh_hand {u:$(u),s:$(s)}
kill @e[type=item_display,tag=daisukes.shift_buf]
scoreboard players reset @s daisukes.shift_dirty
