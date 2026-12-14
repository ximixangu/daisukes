# Macro {r, rc, fuse, hp, speed}: health, speed, explosion radius and fuse. If it's charged (lightning,
# Overcharge), the game already doubles the explosion: radius rc
$attribute @s minecraft:max_health base set $(hp)
$attribute @s minecraft:movement_speed base set $(speed)
$data merge entity @s {ExplosionRadius: $(r)b, Fuse: $(fuse)s}
$execute if data entity @s {powered: true} run data merge entity @s {ExplosionRadius: $(rc)b}
