# As a player: makes one of their items glow, from a random slot. Always from the hotbar if anything there can glow (it
# can be dropped without opening the inventory): preferably a different type from the one they just dropped, otherwise
# the same. Only if nothing on the hotbar can, from the rest of the inventory (also a different type if possible)
scoreboard players set #found daisukes.anchor 0
execute unless items entity @s container.* *[!minecraft:custom_data,!minecraft:enchantment_glint_override,!minecraft:lodestone_tracker,minecraft:enchantments={}] run return 0
function daisukes:modifiers/anchor/mark_bar
execute if score #found daisukes.anchor matches 0 if items entity @s hotbar.* *[!minecraft:custom_data,!minecraft:enchantment_glint_override,!minecraft:lodestone_tracker,minecraft:enchantments={}] run data modify storage daisukes:anchor m.last set value "minecraft:air"
execute if score #found daisukes.anchor matches 0 if items entity @s hotbar.* *[!minecraft:custom_data,!minecraft:enchantment_glint_override,!minecraft:lodestone_tracker,minecraft:enchantments={}] run function daisukes:modifiers/anchor/mark_bar
execute if score #found daisukes.anchor matches 0 run function daisukes:modifiers/anchor/mark_inv
execute if score #found daisukes.anchor matches 0 run data modify storage daisukes:anchor m.last set value "minecraft:air"
execute if score #found daisukes.anchor matches 0 run function daisukes:modifiers/anchor/mark_inv
