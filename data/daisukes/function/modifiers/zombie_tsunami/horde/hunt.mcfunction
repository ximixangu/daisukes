# As a horde zombie with no grace left, where it is (second): if it's already chasing someone (has_target), nothing.
# If not, the nearest living player, in survival or adventure and 48 blocks away at most, gives it a tiny scratch
# (0.01) and the zombie knows where they are, even without seeing them. As when you hit a zombie, the ones around
# that weren't chasing anyone know too: that's why it's checked in here, one by one, and not before for all of them
# (one touched zombie is enough for the whole group). Whoever wears a zombie head isn't found this way: only if
# they're seen, and from closer, as always. Nor monsters protected by the King (The King): the hit would sound
# against their armor
execute if function daisukes:modifiers/zombie_tsunami/horde/has_target run return 0
execute if entity @s[scores={daisukes.king_sub=1..}] run return 0
damage @s 0.01 minecraft:generic by @e[type=minecraft:player,gamemode=!creative,gamemode=!spectator,distance=..48,predicate=!daisukes:zombie_tsunami/disguised,sort=nearest,limit=1]
