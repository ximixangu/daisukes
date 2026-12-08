# As a shadow: dissolves into ink and disappears (removed below the world: no death animation, no drops)
particle minecraft:squid_ink ~ ~1 ~ 0.3 0.6 0.3 0.05 30
playsound minecraft:entity.illusioner.mirror_move hostile @a ~ ~ ~ 1 0.7
tp @s ~ -1000 ~
kill @s
