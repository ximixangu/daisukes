# Macro: {yaw}, where the wave will come from. As a player, where they are: a door slam and two closer groans that
# way
$execute rotated $(yaw) 0 positioned ^ ^1 ^14 run playsound minecraft:entity.zombie.attack_wooden_door hostile @a ~ ~ ~ 2.5 0.6
$execute rotated $(yaw) 0 positioned ^-4 ^1 ^13 run function daisukes:modifiers/zombie_tsunami/fx/voice {p: 0.7}
$execute rotated $(yaw) 0 positioned ^4 ^1 ^13 run function daisukes:modifiers/zombie_tsunami/fx/voice {p: 0.85}
