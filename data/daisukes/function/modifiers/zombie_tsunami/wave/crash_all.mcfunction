# As the wave's player, who gets it from all around: a door bursting open behind them and a groan in front
execute rotated ~ 0 positioned ^ ^1 ^-8 run playsound minecraft:entity.zombie.break_wooden_door hostile @a ~ ~ ~ 2 0.7
execute rotated ~ 0 positioned ^ ^1 ^8 run function daisukes:modifiers/zombie_tsunami/fx/voice {p: 0.8}
