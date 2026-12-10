# Every second while Trivia isn't active: whoever wasn't around when it ended, punishment pumpkins that come back
# (another modifier had stored them) and cobwebs in chunks that weren't loaded
execute if data storage daisukes:state {active: ["trivia"]} run return 0
execute as @a[tag=daisukes.trivia] run function daisukes:modifiers/trivia/clean
execute as @a if items entity @s armor.head *[minecraft:custom_data~{daisukes_trivia: {}}] run item replace entity @s armor.head with minecraft:air
execute as @e[type=minecraft:marker,tag=daisukes.trivia_web] at @s run function daisukes:modifiers/trivia/punish/web_off
