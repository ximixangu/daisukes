# As a player, where they are: the wave will come from all around. A door slam behind them and groans on both sides
execute rotated ~ 0 positioned ^ ^1 ^-8 run playsound minecraft:entity.zombie.attack_wooden_door hostile @a ~ ~ ~ 2 0.6
execute rotated ~ 0 positioned ^8 ^1 ^4 run function daisukes:modifiers/zombie_tsunami/fx/voice {p: 0.7}
execute rotated ~ 0 positioned ^-8 ^1 ^-4 run function daisukes:modifiers/zombie_tsunami/fx/voice {p: 0.85}
