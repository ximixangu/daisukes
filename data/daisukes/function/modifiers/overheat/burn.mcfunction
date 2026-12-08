# As a burning player (out of water), at their feet. Flames over the body and a little smoke
scoreboard players add @s daisukes.heat_b 1
particle minecraft:flame ~ ~0.9 ~ 0.25 0.45 0.25 0.01 1

scoreboard players operation #t daisukes.heat = @s daisukes.heat_b
scoreboard players operation #t daisukes.heat %= #20 daisukes.heat
execute if score #t daisukes.heat matches 5 run particle minecraft:smoke ~ ~1.6 ~ 0.2 0.2 0.2 0.01 2
execute if score #t daisukes.heat matches 15 run particle minecraft:smoke ~ ~1.6 ~ 0.2 0.2 0.2 0.01 2

# 1 heart every second (the first 1 s after igniting). on_fire goes through armor; Fire Resistance saves them, as in
# Lava Roulette. On death: "burned to death"
execute if score #t daisukes.heat matches 0 run damage @s 2 minecraft:on_fire

# "Overheated" flashes on the bar, red and orange
execute if score #t daisukes.heat matches 0 run function daisukes:modifiers/overheat/bar/flame with storage daisukes:heat tmp
execute if score #t daisukes.heat matches 10 run function daisukes:modifiers/overheat/bar/flame_dim with storage daisukes:heat tmp
