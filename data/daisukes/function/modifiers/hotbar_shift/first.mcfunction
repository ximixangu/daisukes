execute store result score @s daisukes.shift_uid run data get entity @s UUID[0]
# Notice when the inventory changes, and a rescue if they close the game with the illusion on
advancement revoke @s only daisukes:hotbar_shift/changed
advancement revoke @s only daisukes:hotbar_shift/rescue
# Leftovers from an earlier game (world closed or disconnected during the illusion): removed
function daisukes:modifiers/hotbar_shift/recover
execute as @e[type=item_display,tag=daisukes.shift_fx,distance=..32] unless score @s daisukes.shift_uid = @s daisukes.shift_uid run kill @s
