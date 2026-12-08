# As a player touching an active beam, at the beam point (once per tick)
tag @s add daisukes.oc_zapped
# Pushes them 0.6 blocks horizontally away from the beam, if they fit (body and head) and aren't riding: hurt or not
# (right after a hit another can't land), they can't cross it
execute unless predicate daisukes:overcharge/riding facing entity @s feet rotated ~ 0 positioned as @s positioned ^ ^ ^0.6 if block ~ ~0.6 ~ #daisukes:overcharge/clear if block ~ ~1.5 ~ #daisukes:overcharge/clear unless block ~ ~0.6 ~ minecraft:lava run tp @s ~ ~ ~
# Damage: a tiny hit from the beam, which knocks them back, and the discharge (magic doesn't knock back)
damage @s 0.01 minecraft:sting at ~ ~ ~
function daisukes:modifiers/overcharge/beam/shock with storage daisukes:overcharge config
