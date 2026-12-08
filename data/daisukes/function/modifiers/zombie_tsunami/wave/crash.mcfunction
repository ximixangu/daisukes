# Macro: {yaw}, d'on ve l'onada. Com al jugador de l'onada: al mig del front, una porta que s'esbotza i un gemec
$execute rotated $(yaw) 0 positioned ^ ^1 ^18 run playsound minecraft:entity.zombie.break_wooden_door hostile @a ~ ~ ~ 3 0.7
$execute rotated $(yaw) 0 positioned ^ ^1 ^18 run function daisukes:modifiers/zombie_tsunami/fx/voice {p: 0.8}
