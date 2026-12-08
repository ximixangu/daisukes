# As a player not yet known to support Jump King: tries to put the enchanted stick on them (the new enchantments only
# exist if the world was reopened after adding the datapack; not with /reload). Done in spectator so putting and
# removing the stick makes no sound or vibration, and not while flying (in creative it would stop)
execute if predicate daisukes:jump_king/flying run return 0
tag @s add daisukes.jk_off
attribute @s minecraft:jump_strength modifier remove daisukes:jump_king
# The slot is used by something else: they jump as usual (checked again when they rejoin)
execute if items entity @s saddle * run return 0
function daisukes:modifiers/jump_king/math/gm_get
gamemode spectator
item replace entity @s saddle with minecraft:stick[minecraft:custom_data={daisukes_jk:{}},minecraft:equippable={slot:"saddle",equip_sound:"minecraft:intentionally_empty",allowed_entities:"minecraft:player"}]
item modify entity @s saddle daisukes:jump_king/probe
execute if items entity @s saddle *[minecraft:custom_data~{daisukes_jk:{ok:1b}}] run tag @s remove daisukes.jk_off
item replace entity @s saddle with minecraft:air
function daisukes:modifiers/jump_king/math/gm_back
execute unless entity @s[tag=daisukes.jk_off] run tag @s add daisukes.jk_ok
