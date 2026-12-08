# Macro {s}: seconds of interregnum. As a monster of the court of a King who just fell: the protection breaks (glass
# and gold), it's stunned for 2 s and glows the whole interregnum (so you can see where to find it)
scoreboard players reset @s daisukes.king_sub
effect clear @s minecraft:resistance
effect give @s minecraft:slowness 2 1 true
particle minecraft:block{block_state: "minecraft:gold_block"} ~ ~1 ~ 0.3 0.5 0.3 0 12
playsound minecraft:block.glass.break hostile @a ~ ~ ~ 0.5 1.4
$effect give @s minecraft:glowing $(s) 0 true
