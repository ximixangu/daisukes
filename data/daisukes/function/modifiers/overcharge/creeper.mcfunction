# As a creeper just connected to the network: it becomes a charged creeper (as if struck by lightning). When the
# modifier ends it becomes normal again (clear)
execute if data entity @s {powered: true} run return 0
data merge entity @s {powered: true}
tag @s add daisukes.oc_charged
particle minecraft:flash{color: [0.42, 0.72, 1.0, 1.0]} ~ ~0.9 ~ 0 0 0 0 1 force
particle minecraft:electric_spark ~ ~0.9 ~ 0.4 0.6 0.4 0.1 30 force
playsound minecraft:entity.lightning_bolt.impact hostile @a ~ ~ ~ 1 1.3
