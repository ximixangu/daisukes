# Macro: {yaw}, where the wave comes from. As the wave's player: mid-front, a door bursting open and a groan
$execute rotated $(yaw) 0 positioned ^ ^1 ^18 run playsound minecraft:entity.zombie.break_wooden_door hostile @a ~ ~ ~ 3 0.7
$execute rotated $(yaw) 0 positioned ^ ^1 ^18 run function daisukes:modifiers/zombie_tsunami/fx/voice {p: 0.8}
