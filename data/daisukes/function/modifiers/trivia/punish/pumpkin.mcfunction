# Una carbassa al cap que no es pot treure, 30 s (pumpkin_off). Si ja porta alguna cosa al cap, ceguesa
execute if items entity @s armor.head * run return run function daisukes:modifiers/trivia/punish/blindness
function daisukes:modifiers/trivia/linger_end
item replace entity @s armor.head with minecraft:carved_pumpkin[minecraft:enchantments={"minecraft:binding_curse": 1, "minecraft:vanishing_curse": 1}, minecraft:custom_data={daisukes_trivia: {}}]
tag @s add daisukes.trivia_pump
scoreboard players set @s daisukes.trivia_e 600
playsound minecraft:block.pumpkin.carve player @a ~ ~ ~ 1 1
