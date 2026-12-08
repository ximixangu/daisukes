# Macro {yaw, dist, life, explosion} (victory/rocket), as a player. The rocket only launches if:
#  - the ground in that direction has open sky near the player's height (underground or under a roof it wouldn't be
#    seen, or would hit the ceiling)
#  - no player is within 9 blocks of where it explodes (a rocket exploding within 5 blocks hurts)
# It starts 6 blocks above the ground and explodes 4-11 blocks higher (LifeTime 12-22)
$execute rotated $(yaw) 0 positioned ^ ^ ^$(dist) positioned over motion_blocking if entity @s[distance=..12] positioned ~ ~13 ~ unless entity @a[distance=..9] positioned ~ ~-7 ~ run summon minecraft:firework_rocket ~ ~ ~ {LifeTime: $(life), FireworksItem: {id: "minecraft:firework_rocket", count: 1, components: {"minecraft:fireworks": {explosions: [$(explosion)]}}}}
