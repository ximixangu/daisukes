# Macro: {yaw}, d'on vindra l'onada. Com a jugador, on es: un cop de porta i dos gemecs mes a prop, d'aquella banda
$execute rotated $(yaw) 0 positioned ^ ^1 ^14 run playsound minecraft:entity.zombie.attack_wooden_door hostile @a ~ ~ ~ 2.5 0.6
$execute rotated $(yaw) 0 positioned ^-4 ^1 ^13 run function daisukes:modifiers/zombie_tsunami/fx/voice {p: 0.7}
$execute rotated $(yaw) 0 positioned ^4 ^1 ^13 run function daisukes:modifiers/zombie_tsunami/fx/voice {p: 0.85}
