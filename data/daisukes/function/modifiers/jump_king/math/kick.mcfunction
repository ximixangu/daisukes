# As the player: the enchanted stick (levels #lc...#ff) in the saddle slot, and the push right away. On leaving
# spectator the game applies at once what the enchantments of the worn items do; in spectator, putting and removing the
# stick makes no sound or vibration. At the end the slot is empty again, and nothing is new on the player's tick. Not
# if the slot is used by something else
execute if items entity @s saddle * run return 0
function daisukes:modifiers/jump_king/math/gm_get
gamemode spectator
item replace entity @s saddle with minecraft:stick[minecraft:custom_data={daisukes_jk:{}},minecraft:equippable={slot:"saddle",equip_sound:"minecraft:intentionally_empty",allowed_entities:"minecraft:player"}]
item modify entity @s saddle daisukes:jump_king/push
function daisukes:modifiers/jump_king/math/gm_back
gamemode spectator
item replace entity @s saddle with minecraft:air
function daisukes:modifiers/jump_king/math/gm_back
