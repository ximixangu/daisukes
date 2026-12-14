# Macro {slot: 0..35}. It used to use inventory.0-35, but inventory.27-35 don't exist and 1 in 4 failed
$execute unless items entity @s container.$(slot) * run item replace entity @s container.$(slot) with minecraft:magma_cream[minecraft:item_name={text: "Ghast Potato", color: "red", bold: true}, minecraft:custom_data={ghast_potato: 1b}]
