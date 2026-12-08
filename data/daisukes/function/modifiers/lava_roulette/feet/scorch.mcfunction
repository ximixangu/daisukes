# As a player on the lava: 1 heart. The game doesn't allow damage more often than every half second, so standing there
# is 2 hearts per second. on_fire goes through armor (Fire Resistance saves them) and on death: "burned to death"
execute at @s store success score #hurt daisukes.lava run damage @s 1 minecraft:on_fire
execute if score #hurt daisukes.lava matches 1 at @s run particle minecraft:flame ~ ~0.1 ~ 0.25 0.05 0.25 0.03 10
execute if score #hurt daisukes.lava matches 1 at @s run particle minecraft:lava ~ ~0.1 ~ 0.2 0 0.2 0 2
