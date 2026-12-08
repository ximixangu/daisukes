# Macro {half, spread}. As a box that just swapped, at its origin: particles and sound from the center
$particle minecraft:reverse_portal ~$(half) ~$(half) ~$(half) $(spread) $(spread) $(spread) 0.05 120 normal
$playsound minecraft:entity.illusioner.mirror_move block @a ~$(half) ~$(half) ~$(half) 2 0.8
$playsound minecraft:entity.enderman.teleport block @a ~$(half) ~$(half) ~$(half) 2 0.6
