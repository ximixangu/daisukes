# Tot el que porta i es pot gastar perd un 10 % de la durabilitat (com a molt, fins a quedar a 0, sense trencar-se)
execute if items entity @s weapon.mainhand *[minecraft:max_damage,!minecraft:unbreakable] run item modify entity @s weapon.mainhand {function: "minecraft:set_damage", damage: -0.1, add: true}
execute if items entity @s weapon.offhand *[minecraft:max_damage,!minecraft:unbreakable] run item modify entity @s weapon.offhand {function: "minecraft:set_damage", damage: -0.1, add: true}
execute if items entity @s armor.head *[minecraft:max_damage,!minecraft:unbreakable] run item modify entity @s armor.head {function: "minecraft:set_damage", damage: -0.1, add: true}
execute if items entity @s armor.chest *[minecraft:max_damage,!minecraft:unbreakable] run item modify entity @s armor.chest {function: "minecraft:set_damage", damage: -0.1, add: true}
execute if items entity @s armor.legs *[minecraft:max_damage,!minecraft:unbreakable] run item modify entity @s armor.legs {function: "minecraft:set_damage", damage: -0.1, add: true}
execute if items entity @s armor.feet *[minecraft:max_damage,!minecraft:unbreakable] run item modify entity @s armor.feet {function: "minecraft:set_damage", damage: -0.1, add: true}
playsound minecraft:entity.item.break player @a ~ ~ ~ 0.8 1
