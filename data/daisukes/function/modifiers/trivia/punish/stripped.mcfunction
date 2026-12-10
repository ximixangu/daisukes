# Their armor flies off them (they can pick it up after 3 s). An elytra stays on: they might be flying. Nothing to take
# off: frail instead
scoreboard players set #thrown daisukes.trivia 0
execute unless items entity @s armor.head *[minecraft:glider] run function daisukes:modifiers/trivia/punish/throw {s: "armor.head", v: 250}
execute unless items entity @s armor.chest *[minecraft:glider] run function daisukes:modifiers/trivia/punish/throw {s: "armor.chest", v: 250}
execute unless items entity @s armor.legs *[minecraft:glider] run function daisukes:modifiers/trivia/punish/throw {s: "armor.legs", v: 250}
execute unless items entity @s armor.feet *[minecraft:glider] run function daisukes:modifiers/trivia/punish/throw {s: "armor.feet", v: 250}
execute if score #thrown daisukes.trivia matches 0 run return run function daisukes:modifiers/trivia/punish/frail
playsound minecraft:item.armor.equip_chain player @a ~ ~ ~ 1 0.6
