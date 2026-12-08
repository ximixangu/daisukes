# Splinters: 10 s of weak mining and hitting (fatigue and weakness) and they sting (1 heart)
particle minecraft:block{block_state: "minecraft:oak_log"} ~ ~ ~ 0.3 0.3 0.3 0 40
particle minecraft:crit ~ ~ ~ 0.3 0.3 0.3 0.4 20
playsound minecraft:enchant.thorns.hit master @a ~ ~ ~ 1 1
playsound minecraft:block.wood.break master @a ~ ~ ~ 1 0.8
execute as @e[type=minecraft:player,tag=daisukes.orb_me,limit=1] run effect give @s minecraft:mining_fatigue 10 1
execute as @e[type=minecraft:player,tag=daisukes.orb_me,limit=1] run effect give @s minecraft:weakness 10 0
execute as @e[type=minecraft:player,tag=daisukes.orb_me,limit=1] run damage @s 6 minecraft:cactus
