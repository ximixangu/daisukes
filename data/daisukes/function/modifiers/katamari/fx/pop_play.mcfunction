# Macro {pitch, r, mid}. r: half the body width; mid: half the body (0.9 x size)
$playsound minecraft:entity.puffer_fish.blow_up player @a ~ ~ ~ 0.5 $(pitch)
$particle minecraft:poof ~ ~$(mid) ~ $(r) $(r) $(r) 0.02 8
