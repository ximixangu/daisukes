# A carved pumpkin with Curse of Binding on their head for 90 s (pumpkin_off): it won't come off, and they can barely
# see. A helmet they had on flies off first (they can pick it up after 3 s). Again while it's on: 90 s more. Another
# modifier's item on their head: blindness instead
execute unless items entity @s armor.head *[minecraft:custom_data~{daisukes_trivia: {}}] run function daisukes:modifiers/trivia/punish/pumpkin_on
execute unless items entity @s armor.head *[minecraft:custom_data~{daisukes_trivia: {}}] run return run function daisukes:modifiers/trivia/punish/blindness
scoreboard players set @s daisukes.trivia_pump 1800
tag @s add daisukes.trivia_linger
playsound minecraft:block.pumpkin.carve player @a ~ ~ ~ 1 1
