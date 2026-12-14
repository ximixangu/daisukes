# As a player: 1 if they carry a Ghast Potato (inventory, offhand or on the cursor)
execute if items entity @s container.* minecraft:magma_cream[minecraft:custom_data~{ghast_potato: 1b}] run return 1
execute if items entity @s weapon.offhand minecraft:magma_cream[minecraft:custom_data~{ghast_potato: 1b}] run return 1
execute if items entity @s player.cursor minecraft:magma_cream[minecraft:custom_data~{ghast_potato: 1b}] run return 1
return 0
