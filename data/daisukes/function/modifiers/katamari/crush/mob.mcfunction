# As a mob touching a big player (daisukes.km_me): if its health is at most what the player crushes (daisukes.km_hp)
# and it belongs to nobody (tamed, named, on a lead) and isn't untouchable (invulnerable, or with Resistance V like the
# King's court), it's taken: the mob dies as if the player killed it (drops loot and xp, and counts as a kill for the
# mass)
execute if predicate daisukes:katamari/shielded run return 0
data modify storage daisukes:katamari mob set from entity @s
execute if data storage daisukes:katamari mob.Owner run return 0
execute if data storage daisukes:katamari mob.CustomName run return 0
execute if data storage daisukes:katamari mob.leash run return 0
execute if data storage daisukes:katamari mob{Invulnerable: 1b} run return 0
execute store result score #hp daisukes.km run data get storage daisukes:katamari mob.Health
execute if score #hp daisukes.km > @a[tag=daisukes.km_me,limit=1] daisukes.km_hp run return 0
execute at @s run playsound minecraft:entity.item.pickup neutral @a ~ ~ ~ 0.8 0.6
damage @s 1000 minecraft:player_attack by @a[tag=daisukes.km_me,limit=1]
