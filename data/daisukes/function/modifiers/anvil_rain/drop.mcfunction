# Macro {dx, dz}: the anvil appears 100 blocks above the player and falls. Only into air: it never replaces a block
# (a mountain, the base roof, a chest...), and whoever is under cover is safe
$execute positioned ~$(dx) ~100 ~$(dz) if block ~ ~ ~ #minecraft:air run setblock ~ ~ ~ minecraft:damaged_anvil
