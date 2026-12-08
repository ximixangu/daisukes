# Macro {r, rc, fuse, hp, speed}: vida, velocitat, radi de l'esclat i metxa. Si esta carregat (llamp, Overcharge), el
# joc ja dobla l'esclat: radi rc
$attribute @s minecraft:max_health base set $(hp)
$attribute @s minecraft:movement_speed base set $(speed)
$data merge entity @s {ExplosionRadius: $(r)b, Fuse: $(fuse)s}
$execute if data entity @s {powered: true} run data merge entity @s {ExplosionRadius: $(rc)b}
